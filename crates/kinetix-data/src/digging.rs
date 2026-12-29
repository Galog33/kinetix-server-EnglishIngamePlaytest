// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What ropes and shovels work on.

use rustc_hash::{FxHashMap, FxHashSet};
use serde::{Deserialize, de::IgnoredAny};

/// The achievement something counts for and how many times it takes.
pub type Goal = Option<(u16, u32)>;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Pile {
    pub into: u16,
    pub goal: Goal,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Found {
    Item(u16),
    Monster(Box<str>),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Find {
    pub what: Found,
    /// How often it comes, compared to the others.
    pub parts: u32,
    pub goal: Goal,
}

/// Sand with something under it, which the map marks.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Hollow {
    pub action_id: u16,
    /// In a hundred.
    pub chance: u32,
    pub into: u16,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Sand {
    /// How often something is found, in a hundred.
    pub chance: u32,
    /// Seconds a square rests after that.
    pub rest: u32,
    pub finds: Vec<Find>,
    pub hollow: Option<Hollow>,
}

#[derive(Clone, Debug, Default)]
pub struct Digging {
    pub rope_spots: FxHashSet<u16>,
    pub holes: FxHashSet<u16>,
    pub piles: FxHashMap<u16, Pile>,
    pub sands: FxHashMap<u16, Sand>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Raw {
    #[serde(default)]
    rope_spots: Vec<u16>,
    #[serde(default)]
    holes: Vec<u16>,
    #[serde(default)]
    pile: Vec<RawPile>,
    #[serde(default)]
    sand: Vec<RawSand>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPile {
    id: u16,
    #[serde(rename = "name")]
    _name: Option<IgnoredAny>,
    into: u16,
    achievement: Option<u16>,
    times: Option<u32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawSand {
    id: u16,
    #[serde(rename = "name")]
    _name: Option<IgnoredAny>,
    chance: u32,
    rest: u32,
    #[serde(default)]
    finds: Vec<RawFind>,
    hollow: Option<RawHollow>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawFind {
    item: Option<u16>,
    monster: Option<Box<str>>,
    #[serde(rename = "name")]
    _name: Option<IgnoredAny>,
    parts: u32,
    achievement: Option<u16>,
    times: Option<u32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawHollow {
    action_id: u16,
    chance: u32,
    into: u16,
}

impl RawSand {
    fn check(self) -> Result<Sand, String> {
        let finds = self.finds.into_iter().map(RawFind::check);
        let hollow = self.hollow.map(|hollow| {
            Ok::<_, String>(Hollow {
                action_id: hollow.action_id,
                chance: chance(hollow.chance)?,
                into: hollow.into,
            })
        });
        Ok(Sand {
            chance: chance(self.chance)?,
            rest: self.rest,
            finds: finds.collect::<Result<_, _>>()?,
            hollow: hollow.transpose()?,
        })
    }
}

impl RawFind {
    fn check(self) -> Result<Find, String> {
        let what = match (self.item, self.monster) {
            (Some(item), None) => Found::Item(item),
            (None, Some(monster)) => Found::Monster(monster),
            _ => return Err("a find is an item or a monster".to_owned()),
        };
        Ok(Find {
            what,
            parts: self.parts,
            goal: goal(self.achievement, self.times)?,
        })
    }
}

impl Digging {
    /// # Errors
    /// Fails on malformed TOML and on what cannot be understood.
    pub fn read(text: &str) -> Result<Self, String> {
        let raw: Raw = toml::from_str(text).map_err(|error| error.to_string())?;
        let mut all = Self::default();
        for id in raw.rope_spots {
            once(all.rope_spots.insert(id), "rope spot", id)?;
        }
        for id in raw.holes {
            once(all.holes.insert(id), "hole", id)?;
        }
        for raw in raw.pile {
            let goal = goal(raw.achievement, raw.times);
            let pile = Pile {
                into: raw.into,
                goal: goal.map_err(|reason| format!("pile {}: {reason}", raw.id))?,
            };
            let before = all.piles.insert(raw.id, pile);
            once(before.is_none(), "pile", raw.id)?;
        }
        for raw in raw.sand {
            let id = raw.id;
            let sand = raw
                .check()
                .map_err(|reason| format!("sand {id}: {reason}"))?;
            once(all.sands.insert(id, sand).is_none(), "sand", id)?;
        }
        Ok(all)
    }

    /// Every type named by the list.
    pub fn types(&self) -> impl Iterator<Item = u16> + '_ {
        let marked = self.rope_spots.iter().chain(&self.holes).copied();
        let piles = self.piles.iter().flat_map(|(&id, pile)| [id, pile.into]);
        let sands = self.sands.iter().flat_map(|(&id, sand)| {
            let finds = sand.finds.iter().filter_map(|find| match find.what {
                Found::Item(type_id) => Some(type_id),
                Found::Monster(_) => None,
            });
            let hollow = sand.hollow.map(|hollow| hollow.into);
            finds.chain(hollow).chain([id])
        });
        marked.chain(piles).chain(sands)
    }
}

fn once(is_new: bool, what: &str, id: u16) -> Result<(), String> {
    if is_new {
        Ok(())
    } else {
        Err(format!("{what} {id} is there twice"))
    }
}

fn chance(chance: u32) -> Result<u32, String> {
    if chance > 100 {
        return Err(format!("{chance} in a hundred"));
    }
    Ok(chance)
}

/// One without the other would do nothing without a word.
pub(crate) fn goal(achievement: Option<u16>, times: Option<u32>) -> Result<Goal, String> {
    match (achievement, times) {
        (None, None) => Ok(None),
        (Some(achievement), Some(times)) => Ok(Some((achievement, times))),
        _ => Err("achievement and times go together".to_owned()),
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used, clippy::indexing_slicing)]
mod tests {
    use super::*;

    #[test]
    fn the_list_of_the_server_is_read() {
        let all = Digging::read(include_str!("../../../data/items/digging.toml")).unwrap();
        assert_eq!((all.rope_spots.len(), all.holes.len()), (13, 46));
        assert_eq!((all.piles.len(), all.piles[&606].into), (5, 607));
        assert_eq!(all.piles[&606].goal, Some((134, 500)));
        let sand = &all.sands[&231];
        assert_eq!((sand.chance, sand.rest), (6, 3600));
        assert_eq!(sand.finds[0].what, Found::Item(3042));
        assert_eq!(sand.finds[1].what, Found::Monster("Scarab".into()));
        assert_eq!(sand.hollow.unwrap().into, 615);
        // What a shovel opens can be left by rope.
        assert!(
            all.piles
                .values()
                .all(|pile| all.holes.contains(&pile.into))
        );
    }

    #[test]
    fn mistakes_are_told() {
        for list in [
            "hole = [1]",
            "holes = [70000]",
            "holes = [1, 1]",
            "rope_spots = ['a']",
            "pile = [{ id = 1 }]",
            "pile = [{ id = 1, into = 2, achievement = 3 }]",
            "pile = [{ id = 1, in = 2, into = 2 }]",
            "sand = [{ id = 1, chance = 101, rest = 1 }]",
            "sand = [{ id = 1, chance = -1, rest = 1 }]",
            "sand = [{ id = 1, chance = 1, rest = 1 }, { id = 1, chance = 1, rest = 1 }]",
            "sand = [{ id = 1, chance = 1, rest = 1, finds = [{ parts = 1 }] }]",
            "sand = [{ id = 1, chance = 1, rest = 1, finds = [{ item = 1, monster = 'Rat', parts = 1 }] }]",
            "sand = [{ id = 1, chance = 1, rest = 1, hollow = { action_id = 1, chance = 101, into = 2 } }]",
        ] {
            assert!(Digging::read(list).is_err(), "{list}");
        }
    }
}
