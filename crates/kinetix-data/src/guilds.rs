// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What it takes to found and run a guild, as the owner of the server wants.

use serde::Deserialize;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct GuildRules {
    /// Whether they are founded and changed in the game.
    pub enabled: bool,
    pub applications: bool,
    pub wars: bool,
    pub minimum_level: u32,
    /// In gold.
    pub cost: u64,
    pub premium: bool,
    pub one_office_per_account: bool,
    pub vice_leaders: u8,
    pub days_to_form: u16,
    pub days_to_recover: u16,
    /// Zero for no limit.
    pub maximum_members: u32,
    pub application_days: u16,
    /// Whether leaders say what it takes to get a rank by itself.
    pub automatic_promotion: bool,
    pub events: bool,
    pub war: WarRules,
    pub event: EventRules,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct EventRules {
    /// Of a guild, at the same time.
    pub maximum: u8,
    /// How long before it begins an event may be announced.
    pub days_ahead: u16,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct WarRules {
    pub maximum: u8,
    pub minimum_days: u16,
    pub maximum_days: u16,
    pub minimum_kills: u32,
    pub maximum_kills: u32,
    /// Of each side, in gold.
    pub maximum_fee: u64,
    pub cost: u64,
    pub answer_days: u16,
    pub kills_of_same_victim: u32,
}

impl GuildRules {
    /// # Errors
    /// Fails with what is wrong in the text.
    pub fn read(text: &str) -> Result<Self, String> {
        const LONGEST: u16 = 365;
        const MOST_VICE_LEADERS: u8 = 50;
        const MOST_GOLD: u64 = 1_000_000_000_000;
        let rules: Self = toml::from_str(text).map_err(|error| error.to_string())?;
        let war = &rules.war;
        for (name, days) in [
            ("days_to_form", rules.days_to_form),
            ("days_to_recover", rules.days_to_recover),
            ("application_days", rules.application_days),
            ("war.answer_days", war.answer_days),
            ("event.days_ahead", rules.event.days_ahead),
        ] {
            if days == 0 || days > LONGEST {
                return Err(format!("{name} goes from 1 to {LONGEST}"));
            }
        }
        for (name, gold) in [
            ("cost", rules.cost),
            ("war.cost", war.cost),
            ("war.maximum_fee", war.maximum_fee),
        ] {
            if gold > MOST_GOLD {
                return Err(format!("{name} goes up to {MOST_GOLD}"));
            }
        }
        if rules.vice_leaders > MOST_VICE_LEADERS {
            return Err(format!("vice_leaders goes up to {MOST_VICE_LEADERS}"));
        }
        // Or no guild could ever have its leader and vice leaders.
        if rules.maximum_members != 0 && rules.maximum_members <= rules.vice_leaders.into() {
            return Err("maximum_members is 0 or more than vice_leaders".into());
        }
        if war.maximum == 0 {
            return Err("war.maximum is at least 1: wars = false turns them off".into());
        }
        if rules.event.maximum == 0 {
            return Err("event.maximum is at least 1: events = false turns them off".into());
        }
        if war.minimum_days == 0
            || war.maximum_days < war.minimum_days
            || war.maximum_days > LONGEST
        {
            return Err(format!(
                "a war lasts from war.minimum_days, at least 1, to war.maximum_days, up to {LONGEST}"
            ));
        }
        if war.minimum_kills == 0 || war.maximum_kills < war.minimum_kills {
            return Err(
                "a war goes from war.minimum_kills, at least 1, to war.maximum_kills".into(),
            );
        }
        if war.kills_of_same_victim == 0 {
            return Err("war.kills_of_same_victim is at least 1".into());
        }
        Ok(rules)
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str = include_str!("../../../data/systems/guilds/guilds.toml");

    #[test]
    fn the_file_of_the_server_has_the_official_numbers() {
        let official = GuildRules {
            enabled: true,
            applications: true,
            wars: true,
            minimum_level: 0,
            cost: 0,
            premium: true,
            one_office_per_account: true,
            vice_leaders: 4,
            days_to_form: 3,
            days_to_recover: 14,
            maximum_members: 0,
            application_days: 30,
            automatic_promotion: true,
            events: true,
            war: WarRules {
                maximum: 5,
                minimum_days: 7,
                maximum_days: 180,
                minimum_kills: 10,
                maximum_kills: 1000,
                maximum_fee: 2_000_000_000,
                cost: 1000,
                answer_days: 7,
                kills_of_same_victim: 5,
            },
            event: EventRules {
                maximum: 20,
                days_ahead: 180,
            },
        };
        assert_eq!(GuildRules::read(REAL).unwrap(), official);
    }

    #[test]
    fn mistakes_are_told() {
        for (from, to) in [
            ("enabled = true", "enabled = 1"),
            ("enabled = true", "enable = true"),
            ("vice_leaders = 4", "vice_leaders = 51"),
            ("vice_leaders = 4", "vice_leaders = -1"),
            ("days_to_form = 3", "days_to_form = 0"),
            ("days_to_recover = 14", "days_to_recover = 366"),
            ("maximum_members = 0", "maximum_members = 4"),
            ("application_days = 30", "application_days = 0"),
            ("maximum = 5", "maximum = 0"),
            ("maximum = 20", "maximum = 0"),
            ("days_ahead = 180", "days_ahead = 0"),
            ("minimum_days = 7", "minimum_days = 181"),
            ("minimum_days = 7", "minimum_days = 0"),
            ("maximum_days = 180", "maximum_days = 366"),
            ("minimum_kills = 10", "minimum_kills = 0"),
            ("maximum_kills = 1000", "maximum_kills = 9"),
            ("2_000_000_000", "2_000_000_000_000"),
            ("answer_days = 7", "answer_days = 0"),
            ("kills_of_same_victim = 5", "kills_of_same_victim = 0"),
        ] {
            assert!(REAL.contains(from), "{from}");
            let wrong = REAL.replacen(from, to, 1);
            assert!(GuildRules::read(&wrong).is_err(), "{to}");
        }
    }
}
