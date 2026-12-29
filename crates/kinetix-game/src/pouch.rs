// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The pouch the store sells. It holds coins, as in the official game, or, if
//! the owner of the server wants it, whatever is looted: a loot pouch. It is
//! the same item either way, and stays in the store inbox of who bought it.

use std::{collections::HashMap, sync::Arc};

use rustc_hash::FxHashMap;

use crate::{
    Creature, CreatureId, GameEvent, Refusal, Trigger, World,
    depot::Hold,
    gathering::{self, Purpose},
    item::{ContainerId, FULL_STACK, Item, Place},
    money::worth,
    moving::{Destination, MOST_ITEMS},
    shop::Deal,
    slot,
};

pub(crate) const POUCH: u16 = 23721;
/// Places of the store inbox left for everything else it keeps.
const SPARE: usize = 500;
/// Most things a loot pouch may be told to hold.
pub const MOST_IN_POUCH: usize = MOST_ITEMS - SPARE;

/// What the pouch takes.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum PouchMode {
    /// Coins only.
    #[default]
    Gold,
    /// Also what is looted, up to so many things.
    Loot { most: usize },
}

/// Something in a pouch, to be sold or paid with.
type Piece = (Place, u64, u16);

impl World {
    #[must_use]
    pub fn pouch_mode(&self) -> PouchMode {
        self.pouch_mode
    }

    /// Chooses what the pouches of this world take. What is already in one
    /// stays there, and can always be taken out.
    pub fn set_pouch_mode(&mut self, mode: PouchMode) {
        let takes_loot = |mode| matches!(mode, PouchMode::Loot { .. });
        let mode = match mode {
            PouchMode::Loot { most } => PouchMode::Loot {
                most: most.clamp(1, MOST_IN_POUCH),
            },
            gold @ PouchMode::Gold => gold,
        };
        let before = std::mem::replace(&mut self.pouch_mode, mode);
        if takes_loot(before) == takes_loot(mode) {
            return;
        }
        let (name, description) = if takes_loot(mode) {
            ("loot pouch", "It holds coins and what you loot.")
        } else {
            ("gold pouch", "It holds gold, platinum and crystal coins.")
        };
        self.types.rename(POUCH, name, description);
        Arc::make_mut(&mut self.catalog).swap_pouch_names();
    }

    /// The inside of the pouch of a player.
    pub(crate) fn own_pouch(&self, id: CreatureId) -> Option<ContainerId> {
        let inbox = self.body(id)?.get(usize::from(slot::STORE_INBOX))?;
        let inbox = self.container(inbox.as_ref()?.contents?)?;
        let pouch = inbox.items.iter().find(|item| item.type_id == POUCH)?;
        pouch.contents
    }

    fn is_pouch(&self, container: ContainerId) -> bool {
        let container = self.container(container);
        container.is_some_and(|it| it.hold == Hold::Pouch)
    }

    /// Most things a pouch holds.
    pub(crate) fn most_in_pouch(&self) -> usize {
        match self.pouch_mode {
            PouchMode::Gold => MOST_ITEMS,
            PouchMode::Loot { most } => most,
        }
    }

    /// Whether a pouch can be chosen for a kind of loot.
    pub(crate) fn may_gather_in_pouch(
        &self,
        (place, number): (Place, u64),
        category: u8,
        purpose: Purpose,
    ) -> bool {
        let is_pouch = |item: &Item| item.contents.is_some_and(|inside| self.is_pouch(inside));
        let takes_it = match self.pouch_mode {
            PouchMode::Gold => category == gathering::GOLD,
            PouchMode::Loot { .. } => true,
        };
        purpose == Purpose::Loot && takes_it && self.item(place, number).is_some_and(is_pouch)
    }

