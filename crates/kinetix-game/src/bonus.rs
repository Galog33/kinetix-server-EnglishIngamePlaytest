// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The list of what favors a player now and of what it has to wait for:
//! events of the year, concoctions and dishes. The boosts of experience are
//! not here, as every client already knows them.

use std::collections::BTreeMap;

use kinetix_core::Data;

use crate::{Creature, CreatureId, GameEvent, World};

/// Where the waits of scripts are, by name, as the moment each one ends.
const WAITS: &str = "exhaustion.";
/// Where it is kept what a wait is for, by the same name.
const SHOWN: &str = "shown-wait.";
/// Where it is kept how long a concoction works, by its item.
const LASTS: &str = "concoction-lasts.";

/// What a wait is for.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum WaitKind {
    Potion,
    Food,
}

impl WaitKind {
    #[must_use]
    pub fn named(name: &str) -> Option<Self> {
        Some(match name {
            "potion" => Self::Potion,
            "food" => Self::Food,
            _ => return None,
        })
    }

    fn name(self) -> &'static str {
        match self {
            Self::Potion => "potion",
            Self::Food => "food",
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum BonusKind {
    Event,
    /// A concoction at work.
    Potion,
    Wait(WaitKind),
}

/// One line of the list, in seconds.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Bonus<'a> {
    pub kind: BonusKind,
    pub name: &'a str,
    /// Zero for an event.
    pub item: u16,
    pub left: u32,
    /// How long all of it lasts; never less than what is left.
    pub whole: u32,
}

impl<'a> Bonus<'a> {
    fn new(kind: BonusKind, (item, name): (u16, &'a str), left: u64, whole: u64) -> Self {
        let small = |seconds: u64| u32::try_from(seconds).unwrap_or(u32::MAX);
        Self {
            kind,
            name,
            item,
            left: small(left),
            whole: small(whole.max(left)),
        }
    }
}

fn whole(data: Option<&Data>) -> u64 {
    let number = data.and_then(Data::whole);
    number.and_then(|it| u64::try_from(it).ok()).unwrap_or(0)
}

impl World {
    /// Remembers that a wait a script just started is for an item, so that the
    /// player may be shown it.
    pub fn show_wait(
        &mut self,
        id: CreatureId,
        name: &str,
        (kind, item): (WaitKind, u16),
        seconds: u32,
    ) {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        let shown = [
            ("item", Data::Whole(item.into())),
            ("kind", Data::Text(kind.name().into())),
            ("seconds", Data::Whole(seconds.into())),
        ];
        let shown: BTreeMap<_, _> = shown.map(|(key, it)| (key.to_owned(), it)).into();
        player
            .data
            .set(&format!("{SHOWN}{name}"), Some(Data::Map(shown)));
        self.tell_once(GameEvent::BonusesChanged { id });
    }

    /// Remembers how long a concoction just drunk works.
    pub fn show_concoction(&mut self, id: CreatureId, item: u16, seconds: u32) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.keep(&format!("{LASTS}{item}"), seconds);
            self.tell_once(GameEvent::BonusesChanged { id });
        }
    }

    /// Everything that favors a player now, and what it waits for.
    #[must_use]
    pub fn bonuses(&self, id: CreatureId) -> Vec<Bonus<'_>> {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return Vec::new();
        };
        let now = self.unix_time();
        let events = self.festivals_now().filter_map(|festival| {
            let (start, end) = self.span_of(festival)?;
            let left = end.checked_sub(now).filter(|&left| left > 0)?;
            let what = (0, &*festival.name);
            Some(Bonus::new(BonusKind::Event, what, left, end - start))
        });
        let mut found: Vec<_> = events.collect();
        for (item, left) in self.concoctions(id) {
            let lasts = whole(player.data.get(&format!("{LASTS}{item}")));
            let what = (item, self.types.name(item));
            if left > 0 {
                found.push(Bonus::new(BonusKind::Potion, what, left.into(), lasts));
            }
        }
        for name in player.data.names(SHOWN) {
            let wait = name.strip_prefix(SHOWN).unwrap_or_default();
            let ends = whole(player.data.get(&format!("{WAITS}{wait}")));
            let Some(left) = ends.checked_sub(now).filter(|&left| left > 0) else {
                continue;
            };
            let Some(Data::Map(shown)) = player.data.get(name) else {
                continue;
            };
            let kind = match shown.get("kind") {
                Some(Data::Text(kind)) => WaitKind::named(kind),
                _ => None,
            };
            let item = u16::try_from(whole(shown.get("item"))).ok();
            if let Some((kind, item)) = kind.zip(item) {
                let what = (item, self.types.name(item));
                let lasts = whole(shown.get("seconds"));
                // The clock of scripts may be a second ahead of this one.
                let left = left.min(lasts);
                found.push(Bonus::new(BonusKind::Wait(kind), what, left, lasts));
            }
        }
        // What is kept comes in no order.
        found.sort_by_key(|it| (it.kind, it.item));
        found
    }
}
