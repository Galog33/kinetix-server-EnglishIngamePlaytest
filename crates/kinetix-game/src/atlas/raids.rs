// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Raids on the map of the Cyclopedia: those that are going on, for everyone,
//! and those that come soon, for who discovered the area.

use std::collections::BTreeMap;

use kinetix_core::{GROUND_FLOOR, Position};
use kinetix_data::raids::{Happening, Raid};

use super::{MapNews, WHOLE};
use crate::{CreatureId, World};

const MINUTE: u64 = 60;

/// A raid that scripts bring by themselves, as those of festivals.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MapRaid {
    pub place: Position,
    pub is_running: bool,
    /// In Unix time, if it is still to come.
    pub starts_at: Option<u64>,
}

#[derive(Debug, Default)]
pub(super) struct RaidMap {
    /// Those of scripts, by the name they gave.
    of_scripts: BTreeMap<Box<str>, MapRaid>,
    /// Where each one that players see is, and until when.
    shown: BTreeMap<Box<str>, (Position, u64)>,
    notices: Notices,
}

/// How many raids come soon to each area and to each part.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
struct Notices {
    areas: BTreeMap<u16, u8>,
    parts: BTreeMap<u16, u8>,
}

/// The middle of the first place monsters come to.
fn middle(raid: &Raid) -> Option<Position> {
    raid.steps.iter().find_map(|step| match &step.what {
        Happening::Wave { areas, .. } => areas.first().map(|(from, to)| {
            Position::new(
                from.x.midpoint(to.x),
                from.y.midpoint(to.y),
                from.z.midpoint(to.z),
            )
        }),
        Happening::Warning(_) => None,
    })
}

impl World {
    /// Puts a raid of a script on the map, or takes it from there.
    pub fn set_map_raid(&mut self, name: &str, raid: Option<MapRaid>) {
        let raids = &mut self.survey.raids.of_scripts;
        match raid {
            Some(raid) => drop(raids.insert(name.into(), raid)),
            None => drop(raids.remove(name)),
        }
    }

    /// The part and the race of what comes with raids.
    pub(super) fn raid_creatures(&self) -> Vec<(u16, u16)> {
        let mut found = Vec::new();
        for news in self.raids() {
            let Some(part) = middle(news.raid).and_then(|at| self.atlas.part_at(at)) else {
                continue;
            };
            for step in &news.raid.steps {
                let Happening::Wave { monsters, .. } = &step.what else {
                    continue;
                };
                let kinds = monsters.iter().filter_map(|it| self.monster_kind(&it.name));
                let races = kinds.filter_map(|kind| Some(kind.beast.as_ref()?.race));
                found.extend(races.filter(|&race| race > 0).map(|race| (part, race)));
            }
        }
        found
    }

    /// Raids that players may know of. One without a warning is a surprise,
    /// and the map tells nothing about it (TibiaQA).
    fn known_raids(&self) -> Vec<(Box<str>, MapRaid)> {
        let now = self.unix_time();
        let announced = self.raids().filter(|news| news.raid.is_announced());
        let own = announced.filter_map(|news| {
            let raid = MapRaid {
                place: middle(news.raid)?,
                is_running: news.is_running,
                starts_at: news.starts_in.map(|left| now + left),
            };
            Some((news.raid.name.clone(), raid))
        });
        let others = self.survey.raids.of_scripts.iter();
        own.chain(others.map(|(name, &raid)| (name.clone(), raid)))
            .collect()
    }

