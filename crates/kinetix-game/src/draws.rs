// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Which creatures may be drawn: for tasks, as a prey and for the day.
//! Nobody should be sent after one that cannot be found.

use std::collections::BTreeSet;

use kinetix_data::draws::Draw;

use crate::World;

/// Races that may be drawn for each thing.
#[derive(Debug)]
pub(crate) struct Drawable([BTreeSet<u16>; Draw::ALL.len()]);

impl World {
    /// Whether a creature may be drawn for something.
    #[must_use]
    pub fn may_draw(&self, draw: Draw, race: u16) -> bool {
        match &self.drawable {
            Some(Drawable(races)) => races
                .get(draw as usize)
                .is_some_and(|races| races.contains(&race)),
            // Before the monsters took their places.
            None => self.is_free_to_draw(draw, race),
        }
    }

    /// What a kind of monster tells of itself.
    fn is_free_to_draw(&self, draw: Draw, race: u16) -> bool {
        self.beast(race)
            .is_some_and(|kind| draw != Draw::Prey || kind.preyable)
    }

    /// Finds out which creatures may be drawn, now that the monsters are in
    /// their places. Returns the names in the rules that are of no creature of
    /// the bestiary.
    pub fn settle_draws(&mut self) -> Vec<String> {
        let rules = std::sync::Arc::clone(&self.draw_rules);
        let born: BTreeSet<u16> = self.birthplaces().map(|(race, ..)| race).collect();
        // A world without monsters has none to leave the others out for.
        let checks_map = rules.only_born_on_the_map && !born.is_empty();
        let mut unknown = BTreeSet::new();
        let mut race_of = |name: &str| {
            let kind = self.monster_kind(name);
            let race = kind.and_then(|kind| Some(kind.beast.as_ref()?.race));
            if race.is_none() {
                unknown.insert(name.to_owned());
            }
            race
        };
        let races = Draw::ALL.map(|draw| {
            let never: BTreeSet<_> = rules.never(draw).filter_map(&mut race_of).collect();
            let always = rules.always(draw).filter_map(&mut race_of);
            let mut races: BTreeSet<_> = self
                .beasts()
                .map(|(beast, _)| beast.race)
                .filter(|race| !checks_map || born.contains(race))
                .filter(|&race| self.is_free_to_draw(draw, race))
                .collect();
            races.extend(always);
            races.retain(|race| !never.contains(race));
            races
        });
        self.drawable = Some(Drawable(races));
        unknown.into_iter().collect()
    }
}
