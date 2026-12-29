// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What can be eaten and drunk.

use std::sync::Arc;

use rustc_hash::FxHashMap;
use serde::{Deserialize, de::IgnoredAny};

use crate::{
    digging::{Goal, goal},
    gear::{FightSkill, Vocations},
};

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Food {
    /// For how long it keeps someone fed.
    pub seconds: u32,
    /// The sound of eating it.
    pub says: Box<str>,
}

/// What a potion adds to skills for a while.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Boost {
    /// In the order of the skills of a player.
    pub skills: [i16; 7],
    pub magic: i16,
    pub seconds: u32,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Potion {
    pub level: u32,
    pub vocations: Vocations,
    /// Least and most of what it gives back.
    pub health: Option<(u32, u32)>,
    pub mana: Option<(u32, u32)>,
    pub cures_poison: bool,
    /// Seconds of magic shield; zero for none.
    pub shield: u32,
    pub boost: Option<Boost>,
    /// It turns into one of these.
    pub becomes: Vec<u16>,
    /// What is left of it; zero for nothing.
    pub flask: u16,
    pub says: Box<str>,
    pub effect: u16,
    /// The achievement it counts for and how many times it takes.
    pub achievement: Goal,
}

impl Potion {
    /// Whether it does something at once, and so may be given to others.
    #[must_use]
    pub fn heals(&self) -> bool {
        self.health.is_some() || self.mana.is_some() || self.cures_poison
    }

    #[must_use]
    pub fn restores(&self) -> bool {
        self.health.is_some() || self.mana.is_some()
    }

    /// Why someone may not use it.
    #[must_use]
    pub fn restriction(&self) -> String {
        // The vocations in the order the texts of the game have them.
        const NAMES: [(u8, &str); 5] = [
            (1, "sorcerers"),
            (2, "druids"),
            (4, "knights"),
            (3, "paladins"),
            (9, "monks"),
        ];
        let names: Vec<_> = NAMES
            .iter()
            .filter(|(number, _)| self.vocations.allow(*number))
            .map(|&(_, name)| name)
            .collect();
        let who = match names.as_slice() {
            _ if self.vocations == Vocations::default() => "players".to_owned(),
            [first @ .., before, last] => {
                let first: String = first.iter().map(|name| format!("{name}, ")).collect();
                format!("{first}{before} and {last}")
            }
            names => names.concat(),
        };
        let level = match self.level {
            0 => String::new(),
            level => format!(" of level {level} or above"),
        };
        let what = if self.heals() { "fluid" } else { "potion" };
        format!("Only {who}{level} may drink this {what}.")
    }
}

