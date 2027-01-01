// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Parts of the map that scripts replace, as when a flood comes.

use kinetix_core::Position;
use kinetix_data::{items::Role, map::BaseMap};

use crate::{
    GameEvent, World,
    item::{Entry, Item, Pile, Place},
};

impl World {
    /// Puts every tile of a small map in the place of what is there now.
    /// Creatures stay where they are; the zones and houses of the map do too.
    /// So does what someone left there and could take again, and what died.
    /// Returns how many tiles changed.
    pub fn lay_map(&mut self, patch: &BaseMap) -> usize {
        self.lay_part_of_map(patch, Some)
    }

    /// The same with only some of its tiles, each at the place that `placed`
    /// gives for the one it has in the file.
    pub fn lay_part_of_map(
        &mut self,
        patch: &BaseMap,
        placed: impl Fn(Position) -> Option<Position>,
    ) -> usize {
        let mut count = 0;
        for (position, tile) in patch.tiles() {
            let Some(position) = placed(position) else {
                continue;
            };
            if self
                .map
                .tile(position)
                .is_some_and(|it| it.house_id().is_some())
            {
                continue;
            }
            let left_there = self.clear_ground(position);
            // What the map already has costs nothing.
            let is_original = self.map.tile(position).is_some_and(|original| {
                let plain = |it: kinetix_data::map::Item<'_>| (it.type_id, it.details.is_some());
                let is_plain = tile.items().all(|it| it.details.is_none());
                is_plain && original.items().map(plain).eq(tile.items().map(plain))
            });
            if is_original {
                self.piles.remove(&position);
            } else {
                let place = Place::Ground(position);
                let mut entries = Vec::new();
                for item in tile.items() {
                    let item = self.items.adopt(item, &self.types, place);
                    if self.is_loose(item.type_id) {
                        self.laid.insert(item.id);
                    }
                    entries.push(Entry::Own(item));
                }
                let traits = tile.traits();
                self.piles.insert(position, Pile { entries, traits });
            }
            for item in left_there {
                self.put_on_ground(position, item);
            }
            self.emit(GameEvent::GroundReplaced { position });
            count += 1;
        }
        count
    }

    /// Whether it may be something that players own: it can be taken, or holds
    /// what a creature left.
    fn is_loose(&self, type_id: u16) -> bool {
        self.types
            .get(type_id)
            .is_some_and(|it| it.takeable || it.role == Role::Corpse)
    }

    /// Everything that was put or changed on a tile is gone, but for what
    /// belongs to players, which is given back.
    pub(crate) fn clear_ground(&mut self, position: Position) -> Vec<Item> {
        let own: Vec<_> = self
            .piles
            .get(&position)
            .into_iter()
            .flat_map(|pile| &pile.entries)
            .filter_map(|entry| match entry {
                Entry::Own(item) => Some(item.id),
                Entry::Map(_) => None,
            })
            .collect();
        let mut left_there = Vec::new();
        for id in own {
            // What came with another small map leaves with it.
            let came_with_map = self.laid.remove(&id);
            if let Some(item) = self.take_from_ground(position, id) {
                if came_with_map || !self.is_loose(item.type_id) {
                    self.destroy(item);
                } else {
                    left_there.push(item);
                }
            }
        }
        left_there
    }
}
