// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who hunts in a copy of the map: going in from the edge of a hunt, coming
//! out, and the time each character has for it in a day.

use std::collections::VecDeque;

use kinetix_core::{Data, Position};
use kinetix_data::{
    items::Role,
    zones::{Shape, ZoneKind},
};
use rustc_hash::FxHashMap;

use crate::{
    Creature, CreatureId, GameEvent, InstanceId, InstanceRefusal, MessageKind, PartyId, Player,
    Skull, World, agenda::Due,
};

const EVERY_MS: u64 = 1_000;
/// When a player is told that its time runs out, in seconds before the end.
const WARNINGS: [u32; 3] = [600, 300, 60];

/// What a character did today. All of it counts for one day of the server.
const DAY: &str = "instances.day";
const SPENT: &str = "instances.seconds";
const HOURS_BOUGHT: &str = "instances.hours-bought";
const EXPERIENCE_BOUGHT: &str = "instances.experience-bought";
const IS_RELIEVED: &str = "instances.relieved";

#[derive(Clone, Copy, Debug)]
struct Visit {
    instance: InstanceId,
    /// Since when it is in the copy of a party it does not belong to.
    stranger_since: Option<u64>,
}

/// The last time a character was in a copy of an area.
#[derive(Clone, Copy, Debug)]
struct Past {
    ground: usize,
    instance: InstanceId,
    left_at: u64,
}

/// The place of who left the game in a copy.
#[derive(Clone, Copy, Debug)]
struct Seat {
    instance: InstanceId,
    place: Position,
    until: u64,
}

/// What a player at the edge of a hunt was last told.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Offer {
    ground: usize,
    refusal: Option<InstanceRefusal>,
}

#[derive(Debug, Default)]
pub(crate) struct Visits {
    here: FxHashMap<CreatureId, Visit>,
    /// Tiles close to the edge of each hunt.
    edges: FxHashMap<Position, u16>,
    /// Where each area is gone into.
    entrances: Vec<Box<[Position]>>,
    offers: FxHashMap<CreatureId, Offer>,
    past: FxHashMap<u32, Vec<Past>>,
    seats: FxHashMap<u32, Seat>,
    is_ticking: bool,
}

/// What a character has of its time in a day, in seconds.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct InstanceTime {
    pub left: u32,
    pub whole: u32,
    /// Whether monsters give less experience now.
    pub is_worse: bool,
    pub hours_bought: u32,
    pub experience_bought: u32,
}

/// What may be bought for gold.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum InstanceGood {
    /// All the time of the day back.
    Hours,
    /// No less experience until the hours end.
    Experience,
}

/// What the window at the edge of a hunt, or inside of its copy, shows.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct InstanceView {
    pub ground: usize,
    pub is_inside: bool,
    pub time: InstanceTime,
    pub loot_loss: u8,
    pub refusal: Option<InstanceRefusal>,
}

/// Whose way into a copy it is.
enum Way {
    Open(InstanceId),
    New,
}

impl Player {
    fn counted(&self, name: &str, day: u32) -> u32 {
        let whole = |name| self.data.get(name).and_then(Data::whole);
        let is_today = whole(DAY) == Some(day.into());
        let count = whole(name).filter(|_| is_today);
        count.and_then(|it| u32::try_from(it).ok()).unwrap_or(0)
    }

    fn count_today(&mut self, name: &str, day: u32, count: u32) {
        if self.data.get(DAY).and_then(Data::whole) != Some(day.into()) {
            for old in [SPENT, HOURS_BOUGHT, EXPERIENCE_BOUGHT, IS_RELIEVED] {
                self.data.set(old, None);
            }
            self.data.set(DAY, Some(Data::Whole(day.into())));
        }
        self.keep(name, count);
    }
}

/// What a copy is worth: a hundred less its loss.
fn rest_of(percent: u8) -> f64 {
    f64::from(100_u8.saturating_sub(percent)) / 100.0
}

