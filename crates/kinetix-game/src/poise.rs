// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the stances of some vocations do in a fight while they last. Those
//! that only change skills are common conditions, and which ones go together
//! is up to scripts. The stance of a player towards others is in `stance.rs`.
//!
//! How much each does comes from CipSoft (tibia.com, news 8783, 8833 and 8872).

use kinetix_core::Element;

use crate::{
    Affliction, Ailment, Creature, CreatureId, MessageKind, Origin, Strength, Work, World,
    combat::{Blow, effect},
};

/// Chance to dodge who is not beside, in a hundred.
const DODGE: u32 = 12;
/// How long what a stance does to a monster stays after each hit.
/// ASSUMED(15.40): news 8783 says it of the test server, and those of the
/// release do not say another.
const HOLD_MS: u32 = 10_000;
/// Damage left to a weakened monster, in a hundred.
const SAPPED: u16 = 90;
/// Resistance to the elements an exposed monster loses, in hundredths.
const EXPOSED: i32 = 8;
/// What the caster gets more of its own healing, and the part of what it
/// heals a friend that goes to another one, in a hundred.
const KEPT: u32 = 110;
const SHARED: u32 = 30;
/// How far the other friend may be: within what the game window shows.
const REACH: (u16, u16) = (7, 5);
/// These keep the two apart from other conditions.
const SAP_MARK: u32 = 77_001;
const EXPOSE_MARK: u32 = 77_002;

/// Which of them a player has.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Poise(u8);

impl Poise {
    /// Divine Defiance.
    pub const DODGES: Self = Self(1);
    /// Aura of Sapped Strength.
    pub const SAPS: Self = Self(1 << 1);
    /// Aura of Exposed Weakness.
    pub const EXPOSES: Self = Self(1 << 2);
    /// Shared Conservation.
    pub const SHARES: Self = Self(1 << 3);

    /// Blood Rage.
    pub const RAGES: Self = Self(1 << 4);
    /// Protector.
    pub const PROTECTS: Self = Self(1 << 5);
    /// Sharpshooter.
    pub const AIMS: Self = Self(1 << 6);

    /// What a stance adds to a skill, in hundredths of all of it.
    pub(crate) fn skill_percent(self, skill: usize) -> i64 {
        let has = |what: Self| self.0 & what.0 != 0;
        match skill {
            1..=3 if has(Self::RAGES) => 25,
            4 if has(Self::AIMS) => 32,
            5 if has(Self::PROTECTS) => 30,
            _ => 0,
        }
    }

    #[must_use]
    pub fn named(name: &str) -> Option<Self> {
        Some(match name {
            "dodges" => Self::DODGES,
            "saps" => Self::SAPS,
            "exposes" => Self::EXPOSES,
            "shares" => Self::SHARES,
            "rages" => Self::RAGES,
            "protects" => Self::PROTECTS,
            "aims" => Self::AIMS,
            _ => return None,
        })
    }
}

fn mark(variant: u32, strength: Strength) -> Affliction {
    Affliction {
        variant,
        work: Work::Strength(Box::new(strength)),
        ..Affliction::simple(Ailment::Attributes, Some(HOLD_MS))
    }
}

impl World {
    pub fn set_poise(&mut self, id: CreatureId, what: Poise, wanted: bool) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            let before = player.poise.0 & !what.0;
            player.poise = Poise(if wanted { before | what.0 } else { before });
            self.tell_once(crate::GameEvent::SkillsChanged { id });
        }
    }

    fn has_poise(&self, id: CreatureId, what: Poise) -> bool {
        let player = self.creature(id).and_then(Creature::player);
        player.is_some_and(|player| player.poise.0 & what.0 != 0)
    }

    pub(crate) fn dodges_from_afar(&mut self, id: CreatureId, by: CreatureId) -> bool {
        if !self.has_poise(id, Poise::DODGES) {
            return false;
        }
        let place = |id| self.creature(id).map(Creature::position);
        let (Some(here), Some(there)) = (place(id), place(by)) else {
            return false;
        };
        if crate::path::distance(here, there) <= 1 || !self.chance.percent(DODGE) {
            return false;
        }
        self.show_effect(here, crate::tier::shown::DODGE);
        self.tell(id, MessageKind::Attention, "You dodged an attack.");
        true
    }

    /// A player with an aura hits a monster.
    pub(crate) fn weaken_with_aura(&mut self, by: CreatureId, target: CreatureId) {
        let is_wild = self
            .creature(target)
            .is_some_and(|it| it.monster().is_some() && it.master.is_none());
        if !is_wild {
            return;
        }
        if self.has_poise(by, Poise::SAPS) {
            let strength = Strength {
                dealt_percent: SAPPED,
                ..Strength::default()
            };
            self.afflict(target, &mark(SAP_MARK, strength), Some(by));
        }
        if self.has_poise(by, Poise::EXPOSES) {
            self.afflict(target, &mark(EXPOSE_MARK, Strength::default()), Some(by));
        }
    }

    /// Resistance that everyone who hits a creature ignores, in hundredths.
    pub(crate) fn exposure(&self, id: CreatureId, element: Element) -> i32 {
        let is_exposed = element != Element::Physical
            && self.creature(id).is_some_and(|creature| {
                let mut conditions = creature.conditions.iter();
                conditions.any(|it| it.kind == Ailment::Attributes && it.variant == EXPOSE_MARK)
            });
        if is_exposed { EXPOSED } else { 0 }
    }

    /// Healing by the spell of a player who shares it.
    pub(crate) fn share_healing(
        &mut self,
        by: CreatureId,
        target: CreatureId,
        blow: &Blow,
        amount: u32,
    ) -> u32 {
        if blow.spell == 0 || blow.rune || !self.has_poise(by, Poise::SHARES) {
            return amount;
        }
        if by == target {
            return crate::combat::share(amount, KEPT);
        }
        if crate::wheel::heals_a_friend(blow.spell)
            && let Some(friend) = self.neediest_friend(by, target)
            && let Some(there) = self.creature(friend).map(Creature::position)
        {
            let part = crate::combat::share(amount, SHARED);
            self.heal(friend, part, Some(by), Origin::Spell);
            self.show_effect(there, effect::MAGIC_BLUE);
        }
        amount
    }

    /// Who of the party near a player has the least of its health left.
    fn neediest_friend(&self, id: CreatureId, except: CreatureId) -> Option<CreatureId> {
        let here = self.creature(id)?.position;
        let friends = self.companions(id).filter(|&friend| friend != except);
        let friends = friends.filter_map(|friend| {
            let it = self.creature(friend).filter(|it| it.health() > 0)?;
            let there = it.position;
            let is_near = there.z == here.z
                && there.x.abs_diff(here.x) <= REACH.0
                && there.y.abs_diff(here.y) <= REACH.1;
            let left = u64::from(it.health()) * 1_000 / u64::from(it.max_health().max(1));
            is_near.then_some((left, friend))
        });
        friends
            .min_by_key(|&(left, _)| left)
            .map(|(_, friend)| friend)
    }
}
