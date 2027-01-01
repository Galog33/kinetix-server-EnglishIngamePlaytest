// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What scripts set directly about a creature, always within its limits.

use kinetix_core::{Element, Outfit};

use crate::{
    Creature, CreatureId, GameEvent, Skill, Vocation, World, growth, vocation::FIRST_SKILL_LEVEL,
};

impl World {
    /// Sets the health a creature has. It never dies from it.
    pub fn set_health(&mut self, id: CreatureId, health: u32) {
        let Some(creature) = self.creatures.get_mut(id).filter(|it| it.health() > 0) else {
            return;
        };
        let now = i64::from(creature.health());
        let change = i64::from(health.max(1)) - now;
        creature.change_health(i32::try_from(change).unwrap_or(i32::MAX));
        self.emit(GameEvent::HealthChanged { id });
    }

    /// Takes a part of the health and mana that are left, in percent, which no
    /// defense helps against. It never kills.
    pub fn sap(&mut self, id: CreatureId, percent: u32) {
        let left = |now: u32| now - crate::trial::scale(now, percent.min(100));
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        let health = left(creature.health());
        if let Some(player) = creature.player_mut() {
            player.mana = left(player.mana);
        }
        self.set_health(id, health);
        self.tell_once(GameEvent::StatsChanged { id });
    }

    /// Sets the most health a monster can have. That of players comes from
    /// their level.
    pub fn set_max_health(&mut self, id: CreatureId, health: u32) {
        let Some(creature) = self.creatures.get_mut(id) else {
            return;
        };
        if creature.player().is_none() {
            creature.set_max_health(health);
            self.emit(GameEvent::HealthChanged { id });
        }
    }

    /// Adds to the speed of a creature, on top of everything else it has.
    pub fn add_speed(&mut self, id: CreatureId, change: i32) {
        const MOST: i32 = u16::MAX as i32;
        if let Some(creature) = self.creatures.get_mut(id) {
            let given = creature.given_speed.saturating_add(change);
            creature.given_speed = given.clamp(-MOST, MOST);
            self.refresh_speed(id);
        }
    }

    pub fn set_outfit(&mut self, id: CreatureId, outfit: Outfit) {
        if let Some(creature) = self.creatures.get_mut(id) {
            creature.outfit = outfit;
            self.emit(GameEvent::OutfitChanged { id });
        }
    }