impl World {
    fn is_player(&self, id: CreatureId) -> bool {
        self.creature(id).is_some_and(|it| it.player().is_some())
    }

    ///////////////////////////////////////////////////////////// the edges

    /// Finds where each hunt is gone into, and the tiles close to there.
    pub(crate) fn chart_edges(&mut self) -> Vec<Box<str>> {
        let steps = self.instance_rules.waits.steps_from_edge;
        let mut unreached = Vec::new();
        let mut edges = FxHashMap::default();
        let mut entrances = Vec::new();
        for (number, ground) in (0_u16..).zip(self.instance_grounds()) {
            if ground.zone.kind != ZoneKind::Hunt {
                entrances.push(Box::default());
                continue;
            }
            let ways = self.ways_into(&ground.shape);
            if ways.is_empty() {
                unreached.push(ground.zone.name.clone());
            }
            for place in self.close_to(&ways, &ground.shape, steps) {
                edges.entry(place).or_insert(number);
            }
            entrances.push(ways.into());
        }
        self.visits.edges = edges;
        self.visits.entrances = entrances;
        unreached
    }

    /// Whether one could walk there, with every door open.
    fn is_way(&self, at: Position) -> bool {
        let traits = self.traits(at);
        let is_door = || {
            let mut stack = self.stack(at).into_iter().flatten();
            stack.any(|item| {
                let kind = self.types.get(item.type_id());
                kind.is_some_and(|kind| kind.role == Role::Door)
            })
        };
        traits.has_ground() && (!traits.blocks() || is_door())
    }

    /// Tiles of an area that one reaches from outside of it, or from where one
    /// goes out: across its line, by stairs, holes, ladders and teleports.
    fn ways_into(&self, shape: &Shape) -> Vec<Position> {
        let mut found = Vec::new();
        let around = |at: Position| {
            let sides = (-1..=1).flat_map(|dy| (-1..=1).map(move |dx| (dx, dy)));
            sides.filter_map(move |(dx, dy)| at.offset(dx, dy, 0))
        };
        let stands =
            |at: &Position| shape.contains(*at) && self.is_way(*at) && self.is_stand_or_door(*at);
        for at in shape.tiles() {
            if !self.traits(at).has_ground() {
                continue;
            }
            let leads_out = |at: Position| {
                let (_, end) = self.carried_from(at);
                end != at && !shape.contains(end)
            };
            let climbs_out = |at: Position| {
                let mut stack = self.stack(at).into_iter().flatten();
                let is_ladder = stack.any(|item| {
                    let kind = self.types.get(item.type_id());
                    kind.is_some_and(|kind| kind.role == Role::Ladder)
                });
                is_ladder
                    && self
                        .top_of_ladder(at)
                        .is_some_and(|top| !shape.contains(top))
            };
            if leads_out(at) || climbs_out(at) {
                found.extend(around(at).filter(stands));
            }
            if stands(&at) && around(at).any(|it| !shape.contains(it) && self.is_way(it)) {
                found.push(at);
            }
            // Holes and stairs of other floors that lead here.
            for floor in [-1, 1] {
                let near = (-2..=2).flat_map(|dy| (-2..=2).map(move |dx| (dx, dy)));
                let near = near.filter_map(|(dx, dy)| at.offset(dx, dy, floor));
                let mut near = near.filter(|&it| !shape.contains(it));
                if near.any(|it| {
                    self.traits(it).floor_change.is_some() && self.carried_from(it).1 == at
                }) {
                    found.push(at);
                }
            }
        }
        let teleports = self.map.teleports();
        let teleports = teleports.filter(|&(from, to)| !shape.contains(from) && shape.contains(to));
        found.extend(teleports.map(|(_, to)| to));
        found.sort_unstable_by_key(|at| (at.z, at.y, at.x));
        found.dedup();
        found
    }

