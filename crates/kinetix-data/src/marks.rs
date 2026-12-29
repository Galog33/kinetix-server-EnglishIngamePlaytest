// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the owner of a server adds to the map without the map editor: who may
//! go through each door, the numbers scripts know things by, what is written
//! on them and what lies about.

use kinetix_core::Position;
use serde::Deserialize;
use toml::{Table, Value};

use crate::quests::Numbers;

/// On doors of level, the number is the level plus this.
const FIRST_LEVEL: i64 = 1_000;

#[derive(Clone, Copy, Debug, Deserialize, PartialEq, Eq)]
#[serde(from = "(u16, u16, u8)")]
struct Place(Position);

impl From<(u16, u16, u8)> for Place {
    fn from((x, y, z): (u16, u16, u8)) -> Self {
        Self(Position::new(x, y, z))
    }
}

/// A number that things of the map carry.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Mark {
    pub id: u16,
    pub on: Marked,
    pub at: Vec<Position>,
}

/// Which thing of a place carries it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Marked {
    Door,
    Item(u16),
    /// The ground, and what lies highest of the loose things and of the rest.
    Place,
}

/// Something written, on what is there or on a book put there.
#[derive(Clone, Debug, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
struct RawText {
    item: u16,
    inside: Option<u16>,
    at: Place,
    text: Box<str>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Text {
    pub item: u16,
    /// The container of the map the book is put in.
    pub inside: Option<u16>,
    pub at: Position,
    pub text: Box<str>,
}

/// Everything to add to the map.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Marks {
    /// Many things may carry one of these.
    pub actions: Vec<Mark>,
    /// Each of these is of a single thing.
    pub uniques: Vec<Mark>,
    pub signs: Vec<Text>,
    pub books: Vec<Text>,
    /// Types of what is put on the ground, and where.
    pub items: Vec<(u16, Vec<Position>)>,
}

/// The files, as they were read.
#[derive(Clone, Copy, Debug, Default)]
pub struct Sources<'a> {
    pub doors: &'a str,
    pub marks: &'a str,
    pub texts: &'a str,
    pub items: &'a str,
}

fn positions(places: Vec<Place>) -> Vec<Position> {
    places.into_iter().map(|it| it.0).collect()
}

