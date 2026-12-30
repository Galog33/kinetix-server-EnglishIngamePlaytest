// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Charms: small powers a player buys and turns against one kind of monster.

use kinetix_core::Element;

use crate::{
    Affliction, Ailment, Creature, CreatureId, MessageKind, World,
    combat::{effect, share},
    condition::Work,
};

/// Numbered as the client does.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum Charm {
    Wound,
    Enflame,
    Poison,
    Freeze,
    Zap,
    Curse,
    Cripple,
    Parry,
    Dodge,
    AdrenalineBurst,
    Numb,
    Cleanse,
    Bless,
    Scavenge,
    Gut,
    LowBlow,
    DivineWrath,
    VampiricEmbrace,
    VoidsCall,
    SavageBlow,
    FatalHold,
    VoidInversion,
    Carnage,
    Overpower,
    Overflux,
}

impl Charm {
    pub const ALL: [Self; 25] = [
        Self::Wound,
        Self::Enflame,
        Self::Poison,
        Self::Freeze,
        Self::Zap,
        Self::Curse,
        Self::Cripple,
        Self::Parry,
        Self::Dodge,
        Self::AdrenalineBurst,
        Self::Numb,
        Self::Cleanse,
        Self::Bless,
        Self::Scavenge,
        Self::Gut,
        Self::LowBlow,
        Self::DivineWrath,
        Self::VampiricEmbrace,
        Self::VoidsCall,
        Self::SavageBlow,
        Self::FatalHold,
        Self::VoidInversion,
        Self::Carnage,
        Self::Overpower,
        Self::Overflux,
    ];
    pub const MOST_TIER: u8 = 3;

    #[must_use]
    pub fn numbered(number: u8) -> Option<Self> {
        Self::ALL.get(usize::from(number)).copied()
    }

    /// Major ones cost charm points, the others minor charm echoes.
    #[must_use]
    pub fn is_major(self) -> bool {
        !matches!(
            self,
            Self::Cripple
                | Self::AdrenalineBurst
                | Self::Numb
                | Self::Cleanse
                | Self::Bless
                | Self::Scavenge
                | Self::Gut
                | Self::VampiricEmbrace
                | Self::VoidsCall
                | Self::FatalHold
                | Self::VoidInversion
        )
    }

    fn costs(self) -> [u32; 3] {
        match self {
            Self::Wound | Self::Poison | Self::Dodge => [240, 360, 1200],
            Self::Freeze | Self::Zap => [320, 480, 1600],
            Self::Curse => [360, 540, 1800],
            Self::Enflame | Self::Parry => [400, 600, 2000],
            Self::DivineWrath | Self::Carnage | Self::Overpower | Self::Overflux => {
                [600, 900, 3000]
            }
            Self::LowBlow | Self::SavageBlow => [800, 1200, 4000],
            _ => [100, 150, 225],
        }
    }

    fn strength(self) -> [u32; 3] {
        match self {
            Self::Cripple
            | Self::AdrenalineBurst
            | Self::Numb
            | Self::Cleanse
            | Self::Bless
            | Self::Gut => [600, 900, 1200],
            Self::Scavenge => [6000, 9000, 12_000],
            Self::LowBlow => [400, 800, 900],
            Self::VampiricEmbrace => [160, 240, 320],
            Self::VoidsCall => [80, 120, 160],
            Self::SavageBlow => [2000, 4000, 4400],
            Self::FatalHold => [3000, 4500, 6000],
            Self::VoidInversion => [2000, 3000, 4000],
            Self::Carnage => [1000, 2000, 2200],
            _ => [500, 1000, 1100],
        }
    }

