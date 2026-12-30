// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia: characters find points of interest in each part
//! of the map, and who discovered a whole area gets something for it.
//!
//! What is where comes from the files of the server. A character keeps which
//! parts it finished and the points of those it began.

mod raids;
mod respawn;

pub use raids::MapRaid;

use std::{collections::BTreeMap, sync::Arc};

use kinetix_core::{Data, Position};
use kinetix_data::atlas::Atlas;

use crate::{
    Creature, CreatureId, Feat, GameEvent, MessageKind, Player, Trigger, World, agenda::Due,
    combat::effect,
};

/// The client leaves an area out of its map with more than a hundred.
const NOT_EXPLORABLE: u8 = 255;
/// Shares of an area, in a hundred, that the client gives more for.
const SHOWS_PEOPLE: u8 = 30;
const SHOWS_PASSAGES: u8 = 70;
const WHOLE: u8 = 100;

/// Half of what a player sees: points are only shown inside it.
const VIEW: (u16, u16) = (8, 6);
const EVERY_MS: u64 = 10_000;

/// "Dedicated Entrepreneur" and "Globetrotter": half of the areas and all.
const HALF_TITLE: u8 = 73;
const WHOLE_TITLE: u8 = 74;

const DONE: &str = "cyclopedia-map.completed";
const EXPLORING: &str = "cyclopedia-map.exploring";
const POINTS: &str = "cyclopedia-map.points-";

/// Something to tell the map of a player.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum MapNews {
    /// Which parts were discovered, and how much of each area.
    Discovered,
    /// What was found in a part.
    Part(u16),
    /// The part where the player is; zero for none.
    Here(u16),
    /// What it walks faster by.
    Speed,
    /// What an area that was discovered shows.
    Passages(u16),
    Creatures(u16),
    /// A creature was defeated for the first time.
    Met(u16),
    Donations,
    Raid {
        place: Position,
        is_on: bool,
    },
    /// How many raids are to come soon to an area, or to a part of it.
    AreaRaids(u16, u8),
    PartRaids(u16, u8),
}

/// How often a creature is found in a part, as the client numbers it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Occurrence {
    Common,
    Rare,
    /// Only sometimes, such as with raids.
    Varying,
}

/// What the world knows about its map besides the files.
#[derive(Debug, Default)]
pub(crate) struct Survey {
    is_open: bool,
    /// Whether the areas of the day were read.
    has_day: bool,
    /// Races of the bestiary in each part.
    creatures: BTreeMap<u16, Vec<(u16, Occurrence)>>,
    raids: raids::RaidMap,
    /// Areas where monsters return faster today.
    pub(crate) improved: Vec<u16>,
}

/// What a player has discovered.
#[derive(Debug, Default)]
pub(crate) struct Journey {
    /// Whether what it kept was read, once it entered.
    is_ready: bool,
    /// Parts it finished, in order.
    done: Vec<u16>,
    here: Option<u16>,
    /// The part whose points the client draws.
    exploring: u16,
    /// Points of the part where it is, while that is not finished.
    points: Vec<Point>,
    speed: u16,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Point {
    place: Position,
    is_found: bool,
    is_shown: bool,
}

/// What a player found in a part.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct PartView {
    /// Whether the client draws its points.
    pub is_current: bool,
    pub total: u8,
    pub found: Vec<Position>,
}

fn is_near(one: Position, other: Position, (x, y): (u16, u16)) -> bool {
    one.z == other.z && one.x.abs_diff(other.x) <= x && one.y.abs_diff(other.y) <= y
}

fn read_points(text: &str) -> Vec<Point> {
    let points = text.split(';').filter_map(|point| {
        let mut numbers = point.split(',').map(str::parse::<u16>);
        let mut next = || numbers.next()?.ok();
        let (x, y, z, found) = (next()?, next()?, next()?, next()?);
        Some(Point {
            place: Position::new(x, y, u8::try_from(z).ok()?),
            is_found: found == 1,
            is_shown: false,
        })
    });
    points.collect()
}