    fn is_stand_or_door(&self, at: Position) -> bool {
        self.carried_from(at).1 == at
    }

    /// Tiles of an area that many steps from some of them, or fewer.
    fn close_to(&self, from: &[Position], shape: &Shape, steps: u8) -> Vec<Position> {
        let mut known: FxHashMap<Position, u8> = from.iter().map(|&at| (at, 0)).collect();
        let mut next: VecDeque<_> = from.iter().copied().collect();
        while let Some(at) = next.pop_front() {
            let far = known.get(&at).copied().unwrap_or(steps);
            if far >= steps {
                continue;
            }
            let sides = (-1..=1).flat_map(|dy| (-1..=1).map(move |dx| (dx, dy)));
            for (dx, dy) in sides {
                let Some(to) = at.offset(dx, dy, 0) else {
                    continue;
                };
                if !known.contains_key(&to) && shape.contains(to) && self.is_way(to) {
                    known.insert(to, far + 1);
                    next.push_back(to);
                }
            }
        }
        known.into_keys().collect()
    }

    /// The hunt whose edge a place of the map is close to.
    #[must_use]
    pub fn hunt_at_edge(&self, at: Position) -> Option<usize> {
        self.visits.edges.get(&at).map(|&ground| ground.into())
    }

    /// Where someone who was in a copy comes back to the game: at the closest
    /// way out, and not among the monsters.
    pub(crate) fn way_out_of(&self, place: Position) -> Option<Position> {
        const FLOOR: u32 = 100;
        let ground = self.ground_of(place)?;
        let here = self.true_place(place);
        let ways = self.visits.entrances.get(ground)?.iter().copied();
        let far = |at: &Position| {
            let across = u32::from(at.x.abs_diff(here.x).max(at.y.abs_diff(here.y)));
            across + u32::from(at.z.abs_diff(here.z)) * FLOOR
        };
        Some(ways.min_by_key(far).unwrap_or(here))
    }

    /////////////////////////////////////////////////////////////// the time