    #[must_use]
    pub fn name(self) -> &'static str {
        match self {
            Self::Wound => "Wound",
            Self::Enflame => "Enflame",
            Self::Poison => "Poison",
            Self::Freeze => "Freeze",
            Self::Zap => "Zap",
            Self::Curse => "Curse",
            Self::Cripple => "Cripple",
            Self::Parry => "Parry",
            Self::Dodge => "Dodge",
            Self::AdrenalineBurst => "Adrenaline Burst",
            Self::Numb => "Numb",
            Self::Cleanse => "Cleanse",
            Self::Bless => "Bless",
            Self::Scavenge => "Scavenge",
            Self::Gut => "Gut",
            Self::LowBlow => "Low Blow",
            Self::DivineWrath => "Divine Wrath",
            Self::VampiricEmbrace => "Vampiric Embrace",
            Self::VoidsCall => "Void's Call",
            Self::SavageBlow => "Savage Blow",
            Self::FatalHold => "Fatal Hold",
            Self::VoidInversion => "Void Inversion",
            Self::Carnage => "Carnage",
            Self::Overpower => "Overpower",
            Self::Overflux => "Overflux",
        }
    }

    /// Whether what strengthens charms counts for this one: by CipSoft, for
    /// those that attack, except Cripple (tibia.com, forum post 39196391).
    fn has_luck(self) -> bool {
        self.sting().is_some() || self == Self::Carnage
    }

    /// Whether it does damage of its own, and not only helps that of others.
    pub(crate) fn hurts(self) -> bool {
        self.sting().is_some() || matches!(self, Self::Parry | Self::Carnage)
    }

    /// Those that hurt by themselves: the element and what it looks like.
    fn sting(self) -> Option<(Element, u16)> {
        Some(match self {
            Self::Wound => (Element::Physical, effect::HIT_AREA),
            Self::Enflame => (Element::Fire, 16),
            Self::Poison => (Element::Earth, 9),
            Self::Freeze => (Element::Ice, 44),
            Self::Zap => (Element::Energy, 12),
            Self::Curse => (Element::Death, 39),
            Self::DivineWrath => (Element::Holy, 40),
            // ASSUMED(15.40): these two hurt as neutral damage, which the
            // description calls physical.
            Self::Overpower | Self::Overflux => (Element::Physical, 0),
            _ => return None,
        })
    }
}

/// What one charm costs, and how strong each tier is, in hundredths of a
/// percent: for most, the chance of working.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CharmRule {
    pub costs: [u32; 3],
    pub strength: [u32; 3],
}

/// The rules of every charm, which a server may change.
#[derive(Clone, Debug)]
pub struct CharmRules([CharmRule; 25]);

impl Default for CharmRules {
    fn default() -> Self {
        Self(Charm::ALL.map(|charm| CharmRule {
            costs: charm.costs(),
            strength: charm.strength(),
        }))
    }
}

impl CharmRules {
    #[must_use]
    pub fn of(&self, charm: Charm) -> CharmRule {
        let Self(rules) = self;
        // There is one for each charm.
        rules.get(charm as usize).copied().unwrap_or(CharmRule {
            costs: charm.costs(),
            strength: charm.strength(),
        })
    }

    pub fn set(&mut self, charm: Charm, rule: CharmRule) {
        if let Some(known) = self.0.get_mut(charm as usize) {
            *known = rule;
        }
    }

    /// How strong a charm is at a tier; nothing without it.
    #[must_use]
    pub fn strength(&self, charm: Charm, tier: u8) -> u32 {
        let index = usize::from(tier).checked_sub(1);
        let strength = index.and_then(|tier| self.of(charm).strength.get(tier).copied());
        strength.unwrap_or(0)
    }
}

/// Charms a player turned against a kind of monster, with how strong they are.
#[derive(Clone, Copy, Debug, Default)]
pub(crate) struct Charms {
    pub major: Option<(Charm, u32)>,
    pub minor: Option<(Charm, u32)>,
}

impl Charms {
    /// How strong a charm is, if it is one of these.
    pub fn strength(&self, charm: Charm) -> u32 {
        let both = [self.major, self.minor];
        let mut found = both.into_iter().flatten().filter(|it| it.0 == charm);
        found.next().map_or(0, |(_, strength)| strength)
    }

    /// Those that work on who is only near the target of a shot: the shots
    /// that reach an area start charms on their target alone (tibia.com, news
    /// 8849). Low blow is the exception by CipSoft, for it was well balanced.
    ///
    /// ASSUMED(15.40): what those that give health and mana add stays too, as
    /// they start nothing.
    pub fn beside(self) -> Self {
        let kept = |charm: Option<(Charm, u32)>| {
            charm.filter(|(charm, _)| {
                matches!(
                    charm,
                    Charm::LowBlow | Charm::VampiricEmbrace | Charm::VoidsCall
                )
            })
        };
        Self {
            major: kept(self.major),
            minor: kept(self.minor),
        }
    }
}

/// How long most of them last.
const LASTS_MS: u32 = 10_000;
/// How long nothing cleansed comes back.
const CLEANSED_MS: u64 = 11_000;
/// How long a monster held does not run away.
const HELD_MS: u64 = 30_000;

