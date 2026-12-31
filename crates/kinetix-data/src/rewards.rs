// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The daily reward: what each day gives and what its streak does.

use serde::Deserialize;

/// The client draws this many days.
pub const DAYS: usize = 7;

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct RewardRules {
    pub most_jokers: u8,
    pub shrine_distance: u16,
    pub shrine_minutes: u16,
    /// In a hundred, for each day of the streak.
    pub double_mastery: Vec<u8>,
    pub resting: Resting,
    /// As many as [`DAYS`], or none if there are no rewards.
    pub days: Vec<Reward>,
}

/// What premium accounts get back in a resting area.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Resting {
    pub stamina_minutes: u16,
    pub bonus_stamina_minutes: u16,
    pub soul: bool,
}

/// What a day gives to free accounts and to premium ones.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Reward {
    pub kind: RewardKind,
    pub amount: [u8; 2],
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RewardKind {
    CosmeticTokens,
    PreyWildcards,
    Item(u16),
    /// More experience, in a hundred, for some minutes.
    Experience {
        minutes: u8,
    },
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawRules {
    most_jokers: u8,
    shrine_distance: u16,
    shrine_minutes: u16,
    double_mastery: Vec<u8>,
    resting: Resting,
    #[serde(default)]
    day: Vec<RawDay>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawDay {
    cosmetic_tokens: Option<[u8; 2]>,
    prey_wildcards: Option<[u8; 2]>,
    item: Option<u16>,
    amount: Option<[u8; 2]>,
    experience: Option<[u8; 2]>,
    minutes: Option<u8>,
}

impl RawDay {
    fn read(self) -> Result<Reward, &'static str> {
        let item = match (self.item, self.amount) {
            (Some(item), Some(amount)) => Some((RewardKind::Item(item), amount)),
            (None, None) => None,
            _ => return Err("an item goes with its amount"),
        };
        let experience = match (self.experience, self.minutes) {
            (Some(amount), Some(minutes)) if minutes > 0 => {
                Some((RewardKind::Experience { minutes }, amount))
            }
            (None, None) => None,
            _ => return Err("experience goes with its minutes"),
        };
        let tokens = self
            .cosmetic_tokens
            .map(|amount| (RewardKind::CosmeticTokens, amount));
        let cards = self
            .prey_wildcards
            .map(|amount| (RewardKind::PreyWildcards, amount));
        let mut given = [tokens, cards, item, experience].into_iter().flatten();
        match (given.next(), given.next()) {
            (Some((_, amount)), None) if amount.contains(&0) => Err("it cannot give nothing"),
            (Some((kind, amount)), None) => Ok(Reward { kind, amount }),
            _ => Err("it has to give one thing"),
        }
    }
}

impl RewardRules {
    /// # Errors
    /// Fails with what is wrong in the text.
    pub fn read(text: &str) -> Result<Self, String> {
        let raw: RawRules = toml::from_str(text).map_err(|error| error.to_string())?;
        if ![0, DAYS].contains(&raw.day.len()) {
            let found = raw.day.len();
            return Err(format!("there must be {DAYS} days, and there are {found}"));
        }
        if raw.double_mastery.len() > 100 || raw.double_mastery.iter().any(|&it| it > 100) {
            return Err("double_mastery has up to 100 chances, from 0 to 100".into());
        }
        let resting = raw.resting;
        if resting.stamina_minutes == 0 || resting.bonus_stamina_minutes == 0 {
            return Err("resting: stamina needs at least a minute".into());
        }
        let days = (1..).zip(raw.day).map(|(number, day)| {
            day.read()
                .map_err(|reason| format!("day {number}: {reason}"))
        });
        Ok(Self {
            most_jokers: raw.most_jokers,
            shrine_distance: raw.shrine_distance,
            shrine_minutes: raw.shrine_minutes,
            double_mastery: raw.double_mastery,
            resting,
            days: days.collect::<Result<_, _>>()?,
        })
    }

    /// The chance, in a hundred, that a streak of so many days gives.
    #[must_use]
    pub fn mastery_chance(&self, streak: u32) -> u8 {
        let day = usize::try_from(streak).unwrap_or(usize::MAX);
        let last = day.min(self.double_mastery.len());
        let chance = last.checked_sub(1).map(|day| self.double_mastery.get(day));
        chance.flatten().copied().unwrap_or(0)
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str = include_str!("../../../data/systems/daily-reward/daily-reward.toml");

    #[test]
    fn the_file_of_the_server_is_read() {
        let rules = RewardRules::read(REAL).unwrap();
        assert_eq!(rules.days.len(), DAYS);
        let kind = RewardKind::Experience { minutes: 30 };
        let amount = [20, 50];
        assert_eq!(rules.days[6], Reward { kind, amount });
        let chances = [0, 1, 2, 7, 400].map(|streak| rules.mastery_chance(streak));
        assert_eq!(chances, [0, 0, 2, 7, 7]);
        assert_eq!(RewardRules::default().mastery_chance(3), 0);
    }

    #[test]
    fn mistakes_are_told() {
        let wrong = |from: &str, to: &str| {
            assert!(REAL.contains(from), "{from}");
            RewardRules::read(&REAL.replacen(from, to, 1)).unwrap_err()
        };
        let day = |to| wrong("cosmetic_tokens = [2, 4]", to);
        assert_eq!(day(""), "day 1: it has to give one thing");
        assert_eq!(
            day("cosmetic_tokens = [2, 0]"),
            "day 1: it cannot give nothing"
        );
        assert_eq!(day("item = 5"), "day 1: an item goes with its amount");
        assert!(day("cosmetic_token = [1, 1]").contains("unknown field"));
        assert!(day("cosmetic_tokens = [2, -4]").contains("line"));
        let extra = format!("{REAL}\n[[day]]\ncosmetic_tokens = [1, 1]\n");
        assert_eq!(
            RewardRules::read(&extra).unwrap_err(),
            "there must be 7 days, and there are 8"
        );
    }
}