fn id(number: i64) -> Result<u16, String> {
    let id = u16::try_from(number).ok().filter(|&id| id != 0);
    id.ok_or_else(|| format!("{number} is not a number from 1 to 65535"))
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawDoors {
    #[serde(default)]
    levels: Table,
    #[serde(default)]
    keys: Table,
    #[serde(default)]
    quests: Table,
}

/// Doors of one kind, whose number comes from the name they are listed by.
fn doors(
    table: Table,
    number: impl Fn(&str) -> Result<i64, String>,
    into: &mut Vec<Mark>,
) -> Result<(), String> {
    for (name, places) in table {
        let mark = || {
            let places = Vec::<Place>::deserialize(Value::clone(&places));
            Ok(Mark {
                id: id(number(&name)?)?,
                on: Marked::Door,
                at: positions(places.map_err(|error| error.to_string())?),
            })
        };
        into.push(mark().map_err(|reason: String| format!("{name}: {reason}"))?);
    }
    Ok(())
}

fn whole(name: &str) -> Result<i64, String> {
    let number = name.parse().ok().filter(|number| *number > 0);
    number.ok_or_else(|| "it is not a number".into())
}

fn read_doors(text: &str, numbers: &Numbers) -> Result<Vec<Mark>, String> {
    let raw: RawDoors = toml::from_str(text).map_err(|error| error.to_string())?;
    let mut marks = Vec::new();
    let level = |name: &str| Ok(whole(name)?.saturating_add(FIRST_LEVEL));
    let quest = |name: &str| {
        numbers
            .get(name)
            .ok_or_else(|| "there is no such quest".into())
    };
    doors(raw.levels, level, &mut marks)?;
    doors(raw.keys, whole, &mut marks)?;
    doors(raw.quests, quest, &mut marks)?;
    Ok(marks)
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawMarks {
    #[serde(default)]
    actions: Vec<RawMark>,
    #[serde(default)]
    uniques: Vec<RawMark>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawMark {
    id: i64,
    item: Option<u16>,
    at: Vec<Place>,
}

impl RawMark {
    fn check(self) -> Result<Mark, String> {
        Ok(Mark {
            id: id(self.id)?,
            on: self.item.map_or(Marked::Place, Marked::Item),
            at: positions(self.at),
        })
    }
}

fn read_marks(text: &str) -> Result<[Vec<Mark>; 2], String> {
    let raw: RawMarks = toml::from_str(text).map_err(|error| error.to_string())?;
    let check = |list: Vec<RawMark>| {
        list.into_iter()
            .map(RawMark::check)
            .collect::<Result<Vec<_>, _>>()
    };
    let uniques = check(raw.uniques)?;
    let mut known = hashbrown::HashSet::new();
    for mark in &uniques {
        if mark.at.len() != 1 || !known.insert(mark.id) {
            return Err(format!("unique {} has to be of one thing alone", mark.id));
        }
    }
    Ok([check(raw.actions)?, uniques])
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawTexts {
    #[serde(default)]
    signs: Vec<RawText>,
    #[serde(default)]
    books: Vec<RawText>,
}

fn read_texts(text: &str) -> Result<[Vec<Text>; 2], String> {
    let raw: RawTexts = toml::from_str(text).map_err(|error| error.to_string())?;
    if raw.signs.iter().any(|sign| sign.inside.is_some()) {
        return Err("a sign is not inside anything".into());
    }
    let texts = |list: Vec<RawText>| {
        let texts = list.into_iter().map(|it| Text {
            item: it.item,
            inside: it.inside,
            at: it.at.0,
            text: it.text,
        });
        texts.collect()
    };
    Ok([texts(raw.signs), texts(raw.books)])
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawItems {
    #[serde(default)]
    items: Vec<RawItem>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawItem {
    item: u16,
    at: Vec<Place>,
}

fn read_items(text: &str) -> Result<Vec<(u16, Vec<Position>)>, String> {
    let raw: RawItems = toml::from_str(text).map_err(|error| error.to_string())?;
    let items = raw.items.into_iter();
    Ok(items.map(|it| (it.item, positions(it.at))).collect())
}

/// Reads what to add to the map, and tells what is wrong: a file with a
/// mistake adds nothing, and the others go on.
#[must_use]
pub fn read(sources: &Sources<'_>, numbers: &Numbers) -> (Marks, Vec<String>) {
    let (mut marks, mut wrong) = (Marks::default(), Vec::new());
    match read_doors(sources.doors, numbers) {
        Ok(doors) => marks.actions = doors,
        Err(reason) => wrong.push(format!("doors.toml: {reason}")),
    }
    match read_marks(sources.marks) {
        Ok([actions, uniques]) => {
            marks.actions.extend(actions);
            marks.uniques = uniques;
        }
        Err(reason) => wrong.push(format!("marks.toml: {reason}")),
    }
    match read_texts(sources.texts) {
        Ok([signs, books]) => (marks.signs, marks.books) = (signs, books),
        Err(reason) => wrong.push(format!("texts.toml: {reason}")),
    }
    match read_items(sources.items) {
        Ok(items) => marks.items = items,
        Err(reason) => wrong.push(format!("items.toml: {reason}")),
    }
    (marks, wrong)
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    fn numbers() -> Numbers {
        Numbers::read("[quests]\nRing = 500\nFar = 70000").unwrap()
    }

    fn doors(text: &str) -> (Vec<Mark>, Vec<String>) {
        let sources = Sources {
            doors: text,
            ..Sources::default()
        };
        let (marks, wrong) = read(&sources, &numbers());
        (marks.actions, wrong)
    }

    #[test]
    fn doors_are_listed_by_what_they_ask() {
        let (marks, wrong) = doors(
            "[levels]\n30 = [[1, 2, 7]]\n[keys]\n3001 = [[3, 4, 7]]\n[quests]\nRing = [[5, 6, 7]]",
        );
        assert!(wrong.is_empty(), "{wrong:?}");
        let ids: Vec<_> = marks.iter().map(|mark| mark.id).collect();
        assert_eq!(ids, [1_030, 3_001, 500]);
        assert_eq!(marks.last().unwrap().at, [Position::new(5, 6, 7)]);
    }

    #[test]
    fn a_mistake_leaves_its_file_out() {
        for text in [
            "[levels]\nten = [[1, 2, 7]]",
            "[levels]\n0 = [[1, 2, 7]]",
            "[levels]\n70000 = [[1, 2, 7]]",
            "[quests]\nRong = [[1, 2, 7]]",
            "[quests]\nFar = [[1, 2, 7]]",
            "[keys]\n5 = [[1, 2]]",
        ] {
            let (marks, wrong) = doors(text);
            assert!(marks.is_empty() && wrong.len() == 1, "{text}: {wrong:?}");
        }
    }

    #[test]
    fn a_unique_number_is_of_one_thing() {
        let read = |text| read_marks(text).map(|[_, uniques]| uniques.len());
        assert_eq!(read("uniques = [{ id = 1, at = [[1, 2, 7]] }]"), Ok(1));
        for text in [
            "uniques = [{ id = 1, at = [[1, 2, 7], [1, 3, 7]] }]",
            "uniques = [{ id = 1, at = [[1, 2, 7]] }, { id = 1, at = [[1, 3, 7]] }]",
            "uniques = [{ id = 0, at = [[1, 2, 7]] }]",
        ] {
            assert!(read(text).is_err(), "{text}");
        }
    }

    #[test]
    fn signs_are_read_where_they_stand() {
        let text = "[[signs]]\nitem = 2\nat = [1, 2, 7]\ntext = 'Hail'";
        let [signs, books] = read_texts(text).unwrap();
        assert!(books.is_empty());
        assert_eq!(&*signs.first().unwrap().text, "Hail");
        assert!(read_texts(&text.replace("at =", "inside = 3\nat =")).is_err());
    }
}
