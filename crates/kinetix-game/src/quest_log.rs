// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quest log and the missions that a player keeps in sight.
//!
//! Which quests there are, and their words, are data. Each mission follows one
//! number kept with the player: when it changes, only the quests that look at
//! that number are met.

use std::{
    collections::{BTreeSet, HashMap},
    fmt::Write,
};

use kinetix_core::Data;
use kinetix_data::quests::{NOTHING, Quest, Told};

use crate::{CreatureId, Feat, MessageKind, Player, World, agenda::Due};

const TRACKED: &str = "quest-tracker.tracked-missions";
const TRACK_NEW: &str = "quest-tracker.auto-track-new-quests";
const UNTRACK_DONE: &str = "quest-tracker.auto-untrack-completed-quests";

/// ASSUMED(15.40): as in Canary, as is the rest of the tracker below.
const MOST_TRACKED: usize = 5;
const MOST_TRACKED_PREMIUM: usize = 20;
/// How long a mission that was just completed stays in sight.
const COMPLETED_STAYS: u64 = 5_000;
/// For so long after entering, what the client says it tracks is added to
/// what the server knows instead of replacing it.
const MEETING: u64 = 3_000;
/// What the mission of the explorer has once every part was discovered.
const EVERY_PART: i64 = 100_000;

/// Every quest of the log, in the order the client shows them.
#[derive(Debug, Default)]
pub struct QuestBook {
    quests: Vec<Quest>,
    /// Which quests look at each number.
    by_key: HashMap<i64, Vec<usize>>,
}

impl QuestBook {
    /// The book, and what is wrong with it.
    #[must_use]
    pub fn new(quests: Vec<Quest>) -> (Self, Vec<String>) {
        let mut by_key: HashMap<i64, Vec<usize>> = HashMap::new();
        let (mut problems, mut numbers) = (Vec::new(), HashMap::new());
        for (index, quest) in quests.iter().enumerate() {
            let keys = quest.missions.iter().map(|it| it.key).chain([quest.key]);
            for key in keys.collect::<BTreeSet<_>>() {
                by_key.entry(key).or_default().push(index);
            }
            for mission in &quest.missions {
                // The client tells which it tracks by this number alone.
                if let Some(other) = numbers.insert(mission.number, &quest.name) {
                    problems.push(format!(
                        "mission {} is both in {other:?} and in {:?}",
                        mission.number, quest.name
                    ));
                }
            }
        }
        (Self { quests, by_key }, problems)
    }

    /// Quests are numbered from one.
    #[must_use]
    pub fn get(&self, number: u16) -> Option<&Quest> {
        self.quests.get(usize::from(number).checked_sub(1)?)
    }

    fn place_of(&self, mission: u16) -> Option<MissionPlace> {
        (1..).zip(&self.quests).find_map(|(quest, it)| {
            let index = it.missions.iter().position(|it| it.number == mission)?;
            Some(MissionPlace { quest, index })
        })
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MissionPlace {
    /// The number of the quest.
    pub quest: u16,
    /// Among the missions of the quest, from zero.
    pub index: usize,
}

/// A mission as a player sees it now.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShownMission {
    pub at: MissionPlace,
    pub number: u16,
    pub name: Box<str>,
    pub is_done: bool,
}

/// What only matters while the player is in the world.
#[derive(Clone, Debug, Default)]
pub(crate) struct Tracker {
    told_at: Option<u64>,
    meets_until: u64,
    /// Missions already let go, until when they are still in sight.
    fading: Vec<(u16, u64)>,
}

fn value_of(player: &Player, key: i64) -> i64 {
    let value = player.data.get(&format!("storage.{key}"));
    value.and_then(Data::whole).unwrap_or(NOTHING)
}

impl Player {
    fn tracks(&self, option: &str) -> bool {
        matches!(self.data.get(option), Some(Data::Flag(true)))
    }

    /// The numbers of the missions it tracks, the first one first.
    fn tracked(&self) -> Vec<u16> {
        let Some(Data::List(list)) = self.data.get(TRACKED) else {
            return Vec::new();
        };
        let number = |it: &Data| match it {
            Data::Map(it) => it.get("missionId")?.whole(),
            it => it.whole(),
        };
        let numbers = list.iter().filter_map(number);
        numbers.filter_map(|it| it.try_into().ok()).collect()
    }

    fn track(&mut self, missions: &[u16]) {
        let list = missions.iter().map(|&it| Data::Whole(it.into())).collect();
        let list = (!missions.is_empty()).then_some(Data::List(list));
        self.data.set(TRACKED, list);
    }
}

impl World {
    /// Takes the quests there are. Tells what is wrong with them.
    pub fn set_quests(&mut self, quests: Vec<Quest>) -> Vec<String> {
        let (book, problems) = QuestBook::new(quests);
        self.quests = std::sync::Arc::new(book);
        problems
    }

