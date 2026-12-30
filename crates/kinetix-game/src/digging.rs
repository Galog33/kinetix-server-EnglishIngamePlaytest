// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Climbing and pulling others up with a rope, and digging with a shovel.
//! Scripts say which tool it is, once no quest wanted something of it.

use kinetix_core::Position;
use kinetix_data::{
    digging::{Find, Found, Goal, Pile, Sand},
    items::Layer,
};

use crate::{
    Creature, CreatureId, GameEvent, ItemHandle, ItemRef, Marks, Place, Refusal, World, item::Item,
};

const POFF: u16 = 3;
const DEEPEST: u8 = 15;

impl World {
    #[must_use]
    pub fn is_rope_spot(&self, at: Position) -> bool {
        let spots = &self.digging.rope_spots;
        at.z > 0 && self.marks_at(at).any(|it| spots.contains(&it.type_id))
    }

    /// Uses a rope on a tile. False if there is nothing to do with one there.
    pub fn use_rope(&mut self, id: CreatureId, at: Position) -> bool {
        let holes = &self.digging.holes;
        let result = if self.is_rope_spot(at) {
            self.climb_rope(id, at)
        } else if at.z < DEEPEST && self.marks_at(at).any(|it| holes.contains(&it.type_id)) {
            self.pull_up(id, at)
        } else {
            return false;
        };
        if let Err(reason) = result {
            self.refuse(id, reason);
        }
        true
    }

    /// Climbs up from a rope spot.
    ///
    /// # Errors
    /// Fails where there is none, without room above, and for who may not be
    /// there.
    pub fn climb_rope(&mut self, id: CreatureId, from: Position) -> Result<(), Refusal> {
        if !self.is_rope_spot(from) {
            return Err(Refusal::NotPossible);
        }
        let above = from.offset(0, 0, -1).ok_or(Refusal::NotPossible)?;
        let to = self.stand_beside(above).ok_or(Refusal::NoRoom)?;
        self.pass(id, to)
    }

    /// Brings up who or what is below a hole.
    fn pull_up(&mut self, id: CreatureId, hole: Position) -> Result<(), Refusal> {
        let to = self.stand_beside(hole).ok_or(Refusal::NoRoom)?;
        let below = hole.offset(0, 0, 1).ok_or(Refusal::NotPossible)?;
        if !self.may_come_in(id, below) {
            return Err(Refusal::NotInvited);
        }
        let there = self.creatures_at(below);
        if let Some(first) = there.filter(|&it| !self.hides_from(it, id)).last() {
            // Since 2010 monsters stay where they are.
            let is_player = self.creature(first).and_then(Creature::player).is_some();
            return if is_player {
                self.pass(first, to)
            } else {
                Err(Refusal::NotPossible)
            };
        }
        // What lies loose comes after the rest, the uppermost first.
        let is_loose = |marks: Marks| {
            let kind = self.types.get(marks.type_id);
            kind.is_some_and(|kind| !kind.fixed && kind.layer != Layer::Ground)
        };
        let index = self.marks_at(below).position(is_loose);
        let pointed = index.and_then(|index| self.point_at(below, index));
        let item = pointed.and_then(|pointed| self.hold(&pointed));
        let item = item.ok_or(Refusal::NotPossible)?;
        let stays = self.is_claimed(item.number)
            || self
                .item_of(item)
                .is_none_or(|it: &Item| self.is_fastened(it));
        if stays {
            return Err(Refusal::CannotMove);
        }
        self.lay_down(to, item)
    }

    /// Goes through a hole, where zones and houses let it.
    fn pass(&mut self, id: CreatureId, to: Position) -> Result<(), Refusal> {
        self.check_zone(id, to)?;
        self.teleport(id, to)
    }

    /// Uses a shovel on an item of a tile. False if it opens nothing.
    pub fn dig(&mut self, id: CreatureId, item: ItemHandle) -> bool {
        let Some(Place::Ground(at)) = self.whereabouts(item) else {
            return false;
        };
        let Some(marks) = self.item_of(item).map(|it| ItemRef::Own(it).marks()) else {
            return false;
        };
        if let Some(&pile) = self.digging.piles.get(&marks.type_id) {
            if at.z >= DEEPEST {
                return false;
            }
            self.open_pile(id, item, at, pile);
            return true;
        }
        let Some(sand) = self.digging.sands.get(&marks.type_id) else {
            return false;
        };
        let hollow = sand.hollow.filter(|it| it.action_id == marks.action_id);
        // Other marks are for scripts.
        if marks.unique_id != 0 || marks.action_id != 0 && hollow.is_none() {
            return false;
        }
        let opens = hollow.filter(|it| self.chance.percent(it.chance));
        if let Some(hollow) = opens {
            // Nothing opens into a type that does not exist.
            let _ = self.become_type(item, hollow.into, None);
        } else {
            let sand = sand.clone();
            self.search(id, at, &sand);
        }
        self.emit(GameEvent::Effect {
            position: at,
            effect: POFF,
            by: None,
            only: None,
        });
        true
    }

