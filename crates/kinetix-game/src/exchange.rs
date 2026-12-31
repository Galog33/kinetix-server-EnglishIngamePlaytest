// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Items that turn into others in the hands of a player, such as a present
//! that is opened: what is paid and what is given are one step.

use kinetix_data::items::Extra;

use crate::{CreatureId, ItemHandle, Place, Refusal, World, item::FULL_STACK};

/// Where what is given goes when it is not to the hands of the player.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Overflow {
    /// What it has no room or strength for falls at its feet.
    Feet,
    /// What it has no room or strength for goes to its inbox of the store,
    /// which takes everything.
    StoreInbox,
    /// All of it goes to its inbox of the store, as if bought there: nobody
    /// else can have it.
    Bound,
}

/// Most items one exchange gives. Scripts are wrong above that.
const MOST_GIVEN: u32 = 2_000;

impl World {
    /// Takes items, wherever they are, and items of some types that the player
    /// carries; then gives others. Nothing changes if any of it is not there,
    /// and what is given always arrives somewhere: in its hands if this
    /// returns true.
    ///
    /// # Errors
    /// Tells what cannot be paid or given.
    pub fn exchange(
        &mut self,
        id: CreatureId,
        items: &[(ItemHandle, u16)],
        carried: &[(u16, u32)],
        gifts: &[(u16, u32)],
        overflow: Overflow,
    ) -> Result<bool, Refusal> {
        let here = self.creature(id).ok_or(Refusal::NotPossible)?.position;
        for (index, &(item, units)) in items.iter().enumerate() {
            let found = self.item_of(item).ok_or(Refusal::NotPossible)?;
            let stacks = self
                .types
                .get(found.type_id)
                .is_some_and(|it| it.stackable());
            let has = if stacks { found.count } else { 1 };
            let is_twice = items
                .iter()
                .take(index)
                .any(|(it, _)| it.number == item.number);
            // What is inside would be lost.
            let holds = found.contents.and_then(|inside| self.container(inside));
            let is_full = holds.is_some_and(|inside| !inside.items.is_empty());
            if units == 0 || units > has || is_twice || is_full {
                return Err(Refusal::NotPossible);
            }
        }
        for &(type_id, count) in carried {
            // One of `items` would be counted here too.
            let named = items.iter().filter_map(|(item, _)| self.item_of(*item));
            let is_twice = named.into_iter().any(|item| item.type_id == type_id)
                || carried.iter().filter(|it| it.0 == type_id).count() > 1;
            if count == 0 || is_twice || self.count_carried(id, type_id, None) < count {
                return Err(Refusal::NotPossible);
            }
        }
        let mut given = 0u32;
        for &(type_id, count) in gifts {
            let kind = self.types.get(type_id).ok_or(Refusal::NotPossible)?;
            given = given.saturating_add(count);
            if !kind.takeable || count == 0 || given > MOST_GIVEN {
                return Err(Refusal::NotPossible);
            }
        }
        if overflow == Overflow::Bound && !self.has_room_for_bound(id, gifts) {
            return Err(Refusal::NoRoom);
        }
        for &(item, units) in items {
            self.remove_item(item, Some(units))?;
        }
        for &(type_id, count) in carried {
            self.take_carried(id, type_id, count, None)?;
        }
        if overflow == Overflow::Bound {
            for &(type_id, count) in gifts {
                self.give_bound(id, type_id, count);
            }
            return Ok(false);
        }
        let mut all_fit = true;
        for &(type_id, count) in gifts {
            if self.give(id, type_id, count).is_err() {
                all_fit = false;
                self.give_elsewhere(id, here, (type_id, count), overflow);
            }
        }
        Ok(all_fit)
    }

    /// Piles in the store inbox that more bound units of a type can join.
    fn bound_piles(&self, id: CreatureId, type_id: u16) -> Vec<(Place, u64, u16)> {
        let stacks = self.types.get(type_id).is_some_and(|it| it.stackable());
        let Some(place) = self.store_inbox(id).filter(|_| stacks) else {
            return Vec::new();
        };
        let kept = self.kept_by_store(id).filter(|item| {
            item.type_id == type_id && item.count < FULL_STACK && self.is_bound(item)
        });
        kept.map(|item| (place, item.id, FULL_STACK - item.count))
            .collect()
    }

    fn has_room_for_bound(&self, id: CreatureId, gifts: &[(u16, u32)]) -> bool {
        let Some(Place::Inside(inbox)) = self.store_inbox(id) else {
            return false;
        };
        let needed = gifts.iter().map(|&(type_id, count)| {
            if self.types.get(type_id).is_some_and(|it| it.stackable()) {
                let piles = self.bound_piles(id, type_id).into_iter();
                let room: u32 = piles.map(|(_, _, room)| u32::from(room)).sum();
                count.saturating_sub(room).div_ceil(FULL_STACK.into())
            } else {
                count
            }
        });
        let needed = usize::try_from(needed.sum::<u32>()).unwrap_or(usize::MAX);
        self.container(inbox).is_some_and(|inbox| {
            needed <= usize::from(inbox.capacity).saturating_sub(inbox.items.len())
        })
    }

    fn give_bound(&mut self, id: CreatureId, type_id: u16, count: u32) {
        let mut left = count;
        for (place, number, room) in self.bound_piles(id, type_id) {
            let units = u16::try_from(left).unwrap_or(u16::MAX).min(room);
            if units > 0 {
                self.recount(place, number, |count| count + units);
                left -= u32::from(units);
            }
        }
        let stacks = self.types.get(type_id).is_some_and(|it| it.stackable());
        let most = if stacks { FULL_STACK } else { 1 };
        while left > 0 {
            let units = u16::try_from(left).unwrap_or(most).min(most);
            let given = self.put_bound(id, type_id, units);
            debug_assert!(given, "the room was checked");
            left -= u32::from(units);
        }
        self.note_change(Some(id));
    }

    fn give_elsewhere(
        &mut self,
        id: CreatureId,
        here: kinetix_core::Position,
        (type_id, count): (u16, u32),
        overflow: Overflow,
    ) {
        let stacks = self
            .types
            .get(type_id)
            .is_some_and(|it| it.extra == Extra::Count);
        let inbox = match (overflow, self.store_inbox(id)) {
            (Overflow::StoreInbox, Some(Place::Inside(inbox))) => Some(inbox),
            _ => None,
        };
        let mut left = count;
        while left > 0 {
            let units = if stacks {
                u16::try_from(left).unwrap_or(FULL_STACK).min(FULL_STACK)
            } else {
                self.types.charges(type_id).max(1)
            };
            left -= if stacks { u32::from(units) } else { 1 };
            let Some(item) = self.create_item(type_id, units) else {
                return;
            };
            let kept = inbox.is_some_and(|inbox| self.put_inside(inbox, item).is_ok());
            if !kept {
                let laid = self.lay_down(here, item);
                debug_assert_eq!(laid, Ok(()), "someone stands there");
            }
        }
    }
}