    /// How a character stands today.
    #[must_use]
    pub fn instance_time(&self, id: CreatureId) -> InstanceTime {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return InstanceTime::default();
        };
        let rules = self.instance_rules.time;
        let minutes = match player.is_premium(self.unix_time()) {
            true => rules.premium_minutes,
            false => rules.free_minutes,
        };
        let (day, whole) = (self.server_day(), u32::from(minutes) * 60);
        let spent = player.counted(SPENT, day).min(whole);
        InstanceTime {
            left: whole - spent,
            whole,
            is_worse: spent > 0
                && spent >= whole / 2
                && rules.experience_loss > 0
                && player.counted(IS_RELIEVED, day) == 0,
            hours_bought: player.counted(HOURS_BOUGHT, day),
            experience_bought: player.counted(EXPERIENCE_BOUGHT, day),
        }
    }

    /// Gold for the next purchase of today. `None` if there is none.
    #[must_use]
    pub fn instance_price(&self, id: CreatureId, good: InstanceGood) -> Option<u64> {
        let time = self.instance_time(id);
        let level = self.creature(id)?.player()?.level;
        let prices = &self.instance_rules.prices;
        let (prices, bought, helps) = match good {
            InstanceGood::Hours => (&prices.hours, time.hours_bought, time.left < time.whole),
            InstanceGood::Experience => (
                &prices.experience,
                time.experience_bought,
                time.is_worse && time.left > 0,
            ),
        };
        let price = prices
            .get(usize::try_from(bought).ok()?)
            .filter(|_| helps)?;
        Some(u64::from(*price) * u64::from(level))
    }

    /// Sells time or experience to a player that agreed to pay that much. The
    /// price told to it may be old, and nothing is sold for another.
    ///
    /// # Errors
    /// Fails if there is nothing to sell or not enough gold.
    pub fn buy_in_instance(
        &mut self,
        id: CreatureId,
        good: InstanceGood,
        agreed: u64,
    ) -> Result<(), crate::Refusal> {
        let price = self
            .instance_price(id, good)
            .filter(|&price| price == agreed);
        let price = price.ok_or(crate::Refusal::NotPossible)?;
        self.pay(id, price, true)?;
        let (time, day) = (self.instance_time(id), self.server_day());
        if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
            match good {
                InstanceGood::Hours => {
                    player.count_today(HOURS_BOUGHT, day, time.hours_bought + 1);
                    player.count_today(SPENT, day, 0);
                    // What it bought against the loss was for the hours it had.
                    player.count_today(IS_RELIEVED, day, 0);
                }
                InstanceGood::Experience => {
                    player.count_today(EXPERIENCE_BOUGHT, day, time.experience_bought + 1);
                    player.count_today(IS_RELIEVED, day, 1);
                }
            }
        }
        let text = match good {
            InstanceGood::Hours => "Your hunting time in instances is full again.",
            InstanceGood::Experience => "You get full experience in instances again.",
        };
        self.tell(id, MessageKind::Event, text);
        self.to_save.push(id);
        self.tell_once(GameEvent::InstanceNews { id });
        Ok(())
    }

    /// What of the usual experience a player gets where it is.
    pub(crate) fn instance_lesson(&self, id: CreatureId) -> f64 {
        let loses = self.hunts_alone(id) && self.instance_time(id).is_worse;
        rest_of(if loses {
            self.instance_rules.time.experience_loss
        } else {
            0
        })
    }

    /// What of the usual loot there is at a place.
    pub(crate) fn instance_loot(&self, at: Position) -> f64 {
        let ground = self.ground_of(at);
        let ground = ground.and_then(|it| self.instance_grounds().get(it));
        rest_of(ground.map_or(0, |it| self.instance_rules.loot_loss(&it.zone)))
    }

    /// Whether a player is in the copy of a hunt.
    #[must_use]
    pub fn hunts_alone(&self, id: CreatureId) -> bool {
        let visit = self.visits.here.get(&id);
        visit.is_some_and(|visit| self.kind_of(visit.instance) == Some(ZoneKind::Hunt))
    }

    /// Whether a player is in a copy, of a hunt or of the room of a boss.
    #[must_use]
    pub fn is_in_instance(&self, id: CreatureId) -> bool {
        self.visits.here.contains_key(&id)
    }

    ////////////////////////////////////////////////////////////// going in

    /// What a player at the edge of a hunt, or in its copy, has to know.
    #[must_use]
    pub fn instance_view(&self, id: CreatureId) -> Option<InstanceView> {
        let at = self.creature(id)?.position();
        let inside = self.ground_of(at);
        let ground = inside.or_else(|| self.hunt_at_edge(at))?;
        let zone = &self.instance_grounds().get(ground)?.zone;
        Some(InstanceView {
            ground,
            is_inside: inside.is_some(),
            time: self.instance_time(id),
            loot_loss: self.instance_rules.loot_loss(zone),
            refusal: match inside {
                Some(_) => None,
                None => self.way_in(id, ground).err(),
            },
        })
    }

    /// Whether a character may go in a copy of a hunt from where it is.
    fn way_in(&self, id: CreatureId, ground: usize) -> Result<Way, InstanceRefusal> {
        use InstanceRefusal as Because;
        let creature = self.creature(id).ok_or(Because::Unknown)?;
        let player = creature.player().ok_or(Because::Unknown)?;
        let zone = &self
            .instance_grounds()
            .get(ground)
            .ok_or(Because::Unknown)?
            .zone;
        if creature.health() == 0 || self.hunt_at_edge(creature.position()) != Some(ground) {
            return Err(Because::TooFar);
        }
        if player.skull >= Skull::Red && player.skull <= Skull::Black {
            return Err(Because::Skull);
        }
        if player.locked {
            return Err(Because::Fighting);
        }
        let needed = self.instance_rules.blessings(zone);
        if player.protections() < needed {
            return Err(Because::Blessings(needed));
        }
        if self.instance_time(id).left == 0 {
            return Err(Because::NoTime);
        }
        let waits = self.instance_rules.waits;
        let past = self.visits.past.get(&player.character);
        let past = past.map_or(&[][..], Vec::as_slice);
        let left = |since: u64, seconds: u16| {
            let until = since + u64::from(seconds) * 1000;
            let left = until.saturating_sub(self.now).div_ceil(1000);
            u32::try_from(left).ok().filter(|&left| left > 0)
        };
        let last = past.iter().map(|it| it.left_at).max();
        if let Some(wait) = last.and_then(|last| left(last, waits.again_seconds)) {
            return Err(Because::Again(wait));
        }
        let own = self.own_copy(id, ground);
        let other = past
            .iter()
            .filter(|it| it.ground == ground && Some(it.instance) != own);
        let other = other.map(|it| it.left_at).max();
        if let Some(wait) = other.and_then(|last| left(last, waits.other_copy_seconds)) {
            return Err(Because::Again(wait));
        }
        match own {
            Some(own) => Ok(Way::Open(own)),
            None if self.has_room_for_copy(ground) => Ok(Way::New),
            None => Err(Because::Busy),
        }
    }

    /// The open copy of an area that a player belongs to: that of its party
    /// or one that it made alone, or else someone of the party did.
    fn own_copy(&self, id: CreatureId, ground: usize) -> Option<InstanceId> {
        if let Some(party) = self.party_of(id) {
            let mut open = self.open_copies(ground);
            if let Some((copy, _)) = open.find(|(_, owner)| owner.party == Some(party)) {
                return Some(copy);
            }
        }
        [id].into_iter().chain(self.companions(id)).find_map(|one| {
            let character = self.character_of(one)?;
            let mut open = self.open_copies(ground);
            let made = open.find(|(_, owner)| {
                let is_alone = owner.party.is_none_or(|it| self.party(it).is_none());
                is_alone && owner.founder == character
            });
            made.map(|(copy, _)| copy)
        })
    }

    /// Takes a player into the copy of the hunt whose edge it is close to.
    ///
    /// # Errors
    /// Tells why it stays where it is.
    pub fn enter_instance(&mut self, id: CreatureId) -> Result<InstanceId, InstanceRefusal> {
        let at = self.creature(id).map(Creature::position);
        let at = at.ok_or(InstanceRefusal::Unknown)?;
        let ground = self.hunt_at_edge(at).ok_or(InstanceRefusal::TooFar)?;
        let copy = match self.way_in(id, ground)? {
            Way::Open(copy) => {
                if let Some(owner) = self.owner_of(copy) {
                    let party = self.party_of(id);
                    self.set_owner(copy, Owner { party, ..owner });
                }
                copy
            }
            Way::New => {
                let owner = Owner {
                    founder: self.character_of(id).unwrap_or(0),
                    party: self.party_of(id),
                };
                self.open_instance_for(ground, owner)?
            }
        };
        let place = self.place_in_instance(copy, at);
        let place = place.map(|place| self.room_beside(place));
        self.go_through(id, place.ok_or(InstanceRefusal::Unknown)?);
        Ok(copy)
    }

    /// Takes a player out of a copy, to where it is on the map.
    pub fn leave_instance(&mut self, id: CreatureId) -> bool {
        let at = self.creature(id).map(Creature::position);
        let Some(at) = at.filter(|&at| self.instance_at(at).is_some()) else {
            return false;
        };
        let place = self.room_beside(self.outside_of(at));
        self.go_through(id, place);
        true
    }

    /// Takes a player from a copy or into one.
    fn go_through(&mut self, id: CreatureId, to: Position) {
        self.abandon_walk(id);
        self.relocate(id, to);
    }

    fn bring_servants(&mut self, id: CreatureId, to: Position) {
        for servant in self.summons(id).collect::<Vec<_>>() {
            if let Some(creature) = self.creature_mut(servant) {
                creature.target = None;
            }
            let place = self.room_beside(to);
            self.relocate(servant, place);
        }
    }

    /// The closest free place one could walk to from here, or this one.
    pub(crate) fn room_beside(&self, at: Position) -> Position {
        if self.is_resting_place(at) {
            return at;
        }
        self.place_in_crowd(at).unwrap_or(at)
    }

    /// Where a player that goes to a place ends up: over the line of a copy
    /// begins the map that all others see.
    pub(crate) fn over_the_line(&self, id: CreatureId, to: Position) -> Position {
        let crosses =
            self.is_player(id) && self.instance_at(to).is_some() && !self.is_inside_instance(to);
        if crosses {
            self.room_beside(self.outside_of(to))
        } else {
            to
        }
    }

    /// Takes note of where a player is now, `None` if it left the game.
    pub(crate) fn note_visit(&mut self, id: CreatureId, to: Option<Position>) {
        if self.instance_grounds().is_empty() || !self.is_player(id) {
            return;
        }
        let was = self.visits.here.get(&id).map(|visit| visit.instance);
        let is = to.and_then(|to| self.instance_at(to));
        if was != is {
            let kinds = [was, is].map(|it| it.and_then(|it| self.kind_of(it)));
            if let Some(was) = was {
                self.end_visit(id, was, to.is_none());
            }
            if let Some(instance) = is {
                self.begin_visit(id, instance);
            }
            // Those who serve it go along, as if nobody had gone anywhere.
            if let Some(to) = to.filter(|_| kinds.contains(&Some(ZoneKind::Hunt))) {
                self.attack(id, None);
                self.bring_servants(id, to);
            }
        }
        if let Some(at) = to.filter(|_| is.is_none()) {
            self.note_edge(id, at);
        } else {
            self.visits.offers.remove(&id);
        }
    }

    fn begin_visit(&mut self, id: CreatureId, instance: InstanceId) {
        let visit = Visit {
            instance,
            stranger_since: None,
        };
        self.visits.here.insert(id, visit);
        self.set_empty_since(instance, None);
        if let Some(character) = self.character_of(id) {
            self.visits.seats.remove(&character);
        }
        self.tell_once(GameEvent::InstanceNews { id });
        self.tell_once(GameEvent::InstanceCrossed { id });
        self.start_visit_clock();
    }

    fn end_visit(&mut self, id: CreatureId, instance: InstanceId, is_gone: bool) {
        self.visits.here.remove(&id);
        let is_empty = !self.visits.here.values().any(|it| it.instance == instance);
        if is_empty {
            self.set_empty_since(instance, Some(self.now));
        }
        let ground = self.ground_of_copy(instance);
        if let (Some(character), Some(ground)) = (self.character_of(id), ground) {
            let past = self.visits.past.entry(character).or_default();
            past.retain(|it| it.ground != ground || it.instance != instance);
            past.push(Past {
                ground,
                instance,
                left_at: self.now,
            });
        }
        if !is_gone {
            self.tell_once(GameEvent::InstanceNews { id });
            self.tell_once(GameEvent::InstanceCrossed { id });
        }
        self.start_visit_clock();
    }

    /// Keeps the place of who leaves the game in the copy of a hunt.
    pub(crate) fn keep_seat(&mut self, id: CreatureId) {
        let Some(creature) = self.creature(id).filter(|it| it.health() > 0) else {
            return;
        };
        let (place, character) = (creature.position(), self.character_of(id));
        // Who died comes back in a temple.
        let dies = creature.player().is_none_or(|it| it.returns_to.is_some());
        if let (Some(character), Some(instance)) = (character, self.instance_at(place))
            && !dies
        {
            let minutes = u64::from(self.instance_rules.waits.kept_minutes);
            let seat = Seat {
                instance,
                place,
                until: self.now + minutes * 60_000,
            };
            self.visits.seats.insert(character, seat);
        }
    }

    /// Where a character was in a copy when it left the game, if that is
    /// still kept for it.
    #[must_use]
    pub fn kept_place(&self, character: u32) -> Option<Position> {
        let seat = self.visits.seats.get(&character)?;
        let is_there = self.instance_at(seat.place) == Some(seat.instance);
        (is_there && self.now < seat.until).then_some(seat.place)
    }

    fn note_edge(&mut self, id: CreatureId, at: Position) {
        let offer = self.hunt_at_edge(at).map(|ground| Offer {
            ground,
            refusal: self.way_in(id, ground).err(),
        });
        let before = self.visits.offers.get(&id).copied();
        match offer {
            Some(offer) => {
                self.visits.offers.insert(id, offer);
                self.start_visit_clock();
            }
            None => {
                self.visits.offers.remove(&id);
            }
        }
        let same = |one: Offer, other: Offer| {
            use InstanceRefusal::Again;
            // The client counts the seconds by itself, one after the other.
            let passes = match (one.refusal, other.refusal) {
                (Some(Again(before)), Some(Again(now))) => {
                    before.checked_sub(now).is_some_and(|passed| passed <= 2)
                }
                (before, now) => before == now,
            };
            one.ground == other.ground && passes
        };
        let is_known = match (before, offer) {
            (Some(before), Some(offer)) => same(before, offer),
            (None, None) => true,
            _ => false,
        };
        if !is_known {
            self.tell_once(GameEvent::InstanceNews { id });
        }
    }

    ////////////////////////////////////////////////////////////// the clock

    pub(crate) fn start_visit_clock(&mut self) {
        if !self.visits.is_ticking {
            self.visits.is_ticking = true;
            self.schedule(self.now + EVERY_MS, Due::Visits);
        }
    }

    /// Once a second while someone is in a copy, at an edge, or may come back.
    pub(crate) fn visit_clock(&mut self) {
        self.visits.is_ticking = false;
        let visits: Vec<_> = self.visits.here.keys().copied().collect();
        for id in visits {
            self.pass_visit(id);
        }
        let offers: Vec<_> = self.visits.offers.keys().copied().collect();
        for id in offers {
            match self.creature(id).map(Creature::position) {
                Some(at) => self.note_edge(id, at),
                None => {
                    self.visits.offers.remove(&id);
                }
            }
        }
        self.close_empty_instances();
        let (now, waits) = (self.now, self.instance_rules.waits);
        self.visits.seats.retain(|_, seat| now < seat.until);
        let longest = u64::from(waits.again_seconds.max(waits.other_copy_seconds)) * 1000;
        self.visits.past.retain(|_, past| {
            past.retain(|it| now < it.left_at + longest);
            !past.is_empty()
        });
        let visits = &self.visits;
        let goes_on = !visits.here.is_empty()
            || !visits.offers.is_empty()
            || !visits.seats.is_empty()
            || !visits.past.is_empty()
            || self.instance_count() > 0;
        if goes_on {
            self.start_visit_clock();
        }
    }

    /// A second of someone in a copy.
    fn pass_visit(&mut self, id: CreatureId) {
        let Some(visit) = self.visits.here.get(&id).copied() else {
            return;
        };
        if self.creature(id).is_none_or(|it| it.health() == 0) || !self.hunts_alone(id) {
            return;
        }
        if self.outstays(id, visit) {
            self.tell(
                id,
                MessageKind::Event,
                "You left the instance, as you do not belong to its party.",
            );
            self.leave_instance(id);
            return;
        }
        let (before, day) = (self.instance_time(id), self.server_day());
        if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
            let spent = (before.whole - before.left).saturating_add(1);
            player.count_today(SPENT, day, spent);
        }
        let after = self.instance_time(id);
        if after.left == 0 {
            self.tell(
                id,
                MessageKind::Event,
                "Your hunting time in instances is over for today.",
            );
            self.leave_instance(id);
            return;
        }
        if WARNINGS.contains(&after.left) {
            let (minutes, plural) = (after.left / 60, if after.left == 60 { "" } else { "s" });
            let text = format!("You leave the instance in {minutes} minute{plural}.");
            self.tell(id, MessageKind::Event, &text);
        }
        if after.is_worse && !before.is_worse {
            let loss = self.instance_rules.time.experience_loss;
            let text = format!(
                "Half of your hunting time in instances is over: monsters give {loss}% less \
                 experience there from now on."
            );
            self.tell(id, MessageKind::Event, &text);
            self.tell_once(GameEvent::InstanceNews { id });
        } else if after.whole != before.whole || after.left.is_multiple_of(60) {
            self.tell_once(GameEvent::InstanceNews { id });
        }
    }

    /// Whether someone was for too long in a copy it does not belong to.
    fn outstays(&mut self, id: CreatureId, visit: Visit) -> bool {
        self.renew_owner(visit.instance);
        let (party, character) = (self.party_of(id), self.character_of(id));
        let belongs = self
            .owner_of(visit.instance)
            .is_none_or(|owner| match owner.party {
                Some(own) => party == Some(own),
                None => party.is_none() && Some(owner.founder) == character,
            });
        let now = self.now;
        let seconds = u64::from(self.instance_rules.waits.stranger_seconds);
        let since = visit.stranger_since.unwrap_or(now);
        if let Some(visit) = self.visits.here.get_mut(&id) {
            visit.stranger_since = (!belongs).then_some(since);
        }
        if !belongs && visit.stranger_since.is_none() && seconds > 0 {
            let text = format!(
                "You do not belong to the party of this instance and leave it in {seconds} seconds."
            );
            self.tell(id, MessageKind::Event, &text);
        }
        !belongs && now >= since + seconds * 1000
    }

    /// A copy follows who made it alone into a party, and goes to the first one
    /// in it when its party ends.
    fn renew_owner(&mut self, instance: InstanceId) {
        let Some(owner) = self.owner_of(instance) else {
            return;
        };
        let mut inside = self
            .visits
            .here
            .iter()
            .filter(|it| it.1.instance == instance);
        let party = match owner.party {
            Some(party) if self.party(party).is_some() => return,
            Some(_) => {
                let ids = inside.map(|(&id, _)| id);
                let first = ids.min_by_key(|&id| {
                    let is_founder = self.character_of(id) == Some(owner.founder);
                    (
                        !is_founder,
                        self.party_of(id).is_some(),
                        self.creature(id).map(Creature::number),
                    )
                });
                let Some(first) = first else {
                    return;
                };
                let founder = self.character_of(first).unwrap_or(owner.founder);
                let owner = Owner {
                    founder,
                    party: self.party_of(first),
                };
                return self.set_owner(instance, owner);
            }
            None => {
                let founder = inside.find(|it| self.character_of(*it.0) == Some(owner.founder));
                founder.and_then(|(&id, _)| self.party_of(id))
            }
        };
        let Some(party) = party else {
            return;
        };
        // Unless the party has one of its own already.
        let ground = self.ground_of_copy(instance).unwrap_or(usize::MAX);
        if self
            .open_copies(ground)
            .all(|(_, it)| it.party != Some(party))
        {
            let owner = Owner {
                party: Some(party),
                ..owner
            };
            self.set_owner(instance, owner);
        }
    }

    fn close_empty_instances(&mut self) {
        let kept = u64::from(self.instance_rules.waits.kept_minutes) * 60_000;
        let now = self.now;
        for id in self.empty_instances(|since| now >= since + kept) {
            self.close_instance(id);
        }
    }
}

/// Whose copy it is.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) struct Owner {
    /// The character that made it.
    pub founder: u32,
    /// Everyone in it may go in.
    pub party: Option<PartyId>,
}