fn write_points(points: &[Point]) -> String {
    let points = points.iter().map(|point| {
        let Position { x, y, z } = point.place;
        format!("{x},{y},{z},{}", u8::from(point.is_found))
    });
    points.collect::<Vec<_>>().join(";")
}

impl Player {
    fn text(&self, name: &str) -> &str {
        match self.data.get(name) {
            Some(Data::Text(text)) => text,
            _ => "",
        }
    }

    fn points_in(&self, part: u16) -> Vec<Point> {
        match self.journey.here {
            Some(here) if here == part && !self.journey.points.is_empty() => {
                self.journey.points.clone()
            }
            _ => read_points(self.text(&format!("{POINTS}{part}"))),
        }
    }

    fn keep_part(&mut self, part: u16, points: &[Point]) {
        let kept = (!points.is_empty()).then(|| Data::Text(write_points(points)));
        self.data.set(&format!("{POINTS}{part}"), kept);
    }

    fn has_part(&self, part: u16) -> bool {
        self.journey.done.binary_search(&part).is_ok()
    }
}

/// How much of an area someone who finished these parts discovered, in a
/// hundred.
fn share(atlas: &Atlas, area: u16, done: &[u16]) -> u8 {
    let parts = atlas.areas.get(&area).map(|area| &area.to_discover);
    let Some(parts) = parts.filter(|parts| !parts.is_empty()) else {
        return NOT_EXPLORABLE;
    };
    let has = |part: &&u16| done.binary_search(part).is_ok();
    let share = parts.iter().filter(has).count() * usize::from(WHOLE) / parts.len();
    u8::try_from(share).unwrap_or(WHOLE)
}

impl World {
    fn explorer(&self, id: CreatureId) -> Option<&Player> {
        self.creature(id)?.player()
    }

    fn traveller(&mut self, id: CreatureId) -> Option<&mut Player> {
        self.creatures.get_mut(id)?.player_mut()
    }

    fn map_news(&mut self, id: CreatureId, news: MapNews) {
        self.emit(GameEvent::MapNews { id, news });
    }

    /// Opens the map to players, once the world has its monsters and raids.
    pub fn open_atlas(&mut self) {
        if self.atlas.parts.is_empty() || std::mem::replace(&mut self.survey.is_open, true) {
            return;
        }
        self.survey_creatures();
        self.renew_improved();
        self.schedule(self.now + EVERY_MS, Due::Atlas);
    }

    /// Every few seconds.
    pub(crate) fn atlas_clock(&mut self) {
        self.schedule(self.now + EVERY_MS, Due::Atlas);
        self.renew_improved();
        self.renew_map_raids();
    }

    /// Which creatures live in each part, and how hard they are to find.
    fn survey_creatures(&mut self) {
        /// ASSUMED(15.40): one is rare if it is alone or takes this long to
        /// come back.
        const RARE_SECONDS: u32 = 600;
        let mut places = BTreeMap::<(u16, u16), (u32, u32)>::new();
        for (race, place, seconds) in self.birthplaces() {
            if let Some(part) = self.atlas.part_at(place).filter(|_| race > 0) {
                let known = places.entry((part, race)).or_insert((0, u32::MAX));
                *known = (known.0 + 1, known.1.min(seconds));
            }
        }
        for (part, race) in self.raid_creatures() {
            places.entry((part, race)).or_insert((0, 0));
        }
        self.survey.creatures.clear();
        for ((part, race), (count, seconds)) in places {
            let occurrence = match count {
                0 => Occurrence::Varying,
                1 => Occurrence::Rare,
                _ if seconds >= RARE_SECONDS => Occurrence::Rare,
                _ => Occurrence::Common,
            };
            let creatures = self.survey.creatures.entry(part).or_default();
            creatures.push((race, occurrence));
        }
    }

    #[must_use]
    pub fn creatures_in(&self, part: u16) -> &[(u16, Occurrence)] {
        self.survey.creatures.get(&part).map_or(&[], |all| all)
    }

    /// The part of the map a tile is in.
    #[must_use]
    pub fn map_part(&self, place: Position) -> Option<u16> {
        self.atlas.part_at(place)
    }

