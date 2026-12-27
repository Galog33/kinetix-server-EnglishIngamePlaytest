// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How a lured monster walks back to where it was born.
//!
//! A path only looks ahead as far as the screen, and home may be much farther.
//! So a monster remembers some of the tiles it came through and goes from one
//! to the next, cutting loops short.

use kinetix_core::Position;

use crate::{
    Creature, CreatureId, World,
    path::{Reach, distance},
    think::STROLL,
};

/// Tiles between two places remembered on the way.
const PACE: u16 = 6;
/// Most places remembered: some 400 tiles from home.
const MOST_MARKS: usize = 64;
/// Beats without a step before it gives up walking.
const MOST_STUCK: u8 = 10;

/// What a monster knows of its way home.
#[derive(Debug, Default)]
pub(crate) struct Homing {
    /// Places it came through, from the closest to home on.
    marks: Vec<Position>,
    /// Where it was on its last beat.
    last: Option<Position>,
    /// Beats in the same place.
    stuck: u8,
    /// Whether no player sees it.
    pub alone: bool,
}

impl World {
    /// Remembers where a monster goes, once a beat.
    pub(crate) fn mark_way(&mut self, id: CreatureId, alone: bool) {
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        let (here, chases) = (creature.position, creature.following.is_some());
        let Some(monster) = creature.monster_mut() else {
            return;
        };
        let home = monster.home;
        if monster.spawn.is_none() {
            return;
        }
        let homing = &mut monster.mind.get_or_insert_default().homing;
        homing.alone = alone;
        let last = homing.last.replace(here);
        homing.stuck = match last {
            Some(last) if last == here => homing.stuck.saturating_add(1),
            _ => 0,
        };
        if here == home {
            homing.marks.clear();
        } else if chases
            && let Some(last) = last
            && homing.marks.len() < MOST_MARKS
        {
            let mark = homing.marks.last().copied().unwrap_or(home);
            // The place before this one is never too far from the last mark.
            if distance(here, mark) > PACE && last != mark {
                homing.marks.push(last);
            }
        }
    }

    /// Whether a monster that nobody sees is still on its way home.
    pub(crate) fn is_homing(&self, id: CreatureId) -> bool {
        self.creature(id)
            .and_then(Creature::monster)
            .filter(|monster| monster.spawn.is_some())
            .and_then(|monster| Some((monster.home, monster.mind.as_ref()?)))
            .is_some_and(|(home, mind)| {
                mind.homing.stuck < MOST_STUCK
                    && self.creature(id).is_some_and(|it| it.position != home)
            })
    }

    /// Whether a monster with nobody to chase goes home instead of strolling.
    pub(crate) fn heads_home(&self, id: CreatureId) -> bool {
        let Some(creature) = self.creature(id) else {
            return false;
        };
        let Some(monster) = creature.monster().filter(|it| it.spawn.is_some()) else {
            return false;
        };
        let (here, home) = (creature.position, monster.home);
        let alone = monster.mind.as_ref().is_some_and(|it| it.homing.alone);
        here != home && (alone || here.z != home.z || distance(here, home) > STROLL)
    }

    /// Goes on towards home, by the oldest place on the way that it can reach.
    pub(crate) fn walk_home(&mut self, id: CreatureId, from: Position, now: u64) {
        let Some(creature) = self.creature(id).filter(|it| it.walk.is_over()) else {
            return;
        };
        let Some(monster) = creature.monster() else {
            return;
        };
        // Someone may have taken its place meanwhile.
        let reach = if self.is_resting_place(monster.home) {
            Reach::EXACT
        } else {
            Reach::BESIDE
        };
        if let Some(path) = self.find_path(id, from, monster.home, reach) {
            return self.follow_path(id, path, now);
        }
        let marks = monster.mind.iter().flat_map(|it| &it.homing.marks);
        let next = marks.enumerate().find_map(|(index, &mark)| {
            let path = self.find_path(id, from, mark, Reach::BESIDE)?;
            (!path.is_empty()).then_some((index, path))
        });
        if let Some((index, path)) = next {
            if let Some(mind) = self.mind(id) {
                mind.homing.marks.truncate(index + 1);
            }
            self.follow_path(id, path, now);
        }
    }

    /// Takes a monster home at once: it found no way, and nobody sees it.
    pub(crate) fn go_home(&mut self, id: CreatureId) {
        let Some(creature) = self.creature(id) else {
            return;
        };
        let Some(monster) = creature.monster() else {
            return;
        };
        let home = monster.home;
        if creature.position != home
            && monster.spawn.is_some()
            && self.is_resting_place(home)
            && !self.is_watched(home)
        {
            self.abandon_walk(id);
            self.relocate(id, home);
        }
    }
}
