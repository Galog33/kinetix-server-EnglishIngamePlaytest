// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How often the charms, the imbuements and the tiers of a player did
//! something, and how much. It is only told: nothing in the game depends on
//! it.

use kinetix_core::Element;
use kinetix_data::imbuements::Imbuement;

use crate::{Charm, Creature, CreatureId, GameEvent, Mark, TierPower, World, heed::Hurt};

/// Something a player has that acts by itself.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Power {
    Charm(Charm),
    /// By its number.
    Imbuement(u16),
    Tier(TierPower),
}

/// What a power did since the last time it was told.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PowerUse {
    pub power: Power,
    pub times: u32,
    /// Damage done or avoided, or health or mana given back; zero for what
    /// has nothing to measure.
    pub amount: u64,
}

/// Who has a part in what a blow gives back, out of the whole.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Leech {
    pub(crate) whole: u32,
    /// The first of its kind that is worn, with the part of all of them.
    pub(crate) imbuement: Option<(u16, u32)>,
    pub(crate) charm: Option<(Charm, u32)>,
}

impl World {
    /// Notes that something of a player acted. A power never fills the list:
    /// each one is there once.
    pub(crate) fn note_power(&mut self, id: CreatureId, power: Power, times: u32, amount: u32) {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        let amount = u64::from(amount);
        if let Some(known) = player.powers.iter_mut().find(|it| it.power == power) {
            known.times = known.times.saturating_add(times);
            known.amount = known.amount.saturating_add(amount);
        } else {
            player.powers.push(PowerUse {
                power,
                times,
                amount,
            });
        }
    }

    pub(crate) fn note_charm(&mut self, id: CreatureId, charm: Charm, amount: u32) {
        self.note_power(id, Power::Charm(charm), 1, amount);
    }

    pub(crate) fn note_tier(&mut self, id: CreatureId, tier: TierPower) {
        self.note_power(id, Power::Tier(tier), 1, 0);
    }

    /// Once a second: tells what the powers of a player did.
    pub(crate) fn tell_powers(&mut self, id: CreatureId) {
        let player = self.creatures.get_mut(id).and_then(Creature::player_mut);
        let uses = player.map(|player| std::mem::take(&mut player.powers));
        if let Some(uses) = uses.filter(|uses| !uses.is_empty()) {
            self.emit(GameEvent::PowersUsed { id, uses });
        }
    }

    /// The first imbuement worn that gives something, and what all give.
    fn imbued_with(&self, id: CreatureId, gives: fn(&Imbuement) -> u16) -> Option<(u16, u32)> {
        let worn = self.worn_imbuements(id);
        let mut worn = worn.map(|it| (it.number, u32::from(gives(it))));
        let (number, first) = worn.find(|it| it.1 > 0)?;
        Some((number, first + worn.map(|it| it.1).sum::<u32>()))
    }

    /// A critical hit, which an imbuement made harder.
    pub(crate) fn note_critical(&mut self, by: CreatureId) {
        if let Some((number, _)) = self.imbued_with(by, |it| it.gear.edge.critical_damage) {
            self.note_power(by, Power::Imbuement(number), 1, 0);
        }
    }

    /// Who has a part in the health, or the mana, that a blow gives back.
    pub(crate) fn sharers(
        &self,
        by: CreatureId,
        whole: u32,
        gives: fn(&Imbuement) -> u16,
        charm: (Charm, u32),
    ) -> Leech {
        Leech {
            whole,
            imbuement: self.imbued_with(by, gives),
            charm: Some(charm).filter(|it| it.1 > 0),
        }
    }

    /// Notes what a blow really gave back, each with its part.
    pub(crate) fn note_leech(&mut self, id: CreatureId, given: u32, leech: Leech) {
        if given == 0 || leech.whole == 0 {
            return;
        }
        let whole = u64::from(leech.whole);
        let part = |part: u32| {
            let part = u64::from(given) * u64::from(part.min(leech.whole));
            u32::try_from((part + whole / 2) / whole).unwrap_or(given)
        };
        if let Some((number, own)) = leech.imbuement {
            self.note_power(id, Power::Imbuement(number), 1, part(own));
        }
        if let Some((charm, own)) = leech.charm {
            self.note_charm(id, charm, part(own));
        }
    }

    /// Notes what the protections of a player take off damage about to be
    /// lessened by all that resists it, one after the other.
    pub(crate) fn note_protections(&mut self, id: CreatureId, element: Element, amount: u32) {
        let worn = self.worn_imbuements(id).filter_map(|it| {
            let percent = u32::try_from(it.gear.resistances.get(element)).ok()?;
            (percent > 0).then_some((it.number, percent.min(100)))
        });
        // No room is taken by the many who have none.
        let worn: Vec<_> = worn.collect();
        let mut left = amount;
        for (number, percent) in worn {
            let stopped = crate::combat::share(left, percent);
            left -= stopped;
            if stopped > 0 {
                self.note_power(id, Power::Imbuement(number), 1, stopped);
            }
        }
    }

    /// Notes the damage that a charm or an imbuement did by itself. `lost` is
    /// what was really lost, in the order of the parts of the blow.
    pub(crate) fn note_damage(&mut self, by: CreatureId, lost: &Hurt, mark: Mark) {
        let whole = lost.iter().fold(0_u32, |sum, it| sum.saturating_add(it.1));
        if let Some(charm) = mark.charm.filter(|it| it.hurts())
            && whole > 0
        {
            // That it acted was noted before the damage.
            self.note_power(by, Power::Charm(charm), 0, whole);
        }
        let [_, (_, turned)] = *lost;
        if let Some(number) = mark.imbued
            && turned > 0
        {
            self.note_power(by, Power::Imbuement(number), 1, turned);
        }
    }
}
