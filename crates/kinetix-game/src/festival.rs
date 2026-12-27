// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year: which ones take place now, and what they change
//! for everyone.

use kinetix_core::{Day, Moment};
use kinetix_data::festivals::Changes;

use crate::{GameEvent, World, agenda::Due};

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
    pub fn festivals_now(&self) -> impl Iterator<Item = &kinetix_data::festivals::Festival> {
        let now = Moment::of(self.unix_time());
        let day = Moment::of(self.last_server_save()).date;
        self.festivals.iter().filter(move |it| it.is_on(now, day))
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

    /// What everyone learns, in hundredths of the usual, on top of the events
    /// of the year. Scripts change it.
    pub fn set_extra_experience(&mut self, percent: u16) {
        let extra = Some(percent).filter(|&percent| percent != 100);
        if std::mem::replace(&mut self.extra_experience, extra) != extra {
            self.tell_experience();
        }
    }

    /// How much more everyone learns today.
    #[must_use]
    pub fn feast(&self) -> f64 {
        let extra = self.extra_experience.unwrap_or(100);
        f64::from(self.festivity.experience) * f64::from(extra) / 10_000.0
    }

    fn tell_experience(&mut self) {
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            self.tell_once(GameEvent::StatsChanged { id });
        }
    }
}