    pub(super) fn renew_map_raids(&mut self) {
        let raids = self.known_raids();
        self.renew_shown(&raids);
        let notices = self.count_notices(&raids);
        let before = std::mem::replace(&mut self.survey.raids.notices, notices.clone());
        if before == notices {
            return;
        }
        let changes = |before: &BTreeMap<u16, u8>, after: &BTreeMap<u16, u8>| {
            let ended = before.keys().filter(|&id| !after.contains_key(id));
            let ended = ended.map(|&id| (id, 0));
            let new = after.iter().map(|(&id, &count)| (id, count));
            let new = new.filter(|(id, count)| before.get(id) != Some(count));
            ended.chain(new).collect::<Vec<_>>()
        };
        let areas = changes(&before.areas, &notices.areas);
        let parts = changes(&before.parts, &notices.parts);
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            self.tell_notices(id, &areas, &parts);
        }
    }

    fn renew_shown(&mut self, raids: &[(Box<str>, MapRaid)]) {
        // ASSUMED(15.40): how long one stays on the map after it came.
        let stays = u64::from(self.atlas.rules.raids.stays) * MINUTE;
        let now = self.unix_time();
        let mut changes = Vec::new();
        let shown = &mut self.survey.raids.shown;
        for (name, raid) in raids.iter().filter(|(_, raid)| raid.is_running) {
            let seen = shown.entry(name.clone()).or_insert_with(|| {
                changes.push((raid.place, true));
                (raid.place, now)
            });
            seen.1 = now + stays;
        }
        shown.retain(|_, &mut (place, until)| {
            let stays = until > now;
            if !stays {
                changes.push((place, false));
            }
            stays
        });
        if changes.is_empty() {
            return;
        }
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            for &(place, is_on) in &changes {
                self.map_news(id, MapNews::Raid { place, is_on });
            }
        }
    }

    fn count_notices(&self, raids: &[(Box<str>, MapRaid)]) -> Notices {
        let rules = self.atlas.rules.raids;
        let (area_notice, part_notice) = (
            u64::from(rules.area_notice) * MINUTE,
            u64::from(rules.part_notice) * MINUTE,
        );
        let now = self.unix_time();
        let mut notices = Notices::default();
        for (_, raid) in raids.iter().filter(|(_, raid)| !raid.is_running) {
            let left = raid.starts_at.and_then(|starts| starts.checked_sub(now));
            let part = self.atlas.part_at(raid.place);
            let (Some(left @ 1..), Some(part)) = (left, part) else {
                continue;
            };
            let Some(area) = self
                .atlas
                .area_at(raid.place)
                .filter(|_| left <= area_notice)
            else {
                continue;
            };
            let count = notices.areas.entry(area).or_default();
            *count = count.saturating_add(1);
            // The part of one under the ground is never told (TibiaWiki).
            if left <= part_notice && raid.place.z <= GROUND_FLOOR {
                let count = notices.parts.entry(part).or_default();
                *count = count.saturating_add(1);
            }
        }
        notices
    }

    fn tell_notices(&mut self, id: CreatureId, areas: &[(u16, u8)], parts: &[(u16, u8)]) {
        for &(area, count) in areas {
            if self.area_share(id, area) == WHOLE {
                self.map_news(id, MapNews::AreaRaids(area, count));
            }
        }
        for &(part, count) in parts {
            let area = self.atlas.parts.get(&part).map(|part| part.area);
            if area.is_some_and(|area| self.area_share(id, area) == WHOLE) {
                self.map_news(id, MapNews::PartRaids(part, count));
            }
        }
    }

    pub(super) fn show_raid_notices(&mut self, id: CreatureId) {
        let Notices { areas, parts } = &self.survey.raids.notices;
        let areas: Vec<_> = areas.iter().map(|(&id, &count)| (id, count)).collect();
        let parts: Vec<_> = parts.iter().map(|(&id, &count)| (id, count)).collect();
        self.tell_notices(id, &areas, &parts);
    }

    pub(super) fn show_map_raids(&mut self, id: CreatureId) {
        let shown = self.survey.raids.shown.values();
        for place in shown.map(|&(place, _)| place).collect::<Vec<_>>() {
            self.map_news(id, MapNews::Raid { place, is_on: true });
        }
        self.show_raid_notices(id);
    }
}
