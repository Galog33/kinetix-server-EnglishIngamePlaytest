// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Anniversary Calendar: what each day of the month gives.

use kinetix_core::Day;
use serde::Deserialize;

/// The client has names for no more days.
pub const MOST_DAYS: usize = 40;

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct CalendarRules {
    pub first: Day,
    /// The day at whose server save all of it is over.
    pub until: Day,
    /// Each reward waits for this many days.
    pub claim_days: u8,
    /// What each reward taken adds to the experience, in a hundred.
    pub experience: u8,
    pub most_experience: u8,
    /// How long the favors last, in minutes of fighting.
    pub favor_minutes: u16,
    pub present: u16,
    pub mount: Option<MountPrize>,
    pub days: Vec<Vec<Gift>>,
}

/// The mount of who took enough rewards.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct MountPrize {
    pub claims: u8,
    pub from: Day,
    #[serde(rename = "kind")]
    pub kinds: Vec<MountKind>,
}

#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct MountKind {
    pub name: String,
    pub achievement: String,
    /// The mount of each color.
    pub colors: std::collections::BTreeMap<String, u16>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Gift {
    pub kind: GiftKind,
    /// How many, or tenths of a hundredth for the ones that last.
    pub amount: u32,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum GiftKind {
    BountyPoints,
    CosmeticTokens,
    PreyWildcards,
    HuntingPoints,
    Presents,
    // These last for some time.
    Loot,
    BountyExperience,
    WeaponExperience,
    Bestiary,
    Onslaught,
    Ruse,
    Momentum,
    Transcendence,
    Amplification,
}

impl GiftKind {
    #[must_use]
    pub fn lasts(self) -> bool {
        !matches!(
            self,
            Self::BountyPoints
                | Self::CosmeticTokens
                | Self::PreyWildcards
                | Self::HuntingPoints
                | Self::Presents
        )
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawRules {
    first_day: Day,
    until: Day,
    claim_days: u8,
    experience: u8,
    most_experience: u8,
    favor_minutes: u16,
    present: u16,
    mount: Option<MountPrize>,
    #[serde(default)]
    day: Vec<RawDay>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawDay {
    bounty_points: Option<u32>,
    cosmetic_tokens: Option<u32>,
    prey_wildcards: Option<u32>,
    hunting_points: Option<u32>,
    presents: Option<u32>,
    loot: Option<f64>,
    bounty_experience: Option<f64>,
    weapon_experience: Option<f64>,
    bestiary: Option<f64>,
    onslaught: Option<f64>,
    ruse: Option<f64>,
    momentum: Option<f64>,
    transcendence: Option<f64>,
    amplification: Option<f64>,
}

impl RawDay {
    fn read(&self) -> Result<Vec<Gift>, &'static str> {
        const MOST: u32 = 100_000;
        let given = [
            (GiftKind::BountyPoints, self.bounty_points),
            (GiftKind::CosmeticTokens, self.cosmetic_tokens),
            (GiftKind::PreyWildcards, self.prey_wildcards),
            (GiftKind::HuntingPoints, self.hunting_points),
            (GiftKind::Presents, self.presents),
        ];
        // Tenths are what the client shows.
        #[allow(clippy::cast_possible_truncation, clippy::cast_sign_loss)]
        let tenths = |percent: Option<f64>| percent.map(|it| (it * 10.0).round() as u32);
        let lasting = [
            (GiftKind::Loot, self.loot),
            (GiftKind::BountyExperience, self.bounty_experience),
            (GiftKind::WeaponExperience, self.weapon_experience),
            (GiftKind::Bestiary, self.bestiary),
            (GiftKind::Onslaught, self.onslaught),
            (GiftKind::Ruse, self.ruse),
            (GiftKind::Momentum, self.momentum),
            (GiftKind::Transcendence, self.transcendence),
            (GiftKind::Amplification, self.amplification),
        ]
        .map(|(kind, percent)| (kind, tenths(percent)));
        let gifts = given.into_iter().chain(lasting);
        let gifts = gifts.filter_map(|(kind, amount)| {
            Some(Gift {
                kind,
                amount: amount?,
            })
        });
        let gifts: Vec<_> = gifts.collect();
        if gifts.is_empty() {
            return Err("it has to give something");
        }
        if gifts.iter().any(|gift| !(1..=MOST).contains(&gift.amount)) {
            return Err("it gives nothing, or too much, of something");
        }
        Ok(gifts)
    }
}

impl CalendarRules {
    /// # Errors
    /// Fails with what is wrong in the text.
    pub fn read(text: &str) -> Result<Self, String> {
        let raw: RawRules = toml::from_str(text).map_err(|error| error.to_string())?;
        if raw.day.len() > MOST_DAYS {
            return Err(format!("the client shows up to {MOST_DAYS} days"));
        }
        if raw.first_day >= raw.until {
            return Err("until has to be after first_day".into());
        }
        if raw.claim_days == 0 || raw.favor_minutes == 0 {
            return Err("claim_days and favor_minutes need at least 1".into());
        }
        if raw.favor_minutes > 24 * 60 {
            return Err("favor_minutes goes up to a day".into());
        }
        let days = (1..).zip(&raw.day).map(|(number, day)| {
            let gifts = day.read();
            gifts.map_err(|reason| format!("day {number}: {reason}"))
        });
        Ok(Self {
            first: raw.first_day,
            until: raw.until,
            claim_days: raw.claim_days,
            experience: raw.experience,
            most_experience: raw.most_experience,
            favor_minutes: raw.favor_minutes,
            present: raw.present,
            mount: raw.mount,
            days: days.collect::<Result<_, _>>()?,
        })
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str =
        include_str!("../../../data/systems/anniversary-calendar/anniversary-calendar.toml");

    #[test]
    fn the_file_of_the_server_is_read() {
        let rules = CalendarRules::read(REAL).unwrap();
        assert_eq!(rules.days.len(), 38);
        assert_eq!(rules.days[37].len(), 9);
        let ruse = Gift {
            kind: GiftKind::Ruse,
            amount: 35,
        };
        assert_eq!(rules.days[27], [ruse]);
        assert!(ruse.kind.lasts() && !GiftKind::Presents.lasts());
        let mount = rules.mount.unwrap();
        assert_eq!((mount.claims, mount.kinds.len()), (30, 2));
        assert_eq!(mount.kinds[0].colors["red"], 237);
    }

    #[test]
    fn mistakes_are_told_with_their_day() {
        for (wrong, reason) in [
            ("[[day]]", "day 39: it has to give something"),
            ("[[day]]\nloot = -5", "day 39"),
            ("[[day]]\nloot = nan", "day 39"),
            ("[[day]]\ngold = 5", "gold"),
            (&*"[[day]]\nloot = 1\n".repeat(3), "40 days"),
        ] {
            let told = CalendarRules::read(&format!("{REAL}\n{wrong}")).unwrap_err();
            assert!(told.contains(reason), "{told}");
        }
        let never = REAL.replace("until = \"2027-01-15\"", "until = \"2026-01-15\"");
        assert!(CalendarRules::read(&never).unwrap_err().contains("until"));
    }
}