    fn quester(&self, id: CreatureId) -> Option<&Player> {
        self.creature(id)?.player()
    }

    fn quester_mut(&mut self, id: CreatureId) -> Option<&mut Player> {
        self.creatures.get_mut(id)?.player_mut()
    }

    fn most_tracked(&self, id: CreatureId) -> usize {
        if self.is_premium(id) {
            MOST_TRACKED_PREMIUM
        } else {
            MOST_TRACKED
        }
    }

    /// The quests a player started: their numbers, names and whether they are
    /// completed.
    #[must_use]
    pub fn quest_log(&self, id: CreatureId) -> Vec<(u16, &str, bool)> {
        let Some(player) = self.quester(id) else {
            return Vec::new();
        };
        let value = |key| value_of(player, key);
        let all = (1..).zip(&self.quests.quests);
        all.filter(|(_, quest)| quest.is_started(&value))
            .map(|(number, quest)| (number, &*quest.name, quest.is_done(&value)))
            .collect()
    }

    /// Nothing if there is no such quest.
    #[must_use]
    pub fn quest_name(&self, quest: u16) -> &str {
        self.quests.get(quest).map_or("", |it| &it.name)
    }

    fn shown_mission(&self, player: &Player, at: MissionPlace) -> Option<ShownMission> {
        let mission = self.quests.get(at.quest)?.missions.get(at.index)?;
        Some(ShownMission {
            at,
            number: mission.number,
            name: mission.name.clone(),
            is_done: mission.is_done(value_of(player, mission.key)),
        })
    }

    /// The missions of a quest that a player knows about.
    #[must_use]
    pub fn quest_line(&self, id: CreatureId, quest: u16) -> Vec<ShownMission> {
        let Some((player, line)) = self.quester(id).zip(self.quests.get(quest)) else {
            return Vec::new();
        };
        let missions = line.missions.iter().enumerate();
        missions
            .filter(|(_, it)| {
                let now = value_of(player, it.key);
                now != NOTHING && it.is_on(now)
            })
            .filter_map(|(index, _)| self.shown_mission(player, MissionPlace { quest, index }))
            .collect()
    }

    /// What a mission tells a player to do.
    #[must_use]
    pub fn mission_text(&self, id: CreatureId, at: MissionPlace) -> String {
        let quest = self.quests.get(at.quest);
        let mission = quest.and_then(|quest| quest.missions.get(at.index));
        let Some((player, mission)) = self.quester(id).zip(mission) else {
            return String::new();
        };
        let ask = |key| value_of(player, key);
        let value = ask(mission.key);
        mission.words.tell(value, &ask, |it, into| {
            // Writing to a text cannot fail.
            let _ = match it {
                Told::Number(key) => write!(into, "{}", ask(key).max(0)),
                Told::Areas => write!(into, "{}", self.atlas.explorable().count()),
                Told::Discovered => write!(into, "{}", self.areas_discovered(id)),
                Told::Exploring => {
                    into.push_str(&self.exploring_text(value));
                    Ok(())
                }
            };
        })
    }

    /// What the mission that follows the explorer says, by its number: the
    /// part of the map times ten plus what was found there.
    fn exploring_text(&self, value: i64) -> String {
        if value >= EVERY_PART {
            // ASSUMED(15.40): these words and the ones below.
            return "You have discovered every subarea of Tibia.".into();
        }
        let part = u16::try_from(value / 10)
            .ok()
            .and_then(|it| self.atlas.parts.get(&it));
        match part {
            Some(part) => format!(
                "You have found {} points of interest in the subarea {}.",
                value % 10,
                part.name
            ),
            None => "Explore a subarea of Tibia to find its points of interest.".into(),
        }
    }

    /// The missions a player keeps in sight and how many more it could.
    #[must_use]
    pub fn tracked_missions(&self, id: CreatureId) -> (usize, Vec<ShownMission>) {
        let Some(player) = self.quester(id) else {
            return (0, Vec::new());
        };
        let tracked = player.tracked();
        let free = self.most_tracked(id).saturating_sub(tracked.len());
        let fading = player.tracker.fading.iter().map(|&(number, _)| number);
        let shown = tracked
            .iter()
            .copied()
            .chain(fading.filter(|it| !tracked.contains(it)))
            .filter_map(|it| self.shown_mission(player, self.quests.place_of(it)?))
            .collect();
        (free, shown)
    }

    /// The quests of a player that have to be shown again.
    pub fn take_quest_news(&mut self) -> BTreeSet<CreatureId> {
        std::mem::take(&mut self.quest_news)
    }

    /// A player entered: its client is about to say what it tracks.
    pub fn greet_quester(&mut self, id: CreatureId) {
        let until = self.now + MEETING;
        let Some(player) = self.quester_mut(id) else {
            return;
        };
        player.tracker.meets_until = until;
        if !player.tracked().is_empty() {
            self.quest_news.insert(id);
        }
    }

