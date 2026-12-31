// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the client shows over a container: whether a corpse has something for
//! who sees it, and which kinds of loot go to a container of its own.

use crate::{
    CreatureId, World,
    event::{Change, GameEvent},
    gathering::Purpose,
    item::{ContainerId, Item, ItemRef, Place},
    slot,
};

/// The kinds are told one bit each, by their numbers.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Highlights {
    /// Kinds of loot that go to it.
    pub gathers: u32,
    /// Kinds that go to it from anywhere else.
    pub obtains: u32,
    pub has_loot: bool,
    /// Ammunition that can be shot from it, for a quiver in use.
    pub ammunition: Option<u32>,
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
        if self.quiver_of(viewer) == Some(inside) {
            marks.ammunition = Some(self.shots_in(viewer, inside));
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

    /// How many shots of all kinds a player has the level for.
    ///
    /// ASSUMED(15.40): the client only writes the number. Canary counts the same,
    /// whatever the weapon in the other hand shoots.
    fn shots_in(&self, id: CreatureId, quiver: ContainerId) -> u32 {
        let items = self.container(quiver).map_or(&[][..], |it| &it.items);
        let shots = items.iter().filter(|item| self.can_spend(id, item.type_id));
        shots.map(|item| u32::from(item.count)).sum()
    }

    /// Shows the quiver in use again, as the number on it may be another.
    pub(crate) fn mark_quiver(&mut self, id: CreatureId) {
        if self
            .worn_item(id, slot::RIGHT_HAND, None)
            .is_some_and(|item| self.types.get(item.type_id).is_some_and(|kind| kind.quiver))
        {
            let slot = slot::RIGHT_HAND;
            self.tell_once(GameEvent::WornChanged { id, slot });
        }
    }

    /// The same, when what changed is inside it.
    pub(crate) fn mark_quiver_around(&mut self, changed: ContainerId) {
        let owner = match self.container(changed).map(|it| it.place) {
            Some(Place::Body(id, slot::RIGHT_HAND)) => id,
            _ => return,
        };
        self.mark_quiver(owner);
    }

    /// Shows again the corpses still kept for any of these, as others may take
    /// from them now, or no longer.
    pub(crate) fn show_claimed_by(&mut self, people: &[CreatureId]) {
        let players = people.iter().filter_map(|&id| self.creature(id)?.player());
        let characters: Vec<_> = players.map(|player| player.character).collect();
        let kept = self
            .claims
            .iter()
            .filter(|(_, claim)| claim.until > self.now && characters.contains(&claim.character));
        let mut kept: Vec<_> = kept.map(|(&number, claim)| (claim.place, number)).collect();
        kept.sort_unstable_by_key(|&(_, number)| number);
        for (place, number) in kept {
            self.show_unclaimed(place, number);
        }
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

    /// Shows a corpse again when who may take from it changed.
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