    /// How much of an area a player discovered, in a hundred. More than that
    /// if there is nothing to discover.
    #[must_use]
    pub fn area_share(&self, id: CreatureId, area: u16) -> u8 {
        let done = self.explorer(id).map_or(&[][..], |it| &it.journey.done);
        share(&self.atlas, area, done)
    }

    /// What the client gives for the share of an area: from 0 to 3.
    #[must_use]
    pub fn area_grade(share: u8) -> u8 {
        match share {
            WHOLE => 3,
            SHOWS_PASSAGES..WHOLE => 2,
            SHOWS_PEOPLE..SHOWS_PASSAGES => 1,
            _ => 0,
        }
    }

    #[must_use]
    pub fn has_discovered(&self, id: CreatureId, part: u16) -> bool {
        self.explorer(id)
            .is_some_and(|player| player.has_part(part))
    }

    /// How many areas a player discovered completely.
    #[must_use]
    pub fn areas_discovered(&self, id: CreatureId) -> usize {
        let areas = self.atlas.explorable();
        areas
            .filter(|&(area, _)| self.area_share(id, area) == WHOLE)
            .count()
    }

    /// What a player walks faster by in the areas it discovered.
    #[must_use]
    pub fn explorer_speed(&self, id: CreatureId) -> u16 {
        let rules = self.atlas.rules.speed;
        let Some(others) = self.areas_discovered(id).checked_sub(1) else {
            return 0;
        };
        let others = u16::try_from(others).unwrap_or(u16::MAX);
        let more = rules.each_area.saturating_mul(others);
        rules.first_area.saturating_add(more).min(rules.most)
    }

    /// What it has of that where it is now.
    pub(crate) fn journey_speed(&self, id: CreatureId) -> i32 {
        self.explorer(id)
            .map_or(0, |player| player.journey.speed.into())
    }

    #[must_use]
    pub fn part_view(&self, id: CreatureId, part: u16) -> Option<PartView> {
        let player = self.explorer(id)?;
        self.atlas.parts.get(&part)?;
        let mut view = PartView {
            is_current: player.journey.exploring == part,
            ..PartView::default()
        };
        if player.has_part(part) {
            view.total = self.atlas.rules.points_to_find;
        } else if self.atlas.is_discoverable(part) {
            view.total = self.atlas.rules.points_to_find;
            let points = player.points_in(part);
            let found = points.iter().filter(|point| point.is_found);
            view.found = found.map(|point| point.place).collect();
        }
        Some(view)
    }

    /// Reads what a player discovered, without telling anyone.
    pub(crate) fn recall_journey(&mut self, id: CreatureId) {
        let Some(player) = self.traveller(id) else {
            return;
        };
        let done = player.text(DONE).split(',');
        let mut done: Vec<u16> = done.filter_map(|part| part.parse().ok()).collect();
        done.sort_unstable();
        done.dedup();
        let exploring = match player.data.get(EXPLORING) {
            Some(&Data::Whole(part)) => u16::try_from(part).unwrap_or(0),
            _ => 0,
        };
        player.journey = Journey {
            is_ready: true,
            done,
            exploring,
            ..Journey::default()
        };
    }

    /// Reads what a player that enters has discovered.
    pub fn greet_explorer(&mut self, id: CreatureId) {
        if self.atlas.parts.is_empty() {
            return;
        }
        self.recall_journey(id);
        self.praise_explorer(id);
        self.tell_explored(id, None);
        self.show_atlas(id);
    }

    /// Tells a client all it has to know of the map.
    pub fn show_atlas(&mut self, id: CreatureId) {
        let Some(player) = self.traveller(id).filter(|it| it.journey.is_ready) else {
            return;
        };
        // It shows nothing yet, and comes to where it is.
        player.journey.here = None;
        player.journey.points.clear();
        self.map_news(id, MapNews::Discovered);
        self.map_news(id, MapNews::Donations);
        let areas: Vec<_> = self.atlas.areas.keys().copied().collect();
        for area in areas {
            self.show_area(id, area);
        }
        self.map_news(id, MapNews::Speed);
        self.show_map_raids(id);
        let Some(place) = self.creature(id).map(Creature::position) else {
            return;
        };
        if self.atlas.part_at(place).is_none() {
            self.map_news(id, MapNews::Here(0));
        }
        self.explore(id, place);
    }