    /// Keeps in sight the missions that a client chose.
    pub fn track_missions(
        &mut self,
        id: CreatureId,
        missions: &[u16],
        track_new: bool,
        untrack_done: bool,
    ) {
        let Some(player) = self.quester(id) else {
            return;
        };
        let meets = player.tracker.meets_until > self.now;
        let mut tracked = if meets { player.tracked() } else { Vec::new() };
        for &number in missions {
            let place = self.quests.place_of(number);
            let mission = place.and_then(|it| self.quests.get(it.quest)?.missions.get(it.index));
            let is_known = mission.is_some_and(|it| {
                let now = value_of(player, it.key);
                now != NOTHING && now >= it.from
            });
            if is_known && !tracked.contains(&number) {
                tracked.push(number);
            }
        }
        tracked.truncate(self.most_tracked(id));
        let Some(player) = self.quester_mut(id) else {
            return;
        };
        player.track(&tracked);
        player.tracker.fading.clear();
        // What a client says as it enters is what it had somewhere else.
        if !meets {
            for (option, is_on) in [(TRACK_NEW, track_new), (UNTRACK_DONE, untrack_done)] {
                player.data.set(option, Some(Data::Flag(is_on)));
            }
        }
        self.quest_news.insert(id);
    }

    /// One of the numbers that quests follow may have changed. Some changes
    /// are given many at a time, which nobody has to be told about.
    pub fn note_quest(
        &mut self,
        id: CreatureId,
        key: i64,
        before: i64,
        (tells, celebrates): (bool, bool),
    ) {
        let book = std::sync::Arc::clone(&self.quests);
        let (Some(few), Some(player)) = (book.by_key.get(&key), self.quester(id)) else {
            return;
        };
        let after = value_of(player, key);
        if after == before {
            return;
        }
        let now = |it: i64| value_of(player, it);
        let old = |it: i64| if it == key { before } else { now(it) };
        let (auto, lets_go) = (player.tracks(TRACK_NEW), player.tracks(UNTRACK_DONE));
        let (mut is_news, mut begun, mut feats) = (false, Vec::new(), Vec::new());
        let mut done = BTreeSet::new();
        for quest in few.iter().filter_map(|&index| book.quests.get(index)) {
            let here = quest.missions.iter().filter(|it| it.key == key);
            is_news |=
                (quest.key == key && quest.from == after) || here.clone().any(|it| it.is_on(after));
            done.extend(
                here.filter(|it| it.is_done(after) && !it.is_done(before))
                    .map(|it| it.number),
            );
            let asked = quest
                .missions
                .iter()
                .filter(|it| quest.asks_for(it, &now) && !quest.asks_for(it, &old));
            begun.extend(asked.map(|it| it.number));
            let (was_on, is_on) = (quest.is_started(&old), quest.is_started(&now));
            let was_done = was_on && quest.is_done(&old);
            if is_on && quest.is_done(&now) && !was_done {
                feats.push((quest.name.clone(), true));
            } else if is_on && !was_on {
                feats.push((quest.name.clone(), false));
            }
        }

        let (moment, most) = (self.now, self.most_tracked(id));
        let Some(player) = self.quester_mut(id) else {
            return;
        };
        let mut tracked = player.tracked();
        let kept = tracked.len();
        if lets_go {
            tracked.retain(|it| !done.contains(it));
        }
        let fades = tracked.len() < kept;
        if fades {
            let until = moment + COMPLETED_STAYS;
            let gone = done.iter().map(|&it| (it, until));
            player.tracker.fading.extend(gone);
        }
        if auto {
            let new = begun.into_iter().filter(|it| !tracked.contains(it));
            let new: Vec<_> = new.take(most.saturating_sub(tracked.len())).collect();
            tracked.extend(new);
        }
        player.track(&tracked);
        let shows = !tracked.is_empty() || fades;
        let tells = tells && is_news && player.tracker.told_at != Some(moment);
        if tells {
            player.tracker.told_at = Some(moment);
        }
        if fades {
            self.schedule(moment + COMPLETED_STAYS, Due::Untrack(id));
        }
        if shows {
            self.quest_news.insert(id);
        }
        if tells {
            self.tell(id, MessageKind::Event, "Your questlog has been updated.");
        }
        for (name, is_done) in feats.into_iter().filter(|_| celebrates) {
            self.celebrate_feat(id, Feat::Quest { name, is_done });
        }
    }

    /// Missions completed a while ago leave the sight of a player.
    pub(crate) fn untrack(&mut self, id: CreatureId) {
        let now = self.now;
        let Some(player) = self.quester_mut(id) else {
            return;
        };
        let before = player.tracker.fading.len();
        player.tracker.fading.retain(|&(_, until)| until > now);
        if player.tracker.fading.len() < before {
            self.quest_news.insert(id);
        }
    }
}
