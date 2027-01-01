// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the owner of the server changes about the rules of the world, in
//! settings.toml. Left alone, it is as in the official game.

use serde::Deserialize;

#[derive(Clone, Debug, PartialEq, Deserialize)]
#[serde(default, rename_all = "camelCase")]
pub struct WorldRules {
    /// The town where who has no vocation comes into the world for the first
    /// time. Empty leaves it to the website.
    pub starting_town: Box<str>,
    /// Below it nobody attacks or is attacked by players.
    /// ASSUMED(15.40): 8, as in the published manual.
    pub protection_level: u32,
    /// Unjustified kills that lead to a red skull. Twice as many lead to a
    /// black one.
    pub day_kills_to_red_skull: u16,
    pub week_kills_to_red_skull: u16,
    pub month_kills_to_red_skull: u16,
    /// Most items in the boxes of the depot together.
    /// ASSUMED(15.40): 2,000 and 15,000, the same as in Canary.
    pub free_depot_limit: u32,
    pub premium_depot_limit: u32,
    /// How many times faster monsters return, except bosses.
    pub rate_spawn: f64,
    /// What premium accounts get more, in percent. The official game gives
    /// them none of it.
    pub premium_bonus_exp: u16,
    pub premium_bonus_loot: u16,
    pub premium_bonus_skill: u16,
}

impl Default for WorldRules {
    fn default() -> Self {
        Self {
            starting_town: "Newhaven".into(),
            protection_level: 8,
            day_kills_to_red_skull: 3,
            week_kills_to_red_skull: 5,
            month_kills_to_red_skull: 10,
            free_depot_limit: 2_000,
            premium_depot_limit: 15_000,
            rate_spawn: 1.0,
            premium_bonus_exp: 0,
            premium_bonus_loot: 0,
            premium_bonus_skill: 0,
        }
    }
}

impl WorldRules {
    /// Takes them from among the other settings.
    ///
    /// # Errors
    /// Fails with what is wrong in the text, or with a value that makes no
    /// sense.
    pub fn read(text: &str) -> Result<Self, String> {
        /// A faster return than this would only fill the world.
        const FASTEST: f64 = 100.0;
        let rules: Self = toml::from_str(text).map_err(|error| error.to_string())?;
        if rules.red_skull().iter().any(|&(_, kills)| kills == 0) {
            return Err("the kills to a red skull go from 1".into());
        }
        if !(0.01..=FASTEST).contains(&rules.rate_spawn) {
            return Err(format!("'rateSpawn' goes from 0.01 to {FASTEST}"));
        }
        Ok(rules)
    }

    /// In how many days, and how many unjustified kills.
    #[must_use]
    pub fn red_skull(&self) -> [(u64, u32); 3] {
        [
            (1, self.day_kills_to_red_skull.into()),
            (7, self.week_kills_to_red_skull.into()),
            (30, self.month_kills_to_red_skull.into()),
        ]
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn what_comes_with_the_server_is_as_in_the_official_game() {
        const REAL: &str = include_str!("../../../data/settings.toml");
        assert_eq!(WorldRules::read(REAL), Ok(WorldRules::default()));
        assert_eq!(WorldRules::read(""), Ok(WorldRules::default()));
    }

    #[test]
    fn the_owner_changes_them_within_reason() {
        let rules =
            WorldRules::read("rateSpawn = 2\nweekKillsToRedSkull = 8\npremiumBonusExp = 10");
        let expected = WorldRules {
            rate_spawn: 2.0,
            week_kills_to_red_skull: 8,
            premium_bonus_exp: 10,
            ..WorldRules::default()
        };
        assert_eq!(rules, Ok(expected));
        for wrong in [
            "dayKillsToRedSkull = 0",
            "rateSpawn = 0",
            "rateSpawn = nan",
            "rateSpawn = 101",
            "protectionLevel = -1",
            "freeDepotLimit = 'a'",
            "startingTown = 33",
            "premiumBonusLoot = -5",
        ] {
            assert!(WorldRules::read(wrong).is_err(), "{wrong}");
        }
    }
}