    /// What an area shows to who discovered enough of it.
    fn show_area(&mut self, id: CreatureId, area: u16) {
        let grade = Self::area_grade(self.area_share(id, area));
        if grade >= 2 {
            self.map_news(id, MapNews::Passages(area));
        }
        if grade == 3 {
            self.map_news(id, MapNews::Creatures(area));
        }
    }

    /// A player is at another place.
    pub(crate) fn explore(&mut self, id: CreatureId, place: Position) {
        let Some(player) = self.explorer(id).filter(|it| it.journey.is_ready) else {
            return;
        };
        let part = self.atlas.part_at(place);
        if player.journey.here != part {
            self.enter_part(id, part, place);
        }
        self.look_for_points(id, place);
    }

    fn is_to_discover(&self, id: CreatureId, part: u16) -> bool {
        self.atlas.is_discoverable(part) && !self.has_discovered(id, part)
    }

    fn enter_part(&mut self, id: CreatureId, part: Option<u16>, place: Position) {
        // Some things work only in one part of the map.
        let mut worn = (1..=crate::slot::EXTRA).filter_map(|slot| self.gear_in(id, slot));
        if worn.any(|(_, gear)| gear.map_part != 0) {
            self.after_wearing(id);
        }
        self.hide_points(id);
        let Some(player) = self.traveller(id) else {
            return;
        };
        player.journey.points.clear();
        let left = std::mem::replace(&mut player.journey.here, part);
        if left.is_some_and(|left| self.is_to_discover(id, left)) {
            let text = "You left the subarea you have selected for discovery.";
            self.tell(id, MessageKind::Failure, text);
        }
        self.map_news(id, MapNews::Here(part.unwrap_or(0)));
        self.mind_journey(id);
        let Some(part) = part.filter(|&part| self.is_to_discover(id, part)) else {
            return;
        };
        let kept = self
            .explorer(id)
            .map(|it| it.points_in(part))
            .unwrap_or_default();
        if !self.place_points(id, part, kept, place) {
            return;
        }
        self.tell_explored(id, Some(part));
        self.map_news(id, MapNews::Part(part));
        let text = "You entered the subarea you have selected for discovery.";
        self.tell(id, MessageKind::Failure, text);
    }

    /// Gives a player the points of the part where it is, besides those it has
    /// already. They stay out of its sight while there are others.
    fn place_points(
        &mut self,
        id: CreatureId,
        part: u16,
        mut points: Vec<Point>,
        place: Position,
    ) -> bool {
        let wanted = usize::from(self.atlas.rules.points_placed);
        if points.len() < wanted {
            let atlas = Arc::clone(&self.atlas);
            let all = atlas.parts.get(&part).map_or(&[][..], |part| &part.points);
            let mut others: Vec<_> = all.to_vec();
            others.retain(|&other| points.iter().all(|point| point.place != other));
            self.chance.shuffle(&mut others);
            others.sort_by_key(|&other| is_near(other, place, VIEW));
            let free = others.into_iter().filter(|&other| self.is_stand(other));
            let missing = wanted - points.len();
            points.extend(free.take(missing).map(|place| Point {
                place,
                is_found: false,
                is_shown: false,
            }));
        }
        let Some(player) = self.traveller(id).filter(|_| !points.is_empty()) else {
            return false;
        };
        player.keep_part(part, &points);
        player.journey.points = points;
        player.journey.exploring = part;
        player.data.set(EXPLORING, Some(Data::Whole(part.into())));
        true
    }

    /// A player asks what it found in a part.
    pub fn show_part(&mut self, id: CreatureId, part: u16) {
        self.map_news(id, MapNews::Part(part));
    }

