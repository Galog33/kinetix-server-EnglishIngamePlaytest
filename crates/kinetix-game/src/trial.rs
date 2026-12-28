// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Fights on a chosen difficulty: in the region of one, monsters hit harder
//! and take more to defeat.
//!
//! It belongs to the place and not to who fights, so whatever appears there
//! follows it, and nothing has to be told apart when someone leaves.

use kinetix_core::{Element, Position};

use crate::{Creature, CreatureId, Origin, World, heed::Hurt};

/// What the difficulty changes, in hundredths of the usual.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Trial {
    /// What players and those who serve them suffer.
    pub harm: u32,
    /// The health of the monsters that appear.
    pub health: u32,
}

impl World {
    /// Sets the difficulty of a region, or makes it as usual again. What is
    /// there already keeps its health.
    pub fn set_trial(&mut self, region: usize, trial: Option<Trial>) {
        self.trials.retain(|(it, _)| *it != region);
        let usual = Trial {
            harm: 100,
            health: 100,
        };
        let trial = trial.filter(|trial| *trial != usual);
        self.trials.extend(trial.map(|trial| (region, trial)));
    }

    fn trial_at(&self, at: Position) -> Option<Trial> {
        let mut trials = self.trials.iter();
        let (_, trial) = trials
            .find(|(region, _)| self.regions.get(*region).is_some_and(|it| it.contains(at)))?;
        Some(*trial)
    }

    pub(crate) fn is_on_side_of_players(&self, id: CreatureId) -> bool {
        let leader = self.creature(self.leader(id));
        leader.is_some_and(|it| it.player().is_some())
    }

    /// Changes what someone is about to suffer from a monster or from the
    /// place itself.
    ///
    /// The part of the health that agony takes is the same on every
    /// difficulty (correction of August 2026).
    pub(crate) fn try_harder(
        &self,
        id: CreatureId,
        parts: &mut Hurt,
        by: Option<CreatureId>,
        origin: Origin,
    ) {
        if self.trials.is_empty() || origin == Origin::Script || !self.is_on_side_of_players(id) {
            return;
        }
        let here = self.creature(id).map(Creature::position);
        let Some(trial) = here.and_then(|here| self.trial_at(here)) else {
            return;
        };
        if by.is_some_and(|by| self.is_on_side_of_players(by)) {
            return;
        }
        for (element, amount) in parts {
            // Mana that nobody drains may come from the player itself.
            let is_spared = match element {
                Element::Healing | Element::Agony => true,
                Element::ManaDrain => by.is_none(),
                _ => false,
            };
            if !is_spared {
                *amount = scale(*amount, trial.harm);
            }
        }
    }

    /// Gives a monster that is about to appear the health of its difficulty.
    pub(crate) fn toughen(&self, creature: &mut Creature) {
        if self.trials.is_empty()
            || creature
                .master
                .is_some_and(|master| self.is_on_side_of_players(master))
        {
            return;
        }
        if let Some(trial) = self.trial_at(creature.position()) {
            let (health, most) = (creature.health(), creature.max_health());
            creature.set_max_health(scale(most, trial.health));
            creature.gain_health(scale(health, trial.health).saturating_sub(health));
        }
    }
}

/// So many hundredths of an amount, to the nearest.
pub(crate) fn scale(amount: u32, percent: u32) -> u32 {
    let whole = u64::from(amount) * u64::from(percent);
    u32::try_from((whole + 50) / 100).unwrap_or(u32::MAX)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn no_difficulty_is_too_much() {
        assert_eq!(scale(5, 50), 3);
        assert_eq!(scale(101, 100), 101);
        assert_eq!(scale(u32::MAX, 327_770), u32::MAX);
    }
}