/// What can be cleansed.
const NEGATIVE: [Ailment; 11] = [
    Ailment::Poison,
    Ailment::Fire,
    Ailment::Energy,
    Ailment::Bleeding,
    Ailment::Paralyze,
    Ailment::Drown,
    Ailment::Freezing,
    Ailment::Dazzled,
    Ailment::Cursed,
    Ailment::Rooted,
    Ailment::Feared,
];

impl World {
    /// The charms of a player against a monster.
    pub(crate) fn charms_between(&self, player: CreatureId, monster: CreatureId) -> Charms {
        let race = self
            .creature(monster)
            .filter(|it| it.master.is_none())
            .and_then(|it| it.monster()?.kind.beast.as_ref())
            .map(|beast| beast.race);
        let player = self.creature(player).and_then(Creature::player);
        match (race, player) {
            (Some(race), Some(player)) => player.hunts.charms_against(race, &self.charm_rules),
            _ => Charms::default(),
        }
    }

    /// Whether something with a chance in hundredths of a percent happens.
    fn happens(&mut self, chance: u32) -> bool {
        chance > 0 && self.chance.between(1, 10_000) <= chance
    }

    /// What charms do to a monster a player just hit.
    pub(crate) fn work_charms(&mut self, by: CreatureId, target: CreatureId, charms: Charms) {
        let luck = self.lucky_charms(by);
        for (charm, strength) in [charms.major, charms.minor].into_iter().flatten() {
            let Some(monster) = self.creature(target).filter(|it| it.health() > 0) else {
                return;
            };
            let (at, health) = (monster.position(), monster.max_health());
            let is_sting = charm.sting().is_some();
            let works = is_sting || matches!(charm, Charm::Cripple | Charm::FatalHold);
            let luck = if charm.has_luck() { luck } else { 0 };
            if !works || !self.happens(strength + luck) {
                continue;
            }
            self.note_charm(by, charm, 0);
            if let Some((_, look)) = charm.sting() {
                let amount = self.sting_of(charm, by, health);
                if look != 0 {
                    self.show_effect(at, look);
                }
                self.sting(by, target, charm, amount);
            } else if charm == Charm::Cripple {
                self.halt(target);
                self.tell_charm(by, "You crippled a monster. (cripple charm)");
            } else {
                let until = self.now + HELD_MS;
                let monster = self.creatures.get_mut(target);
                if let Some(monster) = monster.and_then(Creature::monster_mut)
                    && let Some(mind) = &mut monster.mind
                {
                    mind.held_until = until;
                }
                let text = "Your enemy is not able to flee now for 30 seconds. \
                    (fatal hold charm)";
                self.tell_charm(by, text);
            }
        }
    }

    /// How much a charm hurts a monster with this much health when whole.
    fn sting_of(&self, charm: Charm, by: CreatureId, health: u32) -> u32 {
        let part = |whole: u32, thousandths: u64| {
            let part = (u64::from(whole) * thousandths).div_ceil(1000);
            u32::try_from(part).unwrap_or(u32::MAX)
        };
        let Some(creature) = self.creature(by) else {
            return 0;
        };
        let (level, mana) = creature
            .player()
            .map_or((0, 0), |player| (player.level, player.max_mana));
        match charm {
            Charm::Overpower => part(creature.max_health(), 50).min(part(health, 80)),
            Charm::Overflux => part(mana, 25).min(part(health, 80)),
            _ => part(health, 50).min(level.saturating_mul(2)),
        }
    }

    /// Damage that does not set off other charms.
    fn sting(&mut self, by: CreatureId, target: CreatureId, charm: Charm, amount: u32) {
        let (element, _) = charm.sting().unwrap_or_default();
        let resistance = self.resistance(target, element).min(100);
        let left = share(amount, u32::try_from(100 - resistance).unwrap_or(0));
        let immune = self.creature(target).is_none_or(Creature::is_immune);
        if left > 0 && !immune {
            let parts = [(element, left), Default::default()];
            self.wound(
                target,
                parts,
                Some(by),
                crate::Origin::Spell,
                crate::Mark {
                    charm: Some(charm),
                    ..crate::Mark::default()
                },
            );
        }
    }

    /// Paralyzes a creature almost to a stop.
    fn halt(&mut self, id: CreatureId) {
        self.afflict(id, &hurry(Ailment::Paralyze, (-1.0, 0.0)), None);
    }

