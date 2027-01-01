// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How players may have an area of the map for themselves, as the owner of the
//! server wants.

use serde::Deserialize;

use crate::zones::{Zone, ZoneKind};

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct InstanceRules {
    hunt: Limits,
    boss: Limits,
    #[serde(default)]
    pub time: Time,
    #[serde(default)]
    pub prices: Prices,
    #[serde(default)]
    pub waits: Waits,
    #[serde(default, rename = "area")]
    areas: Vec<AreaLimits>,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
struct Limits {
    maximum: u32,
    #[serde(default)]
    quests: bool,
    /// How many blessings one needs to go in.
    #[serde(default)]
    blessings: u8,
    /// Percent less loot.
    #[serde(default)]
    loot_loss: u8,
}

#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
struct AreaLimits {
    name: Box<str>,
    maximum: Option<u32>,
    quests: Option<bool>,
    blessings: Option<u8>,
    loot_loss: Option<u8>,
}

/// The time a character has each day in copies of hunts.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields, default)]
pub struct Time {
    pub free_minutes: u16,
    pub premium_minutes: u16,
    /// Percent less experience in the second half of it.
    pub experience_loss: u8,
}

impl Default for Time {
    fn default() -> Self {
        Self {
            free_minutes: 120,
            premium_minutes: 180,
            experience_loss: 30,
        }
    }
}

/// Gold for each level of who buys, for the first purchase of a day, the
/// second and so on: as many are allowed as there are prices.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields, default)]
pub struct Prices {
    /// All the time of the day back.
    pub hours: Vec<u32>,
    /// No less experience in the rest of the second half.
    pub experience: Vec<u32>,
}

impl Default for Prices {
    fn default() -> Self {
        Self {
            hours: vec![10_000, 15_000],
            experience: vec![7_500, 10_000],
        }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields, default)]
pub struct Waits {
    /// Until one who left may go in again.
    pub again_seconds: u16,
    /// Until one may go in another copy of the same area.
    pub other_copy_seconds: u16,
    /// How long an empty copy stays open, and the place of who left the game.
    pub kept_minutes: u16,
    /// How long one stays in the copy of a party it does not belong to.
    pub stranger_seconds: u16,
    /// Steps from the edge of the hunt where one may go in.
    pub steps_from_edge: u8,
}

impl Default for Waits {
    fn default() -> Self {
        Self {
            again_seconds: 10,
            other_copy_seconds: 120,
            kept_minutes: 10,
            stranger_seconds: 60,
            steps_from_edge: 5,
        }
    }
}

impl InstanceRules {
    /// # Errors
    /// Fails with what is wrong in the text.
    pub fn read(text: &str) -> Result<Self, String> {
        let rules: Self = toml::from_str(text).map_err(|error| error.to_string())?;
        let mut names: Vec<_> = rules
            .areas
            .iter()
            .map(|it| it.name.to_lowercase())
            .collect();
        names.sort_unstable();
        if let Some([name, _]) = names.array_windows().find(|[one, next]| one == next) {
            return Err(format!("area {name:?} is there more than once"));
        }
        let own = rules.areas.iter().filter_map(|it| it.loot_loss);
        let mut losses = own.chain([
            rules.hunt.loot_loss,
            rules.boss.loot_loss,
            rules.time.experience_loss,
        ]);
        if losses.any(|percent| percent > 100) {
            return Err("nothing can be more than 100 percent less".to_owned());
        }
        Ok(rules)
    }

    /// How many copies of an area may be open at once, if there is a limit.
    #[must_use]
    pub fn most_open(&self, zone: &Zone) -> Option<usize> {
        let own = self.own(zone).and_then(|own| own.maximum);
        let most = own.unwrap_or(self.common(zone).maximum);
        usize::try_from(most).ok().filter(|&most| most > 0)
    }

    /// Whether quests can be done in the copies of an area.
    #[must_use]
    pub fn has_quests(&self, zone: &Zone) -> bool {
        let own = self.own(zone).and_then(|own| own.quests);
        own.unwrap_or(self.common(zone).quests)
    }

    /// How many blessings one needs to go in a copy of an area.
    #[must_use]
    pub fn blessings(&self, zone: &Zone) -> u8 {
        let own = self.own(zone).and_then(|own| own.blessings);
        own.unwrap_or(self.common(zone).blessings)
    }

    /// How many blessings hunts ask for, where nothing else is said.
    #[must_use]
    pub fn hunt_blessings(&self) -> u8 {
        self.hunt.blessings
    }

    /// Percent less loot in hunts, where nothing else is said.
    #[must_use]
    pub fn hunt_loot_loss(&self) -> u8 {
        self.hunt.loot_loss
    }

    /// Percent less loot in the copies of an area.
    #[must_use]
    pub fn loot_loss(&self, zone: &Zone) -> u8 {
        let own = self.own(zone).and_then(|own| own.loot_loss);
        own.unwrap_or(self.common(zone).loot_loss)
    }

    fn own(&self, zone: &Zone) -> Option<&AreaLimits> {
        let mut areas = self.areas.iter();
        areas.find(|it| it.name.eq_ignore_ascii_case(&zone.name))
    }

    fn common(&self, zone: &Zone) -> &Limits {
        match zone.kind {
            ZoneKind::Boss => &self.boss,
            ZoneKind::Common | ZoneKind::Hunt => &self.hunt,
        }
    }

    /// Names of the areas with rules of their own.
    pub fn areas(&self) -> impl Iterator<Item = &str> {
        self.areas.iter().map(|it| &*it.name)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn an_area_follows_its_own_limit_or_that_of_its_kind() {
        let text = "hunt.maximum = 5\nboss.maximum = 0\n[[area]]\nname = \"Rats\"\nmaximum = 9";
        let rules = InstanceRules::read(text).unwrap();
        let zone = |name: &str, kind| Zone {
            number: 1,
            name: name.into(),
            kind,
        };
        assert_eq!(rules.most_open(&zone("Cyclops", ZoneKind::Hunt)), Some(5));
        assert_eq!(rules.most_open(&zone("rats", ZoneKind::Hunt)), Some(9));
        assert_eq!(rules.most_open(&zone("Ferumbras", ZoneKind::Boss)), None);
        assert!(!rules.has_quests(&zone("rats", ZoneKind::Hunt)));
        let more = format!("{text}\nquests = true");
        let more = InstanceRules::read(&more).unwrap();
        assert!(more.has_quests(&zone("Rats", ZoneKind::Hunt)));
        assert!(!more.has_quests(&zone("Cyclops", ZoneKind::Hunt)));
        let twice = format!("{text}\n[[area]]\nname = \"rats\"\nmaximum = 1");
        assert!(InstanceRules::read(&twice).unwrap_err().contains("rats"));
        let more = format!("{text}\nloot_loss = 101");
        assert!(InstanceRules::read(&more).unwrap_err().contains("100"));
        assert!(InstanceRules::read("hunt.maximum = -1\nboss.maximum = 1").is_err());
    }

    #[test]
    fn the_file_of_the_server_is_valid() {
        let text = include_str!("../../../data/systems/instances/instances.toml");
        let rules = InstanceRules::read(text).unwrap();
        // What it says is what is there without it.
        assert_eq!(rules.time, Time::default());
        assert_eq!(rules.prices, Prices::default());
        assert_eq!(rules.waits, Waits::default());
    }
}