    /// Who digs goes down, and so does whoever stands there.
    fn open_pile(&mut self, id: CreatureId, pile: ItemHandle, at: Position, opens: Pile) {
        let mut falling = vec![id];
        falling.extend(self.creatures_at(at).filter(|&other| {
            let is_player = self.creature(other).and_then(Creature::player).is_some();
            other != id && is_player
        }));
        if self.become_type(pile, opens.into, None).is_err() {
            return;
        }
        self.count_toward(id, opens.goal);
        let Some(below) = at.offset(0, 0, 1) else {
            return;
        };
        for who in falling {
            if let Err(reason) = self.pass(who, below) {
                self.refuse(who, reason);
            }
        }
    }

    fn search(&mut self, id: CreatureId, at: Position, sand: &Sand) {
        let now = self.now;
        let rests = self.dug.get(&at).is_some_and(|&until| until > now);
        if !self.chance.percent(sand.chance) || rests {
            return;
        }
        let parts = sand.finds.iter().map(|find| find.parts);
        let all = parts.fold(0, u32::saturating_add);
        let mut left = self.chance.between(1, all);
        let find = sand.finds.iter().find(|find| {
            let is_it = left <= find.parts;
            left = left.saturating_sub(find.parts);
            is_it
        });
        let Some(Find { what, goal, .. }) = find else {
            return;
        };
        self.dug.retain(|_, until| *until > now);
        self.dug.insert(at, now + u64::from(sand.rest) * 1000);
        match what {
            Found::Item(type_id) => {
                if let Some(item) = self.create_item(*type_id, 1) {
                    // There is ground: it was just dug.
                    let _ = self.lay_down(at, item);
                }
            }
            Found::Monster(name) => {
                self.create_monster(name, at, None, true);
            }
        }
        self.count_toward(id, *goal);
    }

    fn count_toward(&mut self, id: CreatureId, goal: Goal) {
        if let Some((achievement, times)) = goal {
            self.strive(id, achievement, times.into());
        }
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use kinetix_data::{
        items::{ItemType, ItemTypes},
        map::BaseMap,
        otbm::{RawItem, RawTile},
    };

    use super::*;
    use crate::CreatureKind;

    const GRASS: u16 = 1;
    const HOLE: u16 = 2;
    const CORPSE: u16 = 3;

    #[test]
    fn a_reserved_corpse_stays_until_everyone_may_take_it() {
        let ground = ItemType {
            layer: Layer::Ground,
            ..ItemType::default()
        };
        let mut types = ItemTypes::default();
        types.insert(GRASS, ground);
        types.insert(HOLE, ground);
        types.insert(CORPSE, ItemType::default());
        let at = |x: u16, z| Position::new(100 + x, 100, z);
        let tile = |position, type_id| RawTile {
            position,
            items: vec![RawItem {
                type_id,
                details: None,
            }],
            ..RawTile::default()
        };
        let (hole, below) = (at(1, 7), at(1, 8));
        let tiles = [tile(at(0, 7), GRASS), tile(hole, HOLE), tile(below, GRASS)];
        let map = BaseMap::from_tiles(&tiles, &types).unwrap();
        let mut world = World::new(map, types);
        world.digging.holes.insert(HOLE);
        let mut who = Creature::new("Digger", at(0, 7), 100);
        who.kind = CreatureKind::Player(Box::default());
        let id = world.enter(who, [at(0, 7)]).unwrap();
        let corpse = world.create_item(CORPSE, 1).unwrap();
        world.lay_down(below, corpse).unwrap();
        world.claim(corpse, 7);

        assert_eq!(world.pull_up(id, hole), Err(Refusal::CannotMove));
        assert_eq!(world.whereabouts(corpse), Some(Place::Ground(below)));
        world.set_time(crate::decay::CLAIM_MS);
        assert_eq!(world.pull_up(id, hole), Ok(()));
        assert_eq!(world.whereabouts(corpse), Some(Place::Ground(at(0, 7))));
        // Nothing else to bring.
        assert_eq!(world.pull_up(id, hole), Err(Refusal::NotPossible));
    }
}
