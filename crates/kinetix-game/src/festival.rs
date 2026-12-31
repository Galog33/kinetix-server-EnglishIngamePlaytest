// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year: which ones take place now, and what they change
//! for everyone.

use kinetix_core::{Day, Moment};
use kinetix_data::festivals::{Changes, Festival};

use crate::{CreatureId, GameEvent, World, agenda::Due};

/// Experience in hundredths of the usual, given by a script until it ends it.
#[derive(Clone, Debug)]
pub struct Bounty {
    pub name: Box<str>,
    pub percent: u16,
    /// Only for players with premium.
    pub premium: bool,
    /// Numbers of the monsters in the bestiary; none for all monsters.
    pub races: Box<[u16]>,
}

const LOOK_EVERY_MS: u64 = 60_000;

impl World {
    /// When the server save of a day is, in Unix time. The hour is the one on
    /// the clocks, also where they change along the year.
    pub(crate) fn save_of(&self, day: Day) -> u64 {
        let save = Moment::of(self.last_server_save());
        day.at(save.hour, save.minute, 0).unix()
    }

    /// Whether an event of the year takes place now.
    #[must_use]
    pub fn has_festival(&self, name: &str) -> bool {
        self.festivals_now().any(|it| &*it.name == name)
    }

    /// The events that take place now.
    pub fn festivals_now(&self) -> impl Iterator<Item = &Festival> {
        let now = Moment::of(self.unix_time());
        let day = Moment::of(self.last_server_save()).date;
        self.festivals.iter().filter(move |it| it.is_on(now, day))
    }

    /// When an event that takes place now began and when it ends, in Unix time.
    /// One with hours is told by those of today.
    pub(crate) fn span_of(&self, event: &Festival) -> Option<(u64, u64)> {
        let now = Moment::of(self.unix_time());
        if let Some([start, end]) = event.hours {
            // Midnight at the end of a day is the start of the next one.
            let end = match end {
                (24, _) => now.date.plus(1).at(0, 0, 0),
                (hour, minute) => now.date.at(hour, minute, 0),
            };
            return Some((now.date.at(start.0, start.1, 0).unix(), end.unix()));
        }
        let day = Moment::of(self.last_server_save()).date;
        let mut days = event.days.iter();
        let &(first, last) = days.find(|&&(first, last)| first <= day && day < last)?;
        Some((self.save_of(first), self.save_of(last)))
    }

    /// Begins to follow the events of the year.
    pub fn open_festivals(&mut self) {
        if !self.festivals.is_empty() {
            self.renew_festivals();
            self.schedule(self.now + LOOK_EVERY_MS, Due::Festivals);
        }
    }

    pub(crate) fn festival_clock(&mut self) {
        self.schedule(self.now + LOOK_EVERY_MS, Due::Festivals);
        self.renew_festivals();
    }

    /// Puts the changes of the events that take place now to work.
    pub fn renew_festivals(&mut self) {
        let changes: Vec<_> = self.festivals_now().map(|it| it.changes).collect();
        let changes = Changes::together(&changes);
        if changes != self.festivity {
            self.celebrate(changes);
            self.emit(GameEvent::FestivalsChanged);
        }
    }

    #[must_use]
    pub fn festivity(&self) -> Changes {
        self.festivity
    }

    /// Changes what is different today. Monsters already on their way back
    /// keep the time they had.
    pub fn celebrate(&mut self, changes: Changes) {
        let before = std::mem::replace(&mut self.festivity, changes);
        if before.experience != changes.experience {
            self.tell_experience();
        }
    }

    /// More experience for what the world did, on top of the events of the
    /// year. Another one with the same name takes its place.
    pub fn grant_bounty(&mut self, bounty: Bounty) {
        self.bounties.retain(|it| it.name != bounty.name);
        self.bounties.push(bounty);
        self.tell_experience();
    }

    /// False if there was none with that name.
    pub fn end_bounty(&mut self, name: &str) -> bool {
        let before = self.bounties.len();
        self.bounties.retain(|it| &*it.name != name);
        let ended = self.bounties.len() != before;
        if ended {
            self.tell_experience();
        }
        ended
    }

    /// How many times the usual a player learns today, whatever it kills.
    #[must_use]
    pub fn feast(&self, id: CreatureId) -> f64 {
        self.feast_with(id, |it| it.races.is_empty())
    }

    /// The same for a monster of a race, with the bounties on it too.
    pub(crate) fn feast_for(&self, id: CreatureId, race: u16) -> f64 {
        self.feast_with(id, |it| it.races.is_empty() || it.races.contains(&race))
    }

    fn feast_with(&self, id: CreatureId, counts: impl Fn(&Bounty) -> bool) -> f64 {
        let today = f64::from(self.festivity.experience) / 100.0;
        if self.bounties.is_empty() {
            return today;
        }
        let premium = self.is_premium(id);
        let given = self.bounties.iter();
        let given = given.filter(|it| (premium || !it.premium) && counts(it));
        // Each one is added to the others.
        let all = given.fold(today, |rate, it| rate + f64::from(it.percent) / 100.0 - 1.0);
        all.max(0.0)
    }

    fn tell_experience(&mut self) {
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            self.tell_once(GameEvent::StatsChanged { id });
        }
    }
}