    /// Outfits of the other sex are no longer worn, but not lost either.
    pub fn set_sex(&mut self, id: CreatureId, is_male: bool) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.is_male = is_male;
        }
    }

    /// Who hurt a creature, how much and when, on the clock of the world.
    pub fn wounds(&self, id: CreatureId) -> impl Iterator<Item = (CreatureId, u64, u64)> + '_ {
        let wounds = self
            .creature(id)
            .map(|creature| creature.wounds.as_slice())
            .unwrap_or_default();
        wounds
            .iter()
            .map(|wound| (wound.by, wound.amount, wound.at))
    }

    /// Counts as if one had hurt another, for what comes of it when it falls:
    /// monsters that live off one life are fought through any of them.
    pub fn credit_wound(&mut self, id: CreatureId, by: CreatureId, amount: u32) {
        let now = self.now();
        if let Some(creature) = self.creatures.get_mut(id) {
            creature.remember_wound(by, amount, now);
            self.note_effort(id, by, amount);
        }
    }

    /// Gives soul, or takes it, within what the vocation allows.
    pub fn add_soul(&mut self, id: CreatureId, amount: i32) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            let most = i32::from(crate::Vocation::get(player.vocation).max_soul());
            let soul = i32::from(player.soul).saturating_add(amount);
            player.soul = u8::try_from(soul.clamp(0, most)).unwrap_or(0);
            self.tell_once(GameEvent::StatsChanged { id });
        }
    }

    /// Changes the vocation, and everything that depends on it.
    pub fn set_vocation(&mut self, id: CreatureId, vocation: u8) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.vocation = vocation;
            self.after_wearing(id);
            self.refresh_limits(id);
            self.tell_once(GameEvent::SkillsChanged { id });
            self.emit(GameEvent::HealthChanged { id });
            self.mark_quiver(id);
        }
    }

    /// Changes the vocation of someone still learning: the same training is
    /// counted again as the new one learns, so the levels of the skills change
    /// and nothing of the effort is lost.
    pub fn retrain(&mut self, id: CreatureId, vocation: u8) {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        let (before, after) = (Vocation::get(player.vocation), Vocation::get(vocation));
        for (index, skill) in player.skills.iter_mut().enumerate() {
            let tries = growth::worth(*skill, FIRST_SKILL_LEVEL, |level| {
                before.tries_for(index, level)
            });
            *skill = Skill {
                level: FIRST_SKILL_LEVEL,
                tries: 0,
            };
            growth::climb(skill, tries, |level| after.tries_for(index, level));
        }
        let mana = growth::worth(player.magic, 0, |level| before.mana_for(level));
        player.magic = Skill { level: 0, tries: 0 };
        growth::climb(&mut player.magic, mana, |level| after.mana_for(level));
        self.set_vocation(id, vocation);
    }

    /// Which element a stance makes the spells of a player better with.
    pub fn set_stance(&mut self, id: CreatureId, element: Option<Element>) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.stance = element;
        }
    }

    pub fn set_stamina(&mut self, id: CreatureId, minutes: u16) {
        const MOST: u16 = 42 * 60;
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.stamina_minutes = minutes.min(MOST);
            self.tell_once(GameEvent::StatsChanged { id });
        }
    }

    /// Takes experience, and levels with it.
    pub fn take_experience(&mut self, id: CreatureId, amount: u64) {
        self.lose_experience(id, amount);
    }

    /// Changes how many times a player has a blessing, numbered from 1. False
    /// if there is no such blessing.
    pub fn set_blessing(&mut self, id: CreatureId, blessing: u8, amount: u8) -> bool {
        let index = usize::from(blessing).wrapping_sub(1);
        let player = self.creatures.get_mut(id).and_then(Creature::player_mut);
        let Some(owned) = player.and_then(|player| player.blessings.get_mut(index)) else {
            return false;
        };
        *owned = amount;
        self.tell_once(GameEvent::StatsChanged { id });
        self.tell_once(GameEvent::BlessingsChanged { id });
        true
    }

    pub fn set_town(&mut self, id: CreatureId, town: u32) -> bool {
        let exists = self.temple(town).is_some();
        if exists && let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.town = town;
        }
        exists
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used, clippy::indexing_slicing)]
mod tests {
    use kinetix_core::Position;

    use super::*;
    use crate::{CreatureKind, Player};

    #[test]
    fn training_counts_for_the_next_vocation() {
        let mut world = World::default();
        let mut player = Player {
            vocation: 4,
            level: 9,
            ..Player::default()
        };
        player.magic = Skill { level: 1, tries: 7 };
        player.skills[2] = Skill {
            level: 14,
            tries: 9,
        };
        let mut creature = Creature::new("Novice", Position::new(100, 100, 7), 100);
        creature.kind = CreatureKind::Player(Box::new(player));
        let id = world.add_creature(creature);
        let known = |world: &World| {
            let player = world.creature(id).unwrap().player().unwrap();
            (player.vocation, player.skills[2], player.magic)
        };

        let knight = known(&world);
        world.retrain(id, 1);
        let sorcerer = known(&world);
        assert_eq!(sorcerer.0, 1);
        assert!(sorcerer.1.level < 14 && sorcerer.1.level > FIRST_SKILL_LEVEL - 1);
        assert!(sorcerer.2.level >= 1);
        world.retrain(id, 4);
        assert_eq!(known(&world), knight); // back to exactly what it was
    }
}
