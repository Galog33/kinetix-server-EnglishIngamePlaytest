// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia: its areas, the parts of each one, what there is
//! to find in them and the rules of who discovers them.

use std::collections::{BTreeMap, btree_map::Entry};

use kinetix_core::Position;
use serde::Deserialize;

const RULES: &str = "map.toml";
const AREAS: &str = "areas.toml";
const POINTS: &str = "points.toml";
const PASSAGES: &str = "passages.toml";
const GROUND: &str = "ground.txt";

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Atlas {
    pub rules: AtlasRules,
    pub areas: BTreeMap<u16, Area>,
    pub parts: BTreeMap<u16, Part>,
    pub passages: Vec<Passage>,
    ground: Ground,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct AtlasRules {
    /// How many points finish a part, and how many each character gets.
    pub points_to_find: u8,
    pub points_placed: u8,
    pub find_range: u16,
    pub speed: SpeedRules,
    #[serde(default, rename = "message")]
    pub messages: Vec<Milestone>,
    pub respawn: RespawnRules,
    pub raids: NoticeRules,
}

/// What who discovered areas walks faster by.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct SpeedRules {
    pub first_area: u16,
    pub each_area: u16,
    pub most: u16,
}

/// Told to who has just discovered this many areas.
#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Milestone {
    pub areas: usize,
    pub text: Box<str>,
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RespawnRules {
    pub price: u64,
    /// In a hundred.
    pub other_area_chance: u32,
    pub donor_gold: u32,
    pub donor_achievement: Box<str>,
}

/// In minutes.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct NoticeRules {
    pub area_notice: u16,
    pub part_notice: u16,
    pub stays: u16,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Area {
    pub name: Box<str>,
    pub is_explorable: bool,
    pub achievement: Option<Box<str>>,
    /// The parts of it that can be discovered.
    pub to_discover: Vec<u16>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Part {
    pub name: Box<str>,
    pub area: u16,
    /// Whether echo raids may come there.
    pub has_echoes: bool,
    /// Where its points of interest may be. None if it cannot be discovered.
    pub points: Vec<Position>,
}

/// An entrance to other parts of the map.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Passage {
    pub place: Position,
    pub parts: Vec<u16>,
}

