// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Things scripts give to a few creatures: icons beside the name, being held
//! in place, immunity.

use kinetix_core::{Element, Resistances};

use crate::{Creature, CreatureId, GameEvent, World, echo::AURA_REFLECTION};

/// Shown beside the name of a creature.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Icon {
    /// How scripts know it.
    pub key: Box<str>,
    /// Which list of the client it is from.
    pub category: u8,
    pub icon: u8,
    pub count: u16,
}

/// What a place does to a player for as long as a script says: the more it
/// suffers there, the more it gets from what it defeats.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Blight {
    /// Told beside what a monster left, when it was drawn once more for this.
    pub name: Box<str>,
    /// More experience, in thousandths.
    pub experience: u16,
    /// How likely everything a monster leaves is drawn once more, in
    /// thousandths; beyond a thousand, that it is drawn twice more.
    pub again: u16,
    /// More damage from everything but players, in a hundred.
    pub harm: u16,
}

/// Most creatures have none of this.
#[derive(Clone, Debug, Default)]
pub(crate) struct Quirks {
    pub icons: Vec<Icon>,
    pub held: bool,
    pub immune: bool,
    /// Distance a monster keeps, instead of its own, and until when.
    pub distance: Option<(u8, u64)>,
    /// Always looks the same way.
    pub fixed_direction: bool,
    /// Whether clients are told how hurt it is, instead of what its kind says.
    pub hides_health: Option<bool>,
    /// Added to the defense of its kind.
    pub defense: i32,
    pub reflects: Resistances,
    /// Hazards do not make it stronger.
    pub spared: bool,
    /// One of the soulpit.
    pub soul: Option<crate::soul::Soul>,
    /// What an echo made of it, and whether it came with one.
    pub echo: Option<crate::EchoMark>,
    pub in_echo_raid: bool,
    /// The lowest hazard it was fought at.
    pub faced: Option<u16>,
    pub blight: Option<Blight>,
}

/// The client shows no more than this.
const MOST_ICONS: usize = 3;

impl Creature {
    /// What the place it is in does to it.
    #[must_use]
    pub fn blight(&self) -> Option<&Blight> {
        self.quirks.as_ref()?.blight.as_ref()
    }

    /// The icons beside its name.
    pub fn icons(&self) -> impl Iterator<Item = &Icon> + '_ {
        let quirks = self.quirks.iter();
        quirks.flat_map(|quirks| quirks.icons.iter().take(MOST_ICONS))
    }

    /// The icon a script gave it under a name.
    #[must_use]
    pub fn icon(&self, key: &str) -> Option<&Icon> {
        let icons = &self.quirks.as_ref()?.icons;
        icons.iter().find(|icon| *icon.key == *key)
    }

    #[must_use]
    pub fn is_held(&self) -> bool {
        self.quirks.as_ref().is_some_and(|quirks| quirks.held)
    }

    #[must_use]
    pub fn is_immune(&self) -> bool {
        self.quirks.as_ref().is_some_and(|quirks| quirks.immune)
    }

    #[must_use]
    pub fn has_fixed_direction(&self) -> bool {
        let quirks = self.quirks.as_ref();
        quirks.is_some_and(|quirks| quirks.fixed_direction)
    }

    /// Whether clients are not told how hurt it is.
    #[must_use]
    pub fn hides_health(&self) -> bool {
        let own = || {
            self.monster()
                .is_some_and(|monster| monster.kind.hides_health)
        };
        let told = self.quirks.as_ref().and_then(|quirks| quirks.hides_health);
        told.unwrap_or_else(own)
    }

    pub(crate) fn extra_defense(&self) -> i32 {
        self.quirks.as_ref().map_or(0, |quirks| quirks.defense)
    }

    /// Part of the damage of an element that who hits it suffers too.
    pub(crate) fn reflects(&self, element: Element) -> u32 {
        let own = self.monster().map(|it| it.kind.reflects.get(element));
        let more = self.quirks.as_ref().map(|it| it.reflects.get(element));
        let all = i32::from(own.unwrap_or(0)) + i32::from(more.unwrap_or(0));
        let is_empowered = self.echo_mark() == Some(crate::EchoMark::Empowered);
        let aura = if is_empowered { AURA_REFLECTION } else { 0 };
        u32::try_from(all).unwrap_or(0) + aura
    }

    /// How far a monster stays from its target.
    pub(crate) fn distance_kept(&self, now: u64) -> u8 {
        let forced = self.quirks.as_ref().and_then(|quirks| quirks.distance);
        let own = self.monster().map_or(1, |monster| monster.kind.distance);
        forced
            .filter(|&(_, until)| until > now)
            .map_or(own, |(distance, _)| distance)
            .max(1)
    }
}

impl World {
    pub(crate) fn quirks(&mut self, id: CreatureId) -> Option<&mut Quirks> {
        let creature = self.creatures.get_mut(id)?;
        Some(creature.quirks.get_or_insert_default())
    }