    /// Forgets what a player found in a part it did not finish, and gives it
    /// other points.
    pub fn reset_part(&mut self, id: CreatureId, part: u16) {
        if !self.is_to_discover(id, part) {
            return;
        }
        let Some(place) = self.creature(id).map(Creature::position) else {
            return;
        };
        let Some(player) = self.traveller(id).filter(|it| it.journey.is_ready) else {
            return;
        };
        if player.journey.here == Some(part) {
            self.hide_points(id);
            if self.place_points(id, part, Vec::new(), place) {
                self.tell_explored(id, Some(part));
                self.look_for_points(id, place);
            }
        } else {
            // The others are drawn when it goes there.
            player.keep_part(part, &[]);
        }
        self.map_news(id, MapNews::Part(part));
    }

    fn hide_points(&mut self, id: CreatureId) {
        let Some(player) = self.traveller(id) else {
            return;
        };
        let points = player.journey.points.iter_mut();
        let shown =
            points.filter_map(|point| std::mem::take(&mut point.is_shown).then_some(point.place));
        for place in shown.collect::<Vec<_>>() {
            self.end_vortex(id, place);
        }
    }

    fn end_vortex(&mut self, id: CreatureId, position: Position) {
        self.emit(GameEvent::EffectEnded {
            position,
            effect: effect::PINK_VORTEX,
            only: id,
        });
    }

    /// Shows the points a player sees and finds those near it.
    fn look_for_points(&mut self, id: CreatureId, here: Position) {
        let range = self.atlas.rules.find_range;
        let Some(player) = self.traveller(id) else {
            return;
        };
        let (mut shown, mut hidden, mut found) = (Vec::new(), Vec::new(), Vec::new());
        for point in &mut player.journey.points {
            if point.is_found {
                continue;
            }
            // ASSUMED(15.40): as far to every side.
            point.is_found = is_near(point.place, here, (range, range));
            let is_seen = !point.is_found && is_near(point.place, here, VIEW);
            match (std::mem::replace(&mut point.is_shown, is_seen), is_seen) {
                (false, true) => shown.push(point.place),
                (true, false) => hidden.push(point.place),
                _ => {}
            }
            if point.is_found {
                found.push(point.place);
            }
        }
        // It has no end of its own: the client shows it until told otherwise.
        for position in shown {
            self.show_only(id, position, effect::PINK_VORTEX);
        }
        for position in hidden {
            self.end_vortex(id, position);
        }
        for &position in &found {
            self.show_only(id, position, effect::PINK_BEAM);
        }
        if !found.is_empty() {
            self.count_points(id);
        }
    }

    fn show_only(&mut self, id: CreatureId, position: Position, effect: u16) {
        self.emit(GameEvent::Effect {
            position,
            effect,
            by: None,
            only: Some(id),
        });
    }

    fn count_points(&mut self, id: CreatureId) {
        let wanted = usize::from(self.atlas.rules.points_to_find);
        let Some(player) = self.traveller(id) else {
            return;
        };
        let Some(part) = player.journey.here else {
            return;
        };
        let points = std::mem::take(&mut player.journey.points);
        let found = points.iter().filter(|point| point.is_found).count();
        // A map with changes may have fewer places where someone can stand.
        if found >= wanted.min(points.len()) {
            player.journey.points = points;
            return self.finish_part(id, part);
        }
        player.keep_part(part, &points);
        player.journey.points = points;
        self.tell_explored(id, Some(part));
        self.map_news(id, MapNews::Part(part));
        self.tell(id, MessageKind::Event, POINT_FOUND);
    }