/// The part of the map of each tile, in runs along each row.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
struct Ground {
    first_row: u16,
    /// Where the runs of each row begin, and where those of the last end.
    rows: Vec<u32>,
    runs: Vec<Run>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Run {
    from: u16,
    to: u16,
    part: u16,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawAreas {
    area: Vec<RawArea>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawArea {
    id: u16,
    name: Box<str>,
    #[serde(default = "yes")]
    explorable: bool,
    achievement: Option<Box<str>>,
    #[serde(default)]
    parts: Vec<RawPart>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPart {
    id: u16,
    name: Box<str>,
    #[serde(default = "yes")]
    echoes: bool,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPassages {
    passages: Vec<Vec<u16>>,
}

fn yes() -> bool {
    true
}

fn parse<T: serde::de::DeserializeOwned>(name: &str, text: &str) -> Result<T, String> {
    toml::from_str(text).map_err(|error| format!("{name}: {error}"))
}

fn position(numbers: &[u16]) -> Option<Position> {
    let &[x, y, z] = numbers else { return None };
    let z = u8::try_from(z).ok()?;
    (z <= kinetix_core::MAX_FLOOR).then(|| Position::new(x, y, z))
}

impl Ground {
    fn read(text: &str) -> Result<Self, String> {
        let mut ground = Self::default();
        for (number, line) in (1..).zip(text.lines()) {
            let line = line.trim();
            if line.is_empty() || line.starts_with('#') {
                continue;
            }
            ground.add_row(line).ok_or_else(|| {
                format!(
                    "{GROUND}: line {number} is not like \"y: x width part, x width part\", from \
                     north to south and from west to east"
                )
            })?;
        }
        ground.end_row()?;
        Ok(ground)
    }

    fn end_row(&mut self) -> Result<(), String> {
        let end = u32::try_from(self.runs.len());
        self.rows
            .push(end.map_err(|_| format!("{GROUND}: too long"))?);
        Ok(())
    }

    fn add_row(&mut self, line: &str) -> Option<()> {
        let (row, runs) = line.split_once(':')?;
        let row: u16 = row.trim().parse().ok()?;
        if self.rows.is_empty() {
            self.first_row = row;
        }
        let index = usize::from(row.checked_sub(self.first_row)?);
        if index < self.rows.len() {
            return None;
        }
        // Rows left out have nothing.
        let begins = u32::try_from(self.runs.len()).ok()?;
        self.rows.resize(index + 1, begins);
        let mut west = 0;
        for run in runs.split(',') {
            let mut numbers = run.split_whitespace().map(str::parse::<u16>);
            let mut next = || numbers.next()?.ok();
            let (from, width, part) = (next()?, next()?, next()?);
            let to = from.checked_add(width)?;
            if from < west || width == 0 || numbers.next().is_some() {
                return None;
            }
            west = to;
            self.runs.push(Run { from, to, part });
        }
        Some(())
    }

    fn part_at(&self, x: u16, y: u16) -> Option<u16> {
        let row = usize::from(y.checked_sub(self.first_row)?);
        let from = usize::try_from(*self.rows.get(row)?).ok()?;
        let to = usize::try_from(*self.rows.get(row + 1)?).ok()?;
        let runs = self.runs.get(from..to)?;
        let after = runs.partition_point(|run| run.from <= x);
        let run = runs.get(after.checked_sub(1)?)?;
        (x < run.to).then_some(run.part)
    }
}

impl Atlas {
    /// Reads the files of the map, each by its name.
    ///
    /// # Errors
    /// Fails with the file and what is wrong in it.
    pub fn read(file: impl Fn(&str) -> Result<String, String>) -> Result<Self, String> {
        let rules: AtlasRules = parse(RULES, &file(RULES)?)?;
        rules
            .check()
            .map_err(|reason| format!("{RULES}: {reason}"))?;
        let mut atlas = Self {
            rules,
            ..Self::default()
        };
        let raw: RawAreas = parse(AREAS, &file(AREAS)?)?;
        for area in raw.area {
            atlas.add_area(area)?;
        }
        let points: BTreeMap<String, String> = parse(POINTS, &file(POINTS)?)?;
        for (part, points) in points {
            atlas
                .add_points(&part, &points)
                .map_err(|reason| format!("{POINTS}: part {part}: {reason}"))?;
        }
        let raw: RawPassages = parse(PASSAGES, &file(PASSAGES)?)?;
        for passage in raw.passages {
            let wrong = || format!("{PASSAGES}: {passage:?} is not [x, y, z, part, part...]");
            let (place, parts) = passage.split_at_checked(3).ok_or_else(wrong)?;
            let place = position(place).ok_or_else(wrong)?;
            if parts.is_empty() || parts.iter().any(|part| !atlas.parts.contains_key(part)) {
                return Err(wrong());
            }
            atlas.passages.push(Passage {
                place,
                parts: parts.into(),
            });
        }
        atlas.ground = Ground::read(&file(GROUND)?)?;
        let mut drawn = atlas.ground.runs.iter().map(|run| run.part);
        if let Some(part) = drawn.find(|part| !atlas.parts.contains_key(part)) {
            return Err(format!("{GROUND}: part {part} is not in {AREAS}"));
        }
        Ok(atlas)
    }

    fn add_area(&mut self, area: RawArea) -> Result<(), String> {
        for part in area.parts {
            let Entry::Vacant(entry) = self.parts.entry(part.id) else {
                return Err(format!("{AREAS}: part {} is there twice", part.id));
            };
            entry.insert(Part {
                name: part.name,
                area: area.id,
                has_echoes: part.echoes,
                points: Vec::new(),
            });
        }
        let known = Area {
            name: area.name,
            is_explorable: area.explorable,
            achievement: area.achievement,
            to_discover: Vec::new(),
        };
        match self.areas.insert(area.id, known) {
            Some(_) => Err(format!("{AREAS}: area {} is there twice", area.id)),
            None => Ok(()),
        }
    }

    fn add_points(&mut self, name: &str, points: &str) -> Result<(), String> {
        let id = name.parse::<u16>().ok();
        let part = id.and_then(|id| Some((id, self.parts.get_mut(&id)?)));
        let (id, part) = part.ok_or_else(|| format!("it is not in {AREAS}"))?;
        for point in points.split_whitespace() {
            let numbers: Result<Vec<u16>, _> = point.split(',').map(str::parse).collect();
            let place = numbers.ok().and_then(|numbers| position(&numbers));
            part.points
                .push(place.ok_or_else(|| format!("{point:?} is not \"x,y,z\""))?);
        }
        if part.points.len() < usize::from(self.rules.points_to_find) {
            return Err(format!(
                "it needs at least {} points",
                self.rules.points_to_find
            ));
        }
        let area = self.areas.get_mut(&part.area);
        if let Some(area) = area.filter(|area| area.is_explorable) {
            // Those of points are in the order of their names.
            let at = area.to_discover.partition_point(|&other| other < id);
            area.to_discover.insert(at, id);
        }
        Ok(())
    }

    /// The part of the map a tile is in.
    ///
    /// ASSUMED(15.40): on any floor. The pictures of the client have only one.
    #[must_use]
    pub fn part_at(&self, place: Position) -> Option<u16> {
        self.ground.part_at(place.x, place.y)
    }

    /// The area a tile is in.
    #[must_use]
    pub fn area_at(&self, place: Position) -> Option<u16> {
        Some(self.parts.get(&self.part_at(place)?)?.area)
    }

    /// Areas with something to be discovered.
    pub fn explorable(&self) -> impl Iterator<Item = (u16, &Area)> {
        let areas = self.areas.iter().map(|(&id, area)| (id, area));
        areas.filter(|(_, area)| !area.to_discover.is_empty())
    }

    #[must_use]
    pub fn is_discoverable(&self, part: u16) -> bool {
        let area = self.parts.get(&part).map(|part| part.area);
        area.and_then(|area| self.areas.get(&area))
            .is_some_and(|area| area.to_discover.binary_search(&part).is_ok())
    }
}

impl AtlasRules {
    fn check(&self) -> Result<(), &'static str> {
        /// The client writes how many were found with one digit.
        const MOST_POINTS: u8 = 9;
        if !(1..=MOST_POINTS).contains(&self.points_to_find) {
            return Err("'points_to_find' is from 1 to 9");
        }
        if self.points_placed < self.points_to_find {
            return Err("'points_placed' is at least 'points_to_find'");
        }
        if self.respawn.other_area_chance > 100 {
            return Err("'other_area_chance' is up to 100");
        }
        if self.raids.part_notice > self.raids.area_notice {
            return Err("'part_notice' is not before 'area_notice'");
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const REAL: [(&str, &str); 5] = [
        (
            RULES,
            include_str!("../../../data/systems/cyclopedia-map/map.toml"),
        ),
        (
            AREAS,
            include_str!("../../../data/systems/cyclopedia-map/areas.toml"),
        ),
        (
            POINTS,
            include_str!("../../../data/systems/cyclopedia-map/points.toml"),
        ),
        (
            PASSAGES,
            include_str!("../../../data/systems/cyclopedia-map/passages.toml"),
        ),
        (
            GROUND,
            include_str!("../../../data/systems/cyclopedia-map/ground.txt"),
        ),
    ];

    /// The files of the server, with another text in place of one.
    fn read(other: &str, text: &str) -> Result<Atlas, String> {
        Atlas::read(|name| {
            let real = REAL.iter().find(|(known, _)| *known == name);
            let real = real.map(|(_, real)| (*real).to_owned());
            if name == other {
                return Ok(text.to_owned());
            }
            real.ok_or_else(|| name.to_owned())
        })
    }

    #[test]
    fn the_files_of_the_server_are_right() -> Result<(), String> {
        let atlas = read("", "")?;
        // Counted in the pictures of the client.
        assert_eq!((atlas.areas.len(), atlas.parts.len()), (28, 212));
        assert_eq!(atlas.explorable().count(), 20);
        assert_eq!(atlas.ground.runs.len(), 53_830);
        let temple = Position::new(32369, 32241, 7);
        let part = atlas.part_at(temple).and_then(|it| atlas.parts.get(&it));
        assert_eq!(part.map(|part| &*part.name), Some("Thais City"));
        assert_eq!(atlas.area_at(temple), Some(24));
        assert_eq!(atlas.part_at(Position::new(1, 1, 7)), None);
        assert_eq!(atlas.part_at(Position::new(u16::MAX, u16::MAX, 7)), None);
        assert!(atlas.is_discoverable(28) && !atlas.is_discoverable(317));
        for (id, part) in &atlas.parts {
            for &point in &part.points {
                assert_eq!(atlas.part_at(point), Some(*id), "{point:?}");
            }
        }
        Ok(())
    }

    #[test]
    fn rows_are_read_from_west_to_east() -> Result<(), String> {
        let ground = Ground::read("# text\n10: 5 2 1, 7 1 2\n\n12: 0 65535 3\n")?;
        let found = |x, y| ground.part_at(x, y);
        assert_eq!(
            [4, 5, 6, 7, 8].map(|x| found(x, 10)),
            [None, Some(1), Some(1), Some(2), None]
        );
        assert_eq!(
            (found(5, 9), found(5, 11), found(5, 13)),
            (None, None, None)
        );
        assert_eq!(found(65_534, 12), Some(3));
        for wrong in [
            "10 5 2 1",
            "10: 5 2",
            "10: 5 0 1",
            "10: 5 2 1, 6 1 2",
            "3: 1 1 1\n3: 4 1 1",
        ] {
            assert!(Ground::read(wrong).is_err(), "{wrong}");
        }
        Ok(())
    }

    #[test]
    fn mistakes_are_told_with_their_file() {
        for (file, text, told) in [
            (POINTS, "28 = \"1,2,3\"", "part 28: it needs at least 7"),
            (POINTS, "28 = \"1,2\"", "is not \"x,y,z\""),
            (POINTS, "9999 = \"\"", "part 9999: it is not in areas.toml"),
            (PASSAGES, "passages = [[1, 2, 7]]", "passages.toml: "),
            (GROUND, "1: 1 1 9999", "part 9999 is not in"),
            (AREAS, "area = []", "points.toml: "),
        ] {
            let problem = read(file, text).err().unwrap_or_default();
            assert!(problem.contains(told), "{file}: {problem}");
        }
    }
}
