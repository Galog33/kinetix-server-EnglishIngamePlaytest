// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the client shows over a container: whether a corpse has something for
//! who sees it, and which kinds of loot go to a container of its own.

use crate::{
    CreatureId, World,
    event::Change,
    gathering::Purpose,
    item::{ContainerId, Item, ItemRef, Place},
};

/// The kinds are told one bit each, by their numbers.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Highlights {
    /// Kinds of loot that go to it.
    pub gathers: u32,
    /// Kinds that go to it from anywhere else.
    pub obtains: u32,
    pub has_loot: bool,
}

impl World {
    /// The marks that a player sees on the item with this inside.
    #[must_use]
    pub fn marks_seen(&self, viewer: CreatureId, inside: ContainerId) -> Highlights {
        let mut marks = Highlights::default();
        let Some(place) = self.container(inside).map(|it| it.place) else {
            return marks;
        };
        if let Place::Ground(_) = place {
            marks.has_loot = self.has_loot_for(viewer, place, inside);
            return marks;
        }
        let player = self.creature(viewer).and_then(crate::Creature::player);
        let chosen = player.map_or(&[][..], |it| &it.gathering.chosen);
        if chosen.is_empty()
            || !matches!(self.items.root(place), Place::Body(id, _) if id == viewer)
        {
            return marks;
        }
        let Some(number) = self.item_around(inside).map(|item| item.id) else {
            return marks;
        };
        for &(category, purpose, _) in chosen.iter().filter(|it| it.2 == number) {
            let bit = 1u32.checked_shl(category.into()).unwrap_or(0);
            match purpose {
                Purpose::Loot => marks.gathers |= bit,
                Purpose::Obtain => marks.obtains |= bit,
            }
        }
        marks
    }

    /// The official client says that dead creatures that contain loot are
    /// highlighted, so it lasts for as long as something is left.
    ///
    /// ASSUMED(15.40): only for who may take it.
    fn has_loot_for(&self, viewer: CreatureId, place: Place, corpse: ContainerId) -> bool {
        let number = self.item_around(corpse).map(|item| item.id);
        let inside = number.and_then(|number| self.lootable(viewer, place, number));
        let inside = inside.and_then(|inside| self.container(inside));
        inside.is_some_and(|inside| !inside.items.is_empty())
    }

    /// The item that has this inside.
    fn item_around(&self, inside: ContainerId) -> Option<&Item> {
        let is_it = |item: &&Item| item.contents == Some(inside);
        match self.container(inside)?.place {
            Place::Ground(position) => self
                .stack(position)?
                .filter_map(|item| match item {
                    ItemRef::Own(item) => Some(item),
                    ItemRef::Map(_) => None,
                })
                .find(is_it),
            Place::Body(id, slot) => self.worn_item(id, slot, None).filter(is_it),
            Place::Inside(outer) => self.container(outer)?.items.iter().find(is_it),
            Place::Locker(_) | Place::Nowhere => None,
        }
    }

    /// Shows a container again, as its marks may be others.
    pub(crate) fn mark_again(&mut self, inside: ContainerId) {
        let place = self.container(inside).map(|it| it.place);
        let number = self.item_around(inside).map(|item| item.id);
        if let (Some(place), Some(number)) = (place, number) {
            self.tell_item_changed(place, number);
        }
    }

    /// Shows a corpse again when it got its first thing or lost the last one.
    pub(crate) fn mark_corpse(&mut self, changed: ContainerId, change: Change) {
        let left = self.container(changed).map_or(0, |it| it.items.len());
        let matters = match change {
            Change::Added(..) => left == 1,
            Change::Changed(..) => false,
            Change::Removed(_) => left == 0,
        };
        if !matters {
            return;
        }
        let place = Place::Inside(changed);
        let corpse = match self.corpse_around(place) {
            Some(corpse) => Some(corpse).filter(|&corpse| corpse == changed),
            // What is taken from the corpse of a boss leaves the reward chest.
            None => self
                .owner(place)
                .and_then(|id| self.body_showing(id, changed)),
        };
        if let Some(corpse) = corpse {
            self.mark_again(corpse);
        }
    }

    /// Whoever could not open a corpse now can.
    pub(crate) fn show_unclaimed(&mut self, place: Place, number: u64) {
        let inside = self.item(place, number).and_then(|item| item.contents);
        let has_any = |inside| {
            self.container(inside)
                .is_some_and(|it| !it.items.is_empty())
        };
        if inside.is_some_and(has_any) {
            self.tell_item_changed(place, number);
        }
    }
}