    /// Sets what the place a player is in does to it, or ends that.
    pub fn set_blight(&mut self, id: CreatureId, blight: Option<Blight>) {
        if self.creature(id).and_then(Creature::blight) != blight.as_ref()
            && let Some(quirks) = self.quirks(id)
        {
            quirks.blight = blight;
        }
    }

    /// Changes what a player is about to suffer in a blighted place.
    pub(crate) fn blight(&self, id: CreatureId, parts: &mut crate::Hurt, by: Option<CreatureId>) {
        let harm = self.creature(id).and_then(Creature::blight);
        let harm = harm.map_or(0, |blight| blight.harm);
        if harm == 0 || by.is_some_and(|by| self.is_on_side_of_players(by)) {
            return;
        }
        for (element, amount) in parts {
            // Mana that nobody drains may come from the player itself.
            let is_spared =
                *element == Element::Healing || (*element == Element::ManaDrain && by.is_none());
            if !is_spared {
                *amount = crate::trial::scale(*amount, 100 + u32::from(harm));
            }
        }
    }

    /// Shows an icon beside the name, in the place of any with the same key.
    pub fn set_icon(&mut self, id: CreatureId, icon: Icon) {
        let Some(quirks) = self.quirks(id) else {
            return;
        };
        match quirks.icons.iter_mut().find(|known| known.key == icon.key) {
            Some(known) if *known == icon => return,
            Some(known) => *known = icon,
            None => quirks.icons.push(icon),
        }
        self.emit(GameEvent::IconsChanged { id });
    }

    pub fn remove_icon(&mut self, id: CreatureId, key: &str) {
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        if creature.icon(key).is_none() {
            return;
        }
        if let Some(quirks) = &mut creature.quirks {
            quirks.icons.retain(|icon| *icon.key != *key);
        }
        self.emit(GameEvent::IconsChanged { id });
    }

    /// Keeps a creature from walking, or lets it go.
    pub fn set_held(&mut self, id: CreatureId, held: bool) {
        if let Some(quirks) = self.quirks(id) {
            quirks.held = held;
        }
        if held {
            self.abandon_walk(id);
        }
    }

    /// Makes nothing hurt a creature, or ends that.
    pub fn set_immune(&mut self, id: CreatureId, immune: bool) {
        if let Some(quirks) = self.quirks(id) {
            quirks.immune = immune;
        }
    }

    /// Keeps a creature looking the same way, or lets it turn again.
    pub fn fix_direction(&mut self, id: CreatureId, fixed: bool) {
        if let Some(quirks) = self.quirks(id) {
            quirks.fixed_direction = fixed;
        }
    }

    pub fn hide_health(&mut self, id: CreatureId, hidden: bool) {
        if let Some(quirks) = self.quirks(id) {
            quirks.hides_health = Some(hidden);
            self.emit(GameEvent::HealthChanged { id });
        }
    }

    /// Changes the defense of one monster, up or down.
    pub fn add_defense(&mut self, id: CreatureId, amount: i32) {
        if let Some(quirks) = self.quirks(id) {
            quirks.defense = quirks.defense.saturating_add(amount);
        }
    }

    /// Makes a monster give back more of an element, in a hundred.
    pub fn add_reflection(&mut self, id: CreatureId, element: Element, percent: i8) {
        if let Some(quirks) = self.quirks(id) {
            let all = quirks.reflects.get(element).saturating_add(percent);
            quirks.reflects.set(element, all);
        }
    }

    /// Makes a monster go for whoever challenges it, and for no one else for
    /// a while.
    pub fn challenge(&mut self, id: CreatureId, by: CreatureId, time: u32) -> bool {
        let wild = self
            .creature(id)
            .is_some_and(|it| it.monster().is_some() && it.master.is_none());
        if !wild || self.may_harm(id, by).is_err() {
            return false;
        }
        self.set_target(id, Some(by));
        let until = self.now + u64::from(time);
        if let Some(mind) = self.mind(id) {
            mind.challenged_until = until;
            mind.held_until = mind.held_until.max(until);
            mind.retarget = 0;
        }
        true
    }

    #[must_use]
    pub fn is_challenged(&self, id: CreatureId) -> bool {
        let monster = self.creature(id).and_then(Creature::monster);
        let mind = monster.and_then(|monster| monster.mind.as_ref());
        mind.is_some_and(|mind| mind.challenged_until > self.now)
    }

    /// Makes a monster come back, if it dies, to where it is now.
    pub fn settle_here(&mut self, id: CreatureId) -> bool {
        let Some(creature) = self.creatures.get_mut(id) else {
            return false;
        };
        let here = creature.position;
        match &mut creature.kind {
            crate::CreatureKind::Monster(monster) => {
                monster.home = here;
                true
            }
            _ => false,
        }
    }

    /// Makes a monster keep another distance for a while. Summons do not
    /// obey anyone else.
    pub fn keep_distance(&mut self, id: CreatureId, distance: u8, time: u32) -> bool {
        let until = self.now + u64::from(time);
        let wild = self
            .creature(id)
            .is_some_and(|it| it.monster().is_some() && it.master.is_none());
        if wild && let Some(quirks) = self.quirks(id) {
            quirks.distance = Some((distance, until));
        }
        wild
    }
}
