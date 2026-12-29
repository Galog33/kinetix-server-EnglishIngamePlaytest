// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Which creatures may be drawn, as their file tells.

use serde::Deserialize;

/// What creatures are drawn for.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Draw {
    Tasks,
    Prey,
    CreatureOfTheDay,
}

impl Draw {
    pub const ALL: [Self; 3] = [Self::Tasks, Self::Prey, Self::CreatureOfTheDay];
}

/// Creatures by name.
#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields, default)]
pub struct Named {
    pub never: Vec<Box<str>>,
    /// Those drawn even though the map has none.
    pub always: Vec<Box<str>>,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields, default)]
pub struct DrawRules {
    /// Leaves out whatever is not born on the map.
    pub only_born_on_the_map: bool,
    pub everywhere: Named,
    pub tasks: Named,
    pub prey: Named,
    pub creature_of_the_day: Named,
}

impl DrawRules {
    /// # Errors
    /// Tells what is wrong with the file.
    pub fn read(text: &str) -> Result<Self, String> {
        let rules: Self = toml::from_str(text).map_err(|error| error.to_string())?;
        for draw in Draw::ALL {
            for name in rules.never(draw) {
                if rules.always(draw).any(|it| it.eq_ignore_ascii_case(name)) {
                    return Err(format!("{name:?} is both in 'never' and in 'always'"));
                }
            }
        }
        Ok(rules)
    }

    #[must_use]
    pub fn of(&self, draw: Draw) -> &Named {
        match draw {
            Draw::Tasks => &self.tasks,
            Draw::Prey => &self.prey,
            Draw::CreatureOfTheDay => &self.creature_of_the_day,
        }
    }

    pub fn never(&self, draw: Draw) -> impl Iterator<Item = &str> {
        let own = &self.of(draw).never;
        self.everywhere.never.iter().chain(own).map(|it| &**it)
    }

    pub fn always(&self, draw: Draw) -> impl Iterator<Item = &str> {
        let own = &self.of(draw).always;
        self.everywhere.always.iter().chain(own).map(|it| &**it)
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str = include_str!("../../../data/systems/creature-draws/creature-draws.toml");

    #[test]
    fn the_file_of_the_server_is_understood() {
        let rules = DrawRules::read(REAL).unwrap();
        assert!(rules.only_born_on_the_map);
        for draw in Draw::ALL {
            assert!(rules.never(draw).any(|it| it == "Muglex Clan Footman"));
        }
    }

    #[test]
    fn mistakes_are_told() {
        for text in [
            "[prey]\nnevr = []",
            "[monsters]\nnever = []",
            "[everywhere]\nnever = [\"Rat\"]\n[tasks]\nalways = [\"rat\"]",
        ] {
            assert!(DrawRules::read(text).is_err(), "{text}");
        }
    }
}
