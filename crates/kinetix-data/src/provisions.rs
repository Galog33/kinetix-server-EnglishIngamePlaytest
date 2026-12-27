// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What can be eaten and drunk.

use std::sync::Arc;

use quick_xml::{Reader, events::Event};
use rustc_hash::FxHashMap;
use thiserror::Error;

use crate::{
    gear::{FightSkill, Vocations},
    tag::{Values, number, text, values},
};

#[derive(Debug, Error)]
#[error("invalid list at byte {position}: {reason}")]
pub struct ProvisionsError {
    position: u64,
    reason: String,
}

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
    pub achievement: Option<(u16, u32)>,
}

impl Potion {
    /// Whether it does something at once, and so may be given to others.
    #[must_use]
    pub fn heals(&self) -> bool {
        self.health.is_some() || self.mana.is_some() || self.cures_poison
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

impl Provisions {
    /// # Errors
    /// Fails on malformed XML and on a food that cannot be understood.
    pub fn read_foods(&mut self, text: &str) -> Result<(), ProvisionsError> {
        visit(text, "food", |id, values| {
            only(values, &["id", "name", "seconds", "says"])?;
            let food = Food {
                seconds: number(values, "seconds")?,
                says: self::text(values, "says")?.into(),
            };
            match self.foods.insert(id, food) {
                Some(_) => Err(format!("{id} is there twice")),
                None => Ok(()),
            }
        })
    }

    /// # Errors
    /// Fails on malformed XML and on a potion that cannot be understood.
    pub fn read_potions(&mut self, text: &str) -> Result<(), ProvisionsError> {
        visit(text, "potion", |id, values| {
            match self.potions.insert(id, Arc::new(potion(values)?)) {
                Some(_) => Err(format!("{id} is there twice")),
                None => Ok(()),
            }
        })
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

/// Shows every tag of a kind, with its id.
fn visit(
    text: &str,
    name: &str,
    mut show: impl FnMut(u16, &Values) -> Result<(), String>,
) -> Result<(), ProvisionsError> {
    let mut reader = Reader::from_str(text);
    loop {
        let event = reader.read_event().map_err(|error| ProvisionsError {
            position: reader.error_position(),
            reason: error.to_string(),
        })?;
        let tag = match &event {
            Event::Eof => return Ok(()),
            Event::Start(tag) | Event::Empty(tag) if tag.name().as_ref() == name => tag,
            _ => continue,
        };
        values(tag)
            .and_then(|values| show(number(&values, "id")?, &values))
            .map_err(|reason| ProvisionsError {
                position: reader.buffer_position(),
                reason,
            })?;
    }
}

/// A misspelled name would otherwise change nothing without a word.
fn only(values: &Values, known: &[&str]) -> Result<(), String> {
    match values.keys().find(|key| !known.contains(&key.as_str())) {
        Some(key) => Err(format!("nothing is known about {key:?}")),
        None => Ok(()),
    }
}

fn potion(values: &Values) -> Result<Potion, String> {
    const DRUNK: &str = "Aaaah...";
    const BLUE: u16 = 13;
    only(
        values,
        &[
            "id",
            "name",
            "level",
            "vocations",
            "health",
            "mana",
            "cures",
            "shield",
            "skills",
            "seconds",
            "becomes",
            "flask",
            "says",
            "effect",
            "achievement",
            "times",
        ],
    )?;
    let has = |key: &str| values.contains_key(key);
    let or_zero = |key| if has(key) { number(values, key) } else { Ok(0) };
    let range = |key| has(key).then(|| range(text(values, key)?)).transpose();
    let mut vocations = Vocations::default();
    if has("vocations") {
        let named = Vocations::parse(text(values, "vocations")?)?;
        for (base, promoted) in [(1, 5), (2, 6), (3, 7), (4, 8), (9, 10)] {
            if named.allow(base) || named.allow(promoted) {
                vocations.add(base);
                vocations.add(promoted);
            }
        }
    }
    let potion = Potion {
        level: or_zero("level")?,
        vocations,
        health: range("health")?,
        mana: range("mana")?,
        cures_poison: match values.get("cures").map(String::as_str) {
            None => false,
            Some("poison") => true,
            Some(other) => return Err(format!("nothing cures {other:?}")),
        },
        shield: or_zero("shield")?,
        boost: has("skills").then(|| boost(values)).transpose()?,
        becomes: match values.get("becomes") {
            None => Vec::new(),
            Some(list) => list
                .split(',')
                .map(|it| it.trim().parse().map_err(|_| format!("no item {it:?}")))
                .collect::<Result<_, _>>()?,
        },
        flask: number_or(values, "flask", 0)?,
        says: values.get("says").map_or(DRUNK, String::as_str).into(),
        effect: number_or(values, "effect", BLUE)?,
        achievement: has("achievement")
            .then(|| Ok::<_, String>((number(values, "achievement")?, number(values, "times")?)))
            .transpose()?,
    };
    if !potion.heals() && potion.shield == 0 && potion.boost.is_none() && potion.becomes.is_empty()
    {
        return Err("a potion that does nothing".to_owned());
    }
    Ok(potion)
}

fn number_or(values: &Values, key: &str, otherwise: u16) -> Result<u16, String> {
    if values.contains_key(key) {
        number(values, key)
    } else {
        Ok(otherwise)
    }
}

/// "150-250", or only "150".
fn range(text: &str) -> Result<(u32, u32), String> {
    let (least, most) = text.split_once('-').unwrap_or((text, text));
    match (least.trim().parse(), most.trim().parse()) {
        (Ok(least), Ok(most)) if least <= most => Ok((least, most)),
        _ => Err(format!("not an amount: {text:?}")),
    }
}

/// "sword 5, shielding -10".
fn boost(values: &Values) -> Result<Boost, String> {
    let mut boost = Boost {
        seconds: number(values, "seconds")?,
        ..Boost::default()
    };
    for part in text(values, "skills")?.split(',') {
        let invalid = || format!("not a skill and how much: {part:?}");
        let (name, points) = part.trim().split_once(' ').ok_or_else(invalid)?;
        let points = points.trim().parse().map_err(|_| invalid())?;
        let skill = match name {
            "magic" => {
                boost.magic = points;
                continue;
            }
            "fist" => FightSkill::Fist,
            "club" => FightSkill::Club,
            "sword" => FightSkill::Sword,
            "axe" => FightSkill::Axe,
            "distance" => FightSkill::Distance,
            "shielding" => FightSkill::Shielding,
            "fishing" => FightSkill::Fishing,
            _ => return Err(invalid()),
        };
        if let Some(place) = boost.skills.get_mut(skill as usize) {
            *place = points;
        }
    }
    Ok(boost)
}

#[cfg(test)]
#[allow(clippy::unwrap_used, clippy::indexing_slicing)]
mod tests {
    use super::*;

    const FOODS: &str = include_str!("../../../data/items/foods.xml");
    const POTIONS: &str = include_str!("../../../data/items/potions.xml");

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
        for tag in [
            r#"<potion id="1"/>"#,
            r#"<potion id="1" health="5-1"/>"#,
            r#"<potion id="1" health="-5"/>"#,
            r#"<potion id="1" heath="5"/>"#,
            r#"<potion id="1" mana="5" vocations="wizard"/>"#,
            r#"<potion id="1" skills="sword 5"/>"#,
            r#"<potion id="1" skills="swords 5" seconds="1"/>"#,
            r#"<potion id="1" mana="5" achievement="7"/>"#,
            r#"<potion id="99999" mana="5"/>"#,
            r#"<potion id="1" mana="5"/><potion id="1" mana="5"/>"#,
        ] {
            assert!(Provisions::default().read_potions(tag).is_err(), "{tag}");
        }
        let twice = r#"<food id="1" seconds="1" says="a"/><food id="1" seconds="1" says="a"/>"#;
        assert!(Provisions::default().read_foods(twice).is_err());
        assert!(
            Provisions::default()
                .read_foods(r#"<food id="1" seconds="-1" says="a"/>"#)
                .is_err()
        );
    }
}
