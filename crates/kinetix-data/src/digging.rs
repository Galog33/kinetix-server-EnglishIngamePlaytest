// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What ropes and shovels work on.

use rustc_hash::{FxHashMap, FxHashSet};

use crate::tag::{ListError, Values, number, only, text, visit};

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

impl Digging {
    /// # Errors
    /// Fails on malformed XML and on what cannot be understood.
    pub fn read(text: &str) -> Result<Self, ListError> {
        let mut all = Self::default();
        let names = ["ropespot", "hole", "pile", "sand", "find", "hollow"];
        visit(text, &names, |name, values| all.add(name, values))?;
        Ok(all)
    }

    fn add(&mut self, name: &str, values: &Values) -> Result<(), String> {
        let id = || number(values, "id");
        let is_new = match name {
            "ropespot" => {
                only(values, &["id", "name"])?;
                self.rope_spots.insert(id()?)
            }
            "hole" => {
                only(values, &["id", "name"])?;
                self.holes.insert(id()?)
            }
            "pile" => {
                only(values, &["id", "name", "into", "achievement", "times"])?;
                let pile = Pile {
                    into: number(values, "into")?,
                    goal: goal(values)?,
                };
                self.piles.insert(id()?, pile).is_none()
            }
            "sand" => {
                only(values, &["id", "name", "chance", "rest"])?;
                let sand = Sand {
                    chance: chance(values)?,
                    rest: number(values, "rest")?,
                    ..Sand::default()
                };
                self.sands.insert(id()?, sand).is_none()
            }
            "find" => {
                let known = [
                    "sand",
                    "item",
                    "monster",
                    "name",
                    "parts",
                    "achievement",
                    "times",
                ];
                only(values, &known)?;
                let what = match (values.get("item"), values.get("monster")) {
                    (Some(_), None) => Found::Item(number(values, "item")?),
                    (None, Some(_)) => Found::Monster(self::text(values, "monster")?.into()),
                    _ => return Err("a find is an item or a monster".to_owned()),
                };
                let find = Find {
                    what,
                    parts: number(values, "parts")?,
                    goal: goal(values)?,
                };
                self.sand_of(values)?.finds.push(find);
                true
            }
            _ => {
                only(values, &["sand", "action_id", "chance", "into"])?;
                let hollow = Hollow {
                    action_id: number(values, "action_id")?,
                    chance: chance(values)?,
                    into: number(values, "into")?,
                };
                self.sand_of(values)?.hollow.replace(hollow).is_none()
            }
        };
        if is_new {
            Ok(())
        } else {
            Err(format!("this {name} is there twice"))
        }
    }

    fn sand_of(&mut self, values: &Values) -> Result<&mut Sand, String> {
        let id = number(values, "sand")?;
        let sand = self.sands.get_mut(&id);
        sand.ok_or_else(|| format!("there is no sand {id} before this"))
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

fn chance(values: &Values) -> Result<u32, String> {
    match number(values, "chance")? {
        chance @ 0..=100 => Ok(chance),
        chance => Err(format!("{chance} in a hundred")),
    }
}

fn goal(values: &Values) -> Result<Goal, String> {
    if !values.contains_key("achievement") {
        return Ok(None);
    }
    Ok(Some((
        number(values, "achievement")?,
        number(values, "times")?,
    )))
}

#[cfg(test)]
#[allow(clippy::unwrap_used, clippy::indexing_slicing)]
mod tests {
    use super::*;

    #[test]
    fn the_list_of_the_server_is_read() {
        let all = Digging::read(include_str!("../../../data/items/digging.xml")).unwrap();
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
        for tag in [
            r#"<hole/>"#,
            r#"<hole id="70000"/>"#,
            r#"<hole id="1"/><hole id="1"/>"#,
            r#"<ropespot id="1" in="2"/>"#,
            r#"<pile id="1"/>"#,
            r#"<sand id="1" chance="101" rest="1"/>"#,
            r#"<sand id="1" chance="-1" rest="1"/>"#,
            r#"<find sand="1" item="2" parts="1"/>"#,
            r#"<sand id="1" chance="1" rest="1"/><find sand="1" parts="1"/>"#,
            r#"<sand id="1" chance="1" rest="1"/><find sand="1" item="1" monster="Rat" parts="1"/>"#,
        ] {
            assert!(Digging::read(tag).is_err(), "{tag}");
        }
    }
}