    /// Whether something may be put in a pouch: by hand, only coins.
    pub(crate) fn check_pouch(
        &self,
        id: CreatureId,
        (place, item, count): (Place, &Item, u16),
        target: ContainerId,
        is_loot: bool,
    ) -> Result<(), Refusal> {
        let takes_loot = is_loot && matches!(self.pouch_mode, PouchMode::Loot { .. });
        let is_own = self.owner(Place::Inside(target)) == Some(id);
        let is_taken = worth(item.type_id) > 0 || takes_loot && !self.is_bound(item);
        if !is_own || !is_taken {
            return Err(Refusal::NotPossible);
        }
        self.check_weight(id, place, item, count)
    }

    /// Where something looted goes in a container, which may be the pouch.
    pub(crate) fn loot_destination(
        &self,
        id: CreatureId,
        place: Place,
        number: u64,
        count: u16,
        target: ContainerId,
    ) -> Result<Option<Destination>, Refusal> {
        if !self.is_pouch(target) || place == Place::Inside(target) {
            return self.container_destination(id, place, number, count, target);
        }
        let item = self.item(place, number).ok_or(Refusal::NotPossible)?;
        let container = self.container(target).ok_or(Refusal::NotPossible)?;
        let is_open = |pile: &&Item| pile.count < FULL_STACK && pile.merges_with(item, &self.types);
        let pile = container.items.iter().find(is_open).map(|pile| pile.id);
        self.check_inside(item, target, pile.is_none())?;
        self.check_pouch(id, (place, item, count), target, true)?;
        Ok(Some(match pile {
            Some(pile) => Destination::Merge(Place::Inside(target), pile),
            None => Destination::Front(target),
        }))
    }