    fn tell_charm(&mut self, id: CreatureId, text: &str) {
        self.tell(id, MessageKind::Failure, text);
    }

    /// What charms do when a monster hits a player. Returns whether the
    /// player dodged it.
    pub(crate) fn answer_hit(&mut self, by: CreatureId, target: CreatureId, amount: u32) -> bool {
        let charms = self.charms_between(target, by);
        if let Some((charm, strength)) = charms.minor {
            match charm {
                Charm::AdrenalineBurst if self.happens(strength) => {
                    self.note_charm(target, charm, 0);
                    self.afflict(target, &hurry(Ailment::Haste, (2.5, 40.0)), None);
                    let text = "Your movements were bursted. (adrenaline burst charm)";
                    self.tell_charm(target, text);
                }
                Charm::Numb if self.happens(strength) => {
                    self.note_charm(target, charm, 0);
                    self.halt(by);
                    self.tell_charm(target, "You numbed a monster. (numb charm)");
                }
                Charm::Cleanse => self.cleanse(target, strength),
                _ => {}
            }
        }
        let Some((charm, strength)) = charms.major else {
            return false;
        };
        let answers = matches!(charm, Charm::Dodge | Charm::Parry);
        if !answers || !self.happens(strength) {
            return false;
        }
        if charm == Charm::Dodge {
            self.note_charm(target, charm, amount);
            if let Some(at) = self.creature(target).map(Creature::position) {
                self.show_effect(at, effect::POFF);
            }
            self.tell_charm(target, "You dodged an attack. (dodge charm)");
            return true;
        }
        self.note_charm(target, charm, 0);
        self.tell_charm(target, "You parried an attack. (parry charm)");
        self.sting(target, by, Charm::Parry, amount);
        false
    }

    /// Ends one of the bad conditions of a player and keeps it away.
    fn cleanse(&mut self, id: CreatureId, chance: u32) {
        let present = |kind: &Ailment| self.has_condition(id, *kind);
        let bad: Vec<_> = NEGATIVE.into_iter().filter(present).collect();
        let Some(last) = bad.len().checked_sub(1) else {
            return;
        };
        if !self.happens(chance) {
            return;
        }
        let last = u32::try_from(last).unwrap_or(0);
        let drawn = usize::try_from(self.chance.between(0, last)).unwrap_or(0);
        let Some(&kind) = bad.get(drawn) else {
            return;
        };
        self.cure(id, kind);
        let until = self.now + CLEANSED_MS;
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.hunts.cleansed = Some((kind, until));
        }
        self.note_charm(id, Charm::Cleanse, 0);
        self.tell_charm(id, "You purified an attack. (cleanse charm)");
    }

    /// The death of a monster may hurt those around it.
    pub(crate) fn burst(&mut self, by: CreatureId, fallen: CreatureId) {
        let charms = self.charms_between(by, fallen);
        let chance = charms.strength(Charm::Carnage);
        if chance == 0 || !self.happens(chance + self.lucky_charms(by)) {
            return;
        }
        let Some(monster) = self.creature(fallen) else {
            return;
        };
        let (at, health) = (monster.position(), monster.max_health());
        self.note_charm(by, Charm::Carnage, 0);
        let level = self.creature(by).and_then(Creature::player);
        let level = level.map_or(0, |player| player.level);
        let amount = share(health, 15).min(level.saturating_mul(6));
        let near = self.creatures_around(at, 1, at.z..=at.z).filter(|&other| {
            other != fallen
                && self.creature(other).is_some_and(|creature| {
                    let to = creature.position();
                    creature.monster().is_some()
                        && creature.master.is_none()
                        && creature.health() > 0
                        && at.x.abs_diff(to.x) + at.y.abs_diff(to.y) == 1
                })
        });
        let near: Vec<_> = near.collect();
        for other in near {
            if self.may_harm(by, other).is_ok() {
                if let Some(at) = self.creature(other).map(Creature::position) {
                    self.show_effect(at, effect::BLOOD);
                }
                self.sting(by, other, Charm::Carnage, amount);
            }
        }
    }
}

fn hurry(kind: Ailment, change: (f64, f64)) -> Affliction {
    Affliction {
        work: Work::Speed {
            low: change,
            high: change,
        },
        ..Affliction::simple(kind, Some(LASTS_MS))
    }
}