    fn finish_part(&mut self, id: CreatureId, part: u16) {
        self.hide_points(id);
        let atlas = Arc::clone(&self.atlas);
        let Some((area, name)) = atlas.parts.get(&part).map(|it| (it.area, &it.name)) else {
            return;
        };
        let Some(player) = self.traveller(id) else {
            return;
        };
        let journey = &mut player.journey;
        journey.points.clear();
        journey.exploring = 0;
        if let Err(at) = journey.done.binary_search(&part) {
            journey.done.insert(at, part);
        }
        let done = journey.done.iter().map(ToString::to_string);
        let done = done.collect::<Vec<_>>().join(",");
        player.data.set(DONE, Some(Data::Text(done)));
        player.data.set(EXPLORING, None);
        player.keep_part(part, &[]);
        self.tell_explored(id, Some(part));
        self.map_news(id, MapNews::Part(part));
        self.map_news(id, MapNews::Discovered);
        self.celebrate_feat(id, Feat::Part(part));
        if self.area_share(id, area) == WHOLE {
            self.celebrate_feat(id, Feat::Area(area));
            self.praise_explorer(id);
            self.tell(id, MessageKind::Event, POINT_FOUND);
            let count = self.areas_discovered(id);
            for milestone in atlas.rules.messages.iter().filter(|it| it.areas == count) {
                self.tell(id, MessageKind::Highlight, &milestone.text);
            }
            self.map_news(id, MapNews::Speed);
            self.mind_journey(id);
            self.show_raid_notices(id);
        } else {
            let text = format!("Congratulations! You discovered subarea {name} completely!");
            self.tell(id, MessageKind::Event, &text);
        }
        self.show_area(id, area);
    }

    /// The speed only helps inside the areas a player discovered.
    fn mind_journey(&mut self, id: CreatureId) {
        let here = self.explorer(id).and_then(|player| player.journey.here);
        let area = here.and_then(|here| Some(self.atlas.parts.get(&here)?.area));
        let knows = area.is_some_and(|area| self.area_share(id, area) == WHOLE);
        let speed = if knows { self.explorer_speed(id) } else { 0 };
        if let Some(player) = self.traveller(id)
            && std::mem::replace(&mut player.journey.speed, speed) != speed
        {
            self.refresh_speed(id);
        }
    }

    /// Achievements and titles for what a player discovered.
    fn praise_explorer(&mut self, id: CreatureId) {
        let atlas = Arc::clone(&self.atlas);
        let (mut count, mut total) = (0, 0);
        for (area, facts) in atlas.explorable() {
            total += 1;
            if self.area_share(id, area) == WHOLE {
                count += 1;
                if let Some(name) = &facts.achievement {
                    self.achieve_named(id, name);
                }
            }
        }
        for (title, needed) in [(HALF_TITLE, total), (WHOLE_TITLE, 2 * total)] {
            if total > 0 && 2 * count >= needed {
                self.give_title(id, title);
            }
        }
    }

    fn achieve_named(&mut self, id: CreatureId, name: &str) {
        let known = self.achievements.iter().find(|(_, it)| *it.name == *name);
        if let Some(number) = known.map(|(&number, _)| number) {
            self.achieve(id, number);
        }
    }

    /// Tells scripts how far a player came, for its quest log.
    fn tell_explored(&mut self, id: CreatureId, part: Option<u16>) {
        let areas = self.areas_discovered(id);
        let found = part.map_or(0, |part| self.points_found(id, part));
        self.triggers.push_back(Trigger::Explored {
            id,
            part: part.map(|part| (part, found)),
            areas,
        });
    }

    fn points_found(&self, id: CreatureId, part: u16) -> usize {
        let most = usize::from(self.atlas.rules.points_to_find);
        if self.has_discovered(id, part) {
            return most;
        }
        let points = self.explorer(id).map(|player| player.points_in(part));
        let found = points.iter().flatten().filter(|point| point.is_found);
        found.count().min(most)
    }

    /// What is wrong between the files of the map and the rest of the world.
    #[must_use]
    pub fn atlas_problems(&self) -> Vec<String> {
        let known = |name: &str| self.achievements.values().any(|it| *it.name == *name);
        let areas = self.atlas.areas.values();
        let names = areas.filter_map(|area| area.achievement.as_deref());
        let donor = Some(&*self.atlas.rules.respawn.donor_achievement);
        names
            .chain(donor.filter(|name| !name.is_empty()))
            .filter(|name| !known(name))
            .map(|name| format!("there is no achievement called {name:?}"))
            .collect()
    }
}

const POINT_FOUND: &str = "Well done! You discovered a point of interest!";