#[derive(Clone, Debug, Default)]
pub struct Provisions {
    pub foods: FxHashMap<u16, Food>,
    pub potions: FxHashMap<u16, Arc<Potion>>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawFoods {
    food: Vec<RawFood>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawFood {
    id: u16,
    #[serde(rename = "name")]
    _name: Option<IgnoredAny>,
    seconds: u32,
    says: Box<str>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPotions {
    potion: Vec<RawPotion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPotion {
    id: u16,
    #[serde(rename = "name")]
    _name: Option<IgnoredAny>,
    #[serde(default)]
    level: u32,
    #[serde(default)]
    vocations: Vec<String>,
    health: Option<(u32, u32)>,
    mana: Option<(u32, u32)>,
    cures: Option<Cure>,
    #[serde(default)]
    shield: u32,
    skills: Option<RawSkills>,
    seconds: Option<u32>,
    #[serde(default)]
    becomes: Vec<u16>,
    #[serde(default)]
    flask: u16,
    says: Option<Box<str>>,
    effect: Option<u16>,
    achievement: Option<u16>,
    times: Option<u32>,
}

#[derive(Deserialize)]
#[serde(rename_all = "lowercase")]
enum Cure {
    Poison,
}

#[derive(Default, Deserialize)]
#[serde(deny_unknown_fields, default)]
struct RawSkills {
    magic: i16,
    fist: i16,
    club: i16,
    sword: i16,
    axe: i16,
    distance: i16,
    shielding: i16,
    fishing: i16,
}

impl Provisions {
    /// # Errors
    /// Fails on malformed TOML and on a food that cannot be understood.
    pub fn read_foods(&mut self, text: &str) -> Result<(), String> {
        let raw: RawFoods = toml::from_str(text).map_err(|error| error.to_string())?;
        for raw in raw.food {
            let food = Food {
                seconds: raw.seconds,
                says: raw.says,
            };
            if self.foods.insert(raw.id, food).is_some() {
                return Err(format!("food {} is there twice", raw.id));
            }
        }
        Ok(())
    }

    /// # Errors
    /// Fails on malformed TOML and on a potion that cannot be understood.
    pub fn read_potions(&mut self, text: &str) -> Result<(), String> {
        let raw: RawPotions = toml::from_str(text).map_err(|error| error.to_string())?;
        for raw in raw.potion {
            let id = raw.id;
            let potion = raw
                .check()
                .map_err(|reason| format!("potion {id}: {reason}"))?;
            if self.potions.insert(id, Arc::new(potion)).is_some() {
                return Err(format!("potion {id} is there twice"));
            }
        }
        Ok(())
    }

    /// Every type named by the lists.
    pub fn types(&self) -> impl Iterator<Item = u16> + '_ {
        let left = self.potions.values().flat_map(|potion| {
            let flask = Some(potion.flask).filter(|&flask| flask != 0);
            potion.becomes.iter().copied().chain(flask)
        });
        let used = self.foods.keys().chain(self.potions.keys());
        used.copied().chain(left)
    }
}

impl RawPotion {
    fn check(self) -> Result<Potion, String> {
        const DRUNK: &str = "Aaaah...";
        const BLUE: u16 = 13;
        let mut vocations = Vocations::default();
        for name in &self.vocations {
            let named = Vocations::parse(name)?;
            for (base, promoted) in [(1, 5), (2, 6), (3, 7), (4, 8), (9, 10)] {
                if named.allow(base) || named.allow(promoted) {
                    vocations.add(base);
                    vocations.add(promoted);
                }
            }
        }
        let boost = match (self.skills, self.seconds) {
            (None, None) => None,
            (Some(skills), Some(seconds)) => Some(skills.boost(seconds)),
            _ => return Err("skills and seconds go together".to_owned()),
        };
        let potion = Potion {
            level: self.level,
            vocations,
            health: self.health.map(range).transpose()?,
            mana: self.mana.map(range).transpose()?,
            cures_poison: matches!(self.cures, Some(Cure::Poison)),
            shield: self.shield,
            boost,
            becomes: self.becomes,
            flask: self.flask,
            says: self.says.unwrap_or_else(|| DRUNK.into()),
            effect: self.effect.unwrap_or(BLUE),
            achievement: goal(self.achievement, self.times)?,
        };
        let lasts = potion.shield != 0 || potion.boost.is_some();
        if !potion.heals() && !lasts && potion.becomes.is_empty() {
            return Err("it does nothing".to_owned());
        }
        Ok(potion)
    }
}

fn range((least, most): (u32, u32)) -> Result<(u32, u32), String> {
    if least > most {
        return Err(format!("not an amount: [{least}, {most}]"));
    }
    Ok((least, most))
}

impl RawSkills {
    fn boost(&self, seconds: u32) -> Boost {
        let mut boost = Boost {
            magic: self.magic,
            seconds,
            ..Boost::default()
        };
        for (skill, points) in [
            (FightSkill::Fist, self.fist),
            (FightSkill::Club, self.club),
            (FightSkill::Sword, self.sword),
            (FightSkill::Axe, self.axe),
            (FightSkill::Distance, self.distance),
            (FightSkill::Shielding, self.shielding),
            (FightSkill::Fishing, self.fishing),
        ] {
            if let Some(place) = boost.skills.get_mut(skill as usize) {
                *place = points;
            }
        }
        boost
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used, clippy::indexing_slicing)]
mod tests {
    use super::*;

    const FOODS: &str = include_str!("../../../data/items/foods.toml");
    const POTIONS: &str = include_str!("../../../data/items/potions.toml");

    fn all() -> Provisions {
        let mut all = Provisions::default();
        all.read_foods(FOODS).unwrap();
        all.read_potions(POTIONS).unwrap();
        all
    }

    #[test]
    fn the_lists_of_the_server_are_read() {
        let all = all();
        assert_eq!(all.foods[&3582].seconds, 360);
        assert_eq!(&*all.foods[&3582].says, "Chomp.");
        // More could never be eaten.
        assert!(all.foods.values().all(|food| food.seconds < 1200));
        let great = &all.potions[&238];
        assert_eq!(
            (great.level, great.mana, great.flask),
            (80, Some((150, 250)), 284)
        );
        assert!((0..=10).all(|vocation| great.vocations.allow(vocation)));
        let berserk = all.potions[&7439].boost.unwrap();
        assert_eq!(
            (berserk.skills, berserk.seconds),
            ([0, 5, 5, 5, 0, -10, 0], 600)
        );
        assert_eq!(all.potions[&6558].becomes, [236, 237]);
        assert!(all.types().any(|type_id| type_id == 283));
    }

    #[test]
    fn a_potion_tells_who_may_drink_it() {
        let all = all();
        let tells = |id: u16| all.potions[&id].restriction();
        let texts = [
            (
                236,
                "Only knights, paladins and monks of level 50 or above may drink this fluid.",
            ),
            (
                237,
                "Only players of level 50 or above may drink this fluid.",
            ),
            (
                53162,
                "Only sorcerers, druids, paladins and monks of level 100 or above may drink this fluid.",
            ),
            (
                239,
                "Only knights of level 80 or above may drink this fluid.",
            ),
            (7440, "Only sorcerers and druids may drink this potion."),
            (
                35563,
                "Only sorcerers and druids of level 14 or above may drink this potion.",
            ),
        ];
        for (id, text) in texts {
            assert_eq!(tells(id), text);
        }
    }

    #[test]
    fn mistakes_are_told() {
        for potion in [
            "",
            "health = [5, 1]",
            "health = [-5, 1]",
            "health = 5",
            "heath = [5, 5]",
            "mana = [5, 5], vocations = ['wizard']",
            "mana = [5, 5], cures = 'hunger'",
            "skills = { sword = 5 }",
            "skills = { swords = 5 }, seconds = 1",
            "mana = [5, 5], seconds = 1",
            "mana = [5, 5], achievement = 7",
        ] {
            let list = format!("potion = [{{ id = 1, {potion} }}]");
            assert!(Provisions::default().read_potions(&list).is_err(), "{list}");
        }
        for list in [
            "potion = [{ id = 99999, mana = [5, 5] }]",
            "potion = [{ id = 1, mana = [5, 5] }, { id = 1, mana = [5, 5] }]",
        ] {
            assert!(Provisions::default().read_potions(list).is_err(), "{list}");
        }
        for list in [
            "food = [{ id = 1, seconds = 1, says = 'a' }, { id = 1, seconds = 1, says = 'a' }]",
            "food = [{ id = 1, seconds = -1, says = 'a' }]",
        ] {
            assert!(Provisions::default().read_foods(list).is_err(), "{list}");
        }
    }
}