    /// What a player has in its pouch and could be sold.
    pub(crate) fn pouch_items(&self, id: CreatureId) -> impl Iterator<Item = (Place, &Item)> + '_ {
        let pouch = self.own_pouch(id);
        let inside = pouch.and_then(|pouch| Some((Place::Inside(pouch), self.container(pouch)?)));
        let inside = inside.into_iter();
        inside.flat_map(|(place, it)| it.items.iter().map(move |item| (place, item)))
    }

    /// The things of a type a player has in its pouch.
    pub(crate) fn in_pouch(&self, id: CreatureId, type_id: u16) -> impl Iterator<Item = Piece> {
        let items = self.pouch_items(id);
        let items = items.filter(move |(_, item)| item.type_id == type_id);
        items.map(|(place, item)| (place, item.id, self.units_of(item)))
    }

    /// Takes coins out of the pouch, as many as there are up to `units`.
    pub(crate) fn take_from_pouch(&mut self, id: CreatureId, coin: u16, units: u32) -> u32 {
        let piles: Vec<_> = self.in_pouch(id, coin).collect();
        let mut left = units;
        for (place, number, there) in piles {
            let taken = u16::try_from(left).unwrap_or(u16::MAX).min(there);
            if taken == 0 {
                break;
            }
            if let Some(coins) = self.take(place, number, taken) {
                self.destroy(coins);
                left -= u32::from(taken);
            }
        }
        if left < units {
            self.note_change(Some(id));
        }
        units - left
    }

    /// Whether an NPC may buy it: nothing improved, and nothing of the store.
    pub(crate) fn is_common(&self, item: &Item) -> bool {
        let improved = item.attributes().is_some_and(|own| own.is_improved());
        let holds = item.contents.and_then(|inside| self.container(inside));
        !improved && !self.is_bound(item) && holds.is_none_or(|inside| inside.items.is_empty())
    }

    /// What the NPC of the open shop pays for each type, in any of its lists.
    fn paid_for(&self, id: CreatureId) -> FxHashMap<u16, u32> {
        let mut paid = HashMap::default();
        let Some(shop) = self.shop_of(id) else {
            return paid;
        };
        let keeper = self.creature(shop.npc).and_then(Creature::npc);
        let others = keeper.into_iter().flat_map(|npc| npc.kind.goods.iter());
        for good in shop.goods.iter().chain(others) {
            if good.offer > 0 && good.type_id != POUCH && self.may_trade(id, good) {
                paid.entry(good.type_id).or_insert(good.offer);
            }
        }
        paid
    }

    /// Whether the NPC of the open shop would buy something of the pouch.
    pub(crate) fn has_pouch_to_sell(&self, id: CreatureId) -> bool {
        if self.pouch_items(id).next().is_none() {
            return false;
        }
        let paid = self.paid_for(id);
        self.pouch_items(id)
            .any(|(_, item)| paid.contains_key(&item.type_id) && self.is_common(item))
    }

    /// Sells everything in the pouch that the NPC of the open shop buys. The
    /// pouch is gone through only once, whatever it holds.
    pub(crate) fn sell_pouch(
        &mut self,
        id: CreatureId,
        (npc, currency): (CreatureId, u16),
        deal: Deal,
    ) -> Result<(), Refusal> {
        let pouch = self.own_pouch(id).ok_or(Refusal::NothingToSell)?;
        let paid = self.paid_for(id);
        let price = |item: &Item| {
            let price = paid.get(&item.type_id).filter(|_| self.is_common(item))?;
            Some(u64::from(*price) * u64::from(self.units_of(item)))
        };
        let (mut total, mut units) = (0_u64, 0_u32);
        let mut sold = rustc_hash::FxHashSet::default();
        for (_, item) in self.pouch_items(id) {
            if let Some(price) = price(item) {
                total = total.saturating_add(price);
                units = units.saturating_add(self.units_of(item).into());
                sold.insert(item.id);
            }
        }
        if sold.is_empty() {
            return Err(Refusal::NothingToSell);
        }
        for item in self.pull(pouch, |item| sold.contains(&item.id)) {
            self.destroy(item);
        }
        self.traders.insert(id);
        self.pay_seller(id, currency, total);
        self.tell_load_changed(id);
        self.triggers.push_back(Trigger::Sold {
            id,
            npc,
            deal,
            count: units,
            price: total,
        });
        Ok(())
    }

    /// Takes many things out of a container at once and shows it again to
    /// whoever looks into it.
    fn pull(&mut self, container: ContainerId, which: impl Fn(&Item) -> bool) -> Vec<Item> {
        let Some(found) = self.items.containers.get_mut(container) else {
            return Vec::new();
        };
        let items = std::mem::take(&mut found.items);
        let (pulled, kept) = items.into_iter().partition(which);
        found.items = kept;
        self.show_again(container);
        pulled
    }

    /// Shows the whole of a container again to whoever looks into it.
    pub(crate) fn show_again(&mut self, container: ContainerId) {
        let viewers = self.container(container).map(|it| it.viewers.clone());
        for viewer in viewers.unwrap_or_default() {
            if let Some(window) = self.window_showing(viewer, container) {
                self.emit(GameEvent::WindowShown { id: viewer, window });
            }
        }
    }

    /// Whether a death puts what is in the pouch at risk.
    // ASSUMED(15.40): the coins of a gold pouch are kept, as all of the store
    // inbox is. That of a loot pouch falls by a rule of this project.
    pub(crate) fn risks_pouch(&self, id: CreatureId) -> bool {
        matches!(self.pouch_mode, PouchMode::Loot { .. }) && self.pouch_items(id).next().is_some()
    }

    /// Leaves in a corpse everything that is in the pouch. The corpse shows
    /// it in pages, and nobody can add to it.
    pub(crate) fn spill_pouch(&mut self, id: CreatureId, corpse: ContainerId) {
        let Some(pouch) = self.own_pouch(id) else {
            return;
        };
        let spilled = self.pull(pouch, |_| true);
        let place = Place::Inside(corpse);
        let mut moved = Vec::with_capacity(spilled.len());
        for item in &spilled {
            moved.push((item.id, item.type_id));
            if let Some(inside) = item
                .contents
                .and_then(|it| self.items.containers.get_mut(it))
            {
                inside.place = place;
            }
        }
        if let Some(corpse) = self.items.containers.get_mut(corpse) {
            corpse.hold = Hold::Inbox;
            corpse.items.extend(spilled);
        }
        for (number, type_id) in moved {
            self.moved.insert(number, place);
            self.begin_fading(place, number, type_id);
        }
        self.traders.insert(id);
    }
}
