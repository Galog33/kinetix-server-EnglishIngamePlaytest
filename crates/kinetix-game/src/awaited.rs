// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Where scripts wait for whoever steps in. A teleport, a hole or stairs take
//! people away by themselves, so who walks onto one that a script waits on
//! stands there first: the script may turn it back or send it elsewhere. Who
//! is still there afterwards is taken where the map leads.

use kinetix_core::Position;
use rustc_hash::FxHashSet;

use crate::{CreatureId, World};

/// What scripts wait for steps on.
#[derive(Clone, Debug, Default)]
pub struct Awaited {
    pub places: FxHashSet<Position>,
    pub action_ids: FxHashSet<u16>,
    pub unique_ids: FxHashSet<u16>,
    pub types: FxHashSet<u16>,
}

impl World {
    fn is_awaited(&self, position: Position) -> bool {
        self.awaited.places.contains(&self.true_place(position))
            || self.marks_at(position).any(|marks| {
                self.awaited.action_ids.contains(&marks.action_id)
                    || self.awaited.unique_ids.contains(&marks.unique_id)
                    || self.awaited.types.contains(&marks.type_id)
            })
    }

    /// The first tile on the way from `start` where a script comes before the
    /// map, if any.
    pub(crate) fn halt_on_the_way(&self, start: Position) -> Option<Position> {
        self.way_from(start)
            .find(|&(_, here)| self.leads_away(here) && self.is_awaited(here))
            .map(|(_, here)| here)
    }

    /// Keeps who walked onto a tile that leads away from being taken on.
    pub fn hold_back(&mut self, id: CreatureId) {
        if let Some(creature) = self.creature_mut(id) {
            creature.walk.halted = None;
        }
    }

    /// Takes on who walked onto a tile that leads away, once the scripts that
    /// wait there were heard.
    pub fn carry_on(&mut self, id: CreatureId) {
        let Some(creature) = self.creature_mut(id) else {
            return;
        };
        let here = creature.position;
        if creature.walk.halted.take() == Some(here) {
            let (before, to) = self.carried_from(here);
            self.set_down(id, before, to);
        }
    }
}
