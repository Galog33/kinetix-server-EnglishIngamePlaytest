// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Areas painted in the map editor: their names and what each is for, from the
//! file written next to the map, and the shape their tiles make.

use std::collections::HashMap;

use kinetix_core::Position;
use quick_xml::{Reader, events::Event};
use rustc_hash::FxHashMap;
use thiserror::Error;

#[derive(Debug, Error)]
#[error("invalid zones file at byte {position}: {reason}")]
pub struct ZonesError {
    position: u64,
    reason: String,
}

/// What an area is for.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum ZoneKind {
    /// Only scripts care about it.
    #[default]
    Common,
    /// A hunt that players may have for themselves.
    Hunt,
    /// The room of a boss that a group may have for itself.
    Boss,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Zone {
    /// The number its tiles have in the map.
    pub number: u16,
    pub name: Box<str>,
    pub kind: ZoneKind,
}

/// Reads a zones file.
///
/// # Errors
/// Fails on malformed XML, on a kind nobody knows and on a number that is not
/// valid or was already given.
pub fn read(text: &str) -> Result<Vec<Zone>, ZonesError> {
    let mut reader = Reader::from_str(text);
    let mut zones: Vec<Zone> = Vec::new();
    loop {
        let event = reader.read_event().map_err(|error| ZonesError {
            position: reader.error_position(),
            reason: error.to_string(),
        })?;
        let tag = match &event {
            Event::Eof => return Ok(zones),
            Event::Start(tag) | Event::Empty(tag) if tag.name().as_ref() == "zone" => tag,
            _ => continue,
        };
        let wrong = |reason: String| ZonesError {
            position: reader.buffer_position(),
            reason,
        };
        let mut values = HashMap::new();
        for attribute in tag.attributes() {
            let attribute = attribute.map_err(|error| wrong(error.to_string()))?;
            values.insert(
                attribute.key.as_ref().to_owned(),
                attribute.value.into_owned(),
            );
        }
        let name = values
            .get("name")
            .ok_or_else(|| wrong("a zone without a name".into()))?;
        let number = values.get("zoneid").and_then(|it| it.parse().ok());
        let number = number
            .filter(|&number| number > 0)
            .ok_or_else(|| wrong(format!("zone {name:?} has no valid zoneid")))?;
        if zones.iter().any(|zone| zone.number == number) {
            return Err(wrong(format!("two zones have the number {number}")));
        }
        let kind = match values.get("type").map(String::as_str) {
            None | Some("") => ZoneKind::Common,
            Some("hunt") => ZoneKind::Hunt,
            Some("boss") => ZoneKind::Boss,
            Some(other) => {
                return Err(wrong(format!("zone {name:?} has unknown type {other:?}")));
            }
        };
        zones.push(Zone {
            number,
            name: name.as_str().into(),
            kind,
        });
    }
}

const CELL_BITS: u16 = 4;
const CELL_SIDE: usize = 1 << CELL_BITS;

/// The tiles of an area, one bit for each. Asking about a tile costs the same
/// whatever the size of the area.
#[derive(Clone, Debug, Default)]
pub struct Shape {
    /// Rows of 16x16 cells, by the column, row and floor of the cell.
    cells: FxHashMap<(u16, u16, u8), [u16; CELL_SIDE]>,
}

impl Shape {
    #[must_use]
    pub fn contains(&self, at: Position) -> bool {
        let (cell, row, bit) = split(at);
        let cell = self.cells.get(&cell);
        cell.and_then(|rows| rows.get(row))
            .is_some_and(|row| row & bit != 0)
    }

    #[must_use]
    pub fn is_empty(&self) -> bool {
        self.cells.is_empty()
    }

    /// How many tiles it has.
    #[must_use]
    pub fn len(&self) -> usize {
        let rows = self.cells.values().flatten();
        rows.map(|row| row.count_ones() as usize).sum()
    }

    /// Its first and last corners, both inside, over all of its floors.
    #[must_use]
    pub fn bounds(&self) -> Option<(Position, Position)> {
        self.tiles().fold(None, |bounds, at| {
            let (low, high) = bounds.unwrap_or((at, at));
            let low = Position::new(low.x.min(at.x), low.y.min(at.y), low.z.min(at.z));
            let high = Position::new(high.x.max(at.x), high.y.max(at.y), high.z.max(at.z));
            Some((low, high))
        })
    }

    /// Its tiles, by no order in particular.
    pub fn tiles(&self) -> impl Iterator<Item = Position> + '_ {
        self.cells.iter().flat_map(|(&(column, row, z), rows)| {
            (0_u16..).zip(rows).flat_map(move |(y, bits)| {
                (0..16_u16)
                    .filter(move |x| bits >> x & 1 != 0)
                    .map(move |x| {
                        Position::new((column << CELL_BITS) + x, (row << CELL_BITS) + y, z)
                    })
            })
        })
    }
}

impl FromIterator<Position> for Shape {
    fn from_iter<T: IntoIterator<Item = Position>>(tiles: T) -> Self {
        let mut shape = Self::default();
        for tile in tiles {
            let (cell, row, bit) = split(tile);
            let rows = shape.cells.entry(cell).or_default();
            if let Some(row) = rows.get_mut(row) {
                *row |= bit;
            }
        }
        shape.cells.shrink_to_fit();
        shape
    }
}

/// The cell of a tile, its row there and the bit of its column.
fn split(at: Position) -> ((u16, u16, u8), usize, u16) {
    let mask = (1 << CELL_BITS) - 1;
    let cell = (at.x >> CELL_BITS, at.y >> CELL_BITS, at.z);
    (cell, usize::from(at.y & mask), 1 << (at.x & mask))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_what_the_editor_writes() {
        let text = r#"<?xml version="1.0"?>
            <zones>
                <zone name="Cyclops Thais" zoneid="2" type="hunt" />
                <zone name="Brain Head" zoneid="3" type="boss" />
                <zone name="Arena" zoneid="1" />
            </zones>"#;
        let zones = read(text).unwrap();
        let kinds: Vec<_> = zones.iter().map(|it| (it.number, it.kind)).collect();
        assert_eq!(
            kinds,
            [
                (2, ZoneKind::Hunt),
                (3, ZoneKind::Boss),
                (1, ZoneKind::Common)
            ]
        );
        assert_eq!(&*zones[0].name, "Cyclops Thais");
    }

    #[test]
    fn mistakes_are_told() {
        for (zone, told) in [
            (r#"<zone zoneid="1"/>"#, "without a name"),
            (r#"<zone name="A"/>"#, "no valid zoneid"),
            (r#"<zone name="A" zoneid="0"/>"#, "no valid zoneid"),
            (r#"<zone name="A" zoneid="70000"/>"#, "no valid zoneid"),
            (r#"<zone name="A" zoneid="1" type="x"/>"#, "unknown type"),
            (
                r#"<zone name="A" zoneid="1"/><zone name="B" zoneid="1"/>"#,
                "two zones",
            ),
        ] {
            let error = read(&format!("<zones>{zone}</zones>")).unwrap_err();
            assert!(error.to_string().contains(told), "{error}");
        }
    }

    #[test]
    fn a_shape_has_its_tiles_and_no_other() {
        let tiles = [
            Position::new(31, 40, 7),
            Position::new(32, 40, 7),
            Position::new(32, 41, 8),
            Position::new(32, 40, 7),
        ];
        let shape: Shape = tiles.into_iter().collect();
        assert_eq!(shape.len(), 3);
        assert!(tiles.iter().all(|&tile| shape.contains(tile)));
        assert!(!shape.contains(Position::new(32, 40, 8)));
        assert!(!shape.contains(Position::new(33, 40, 7)));
        let corners = (Position::new(31, 40, 7), Position::new(32, 41, 8));
        assert_eq!(shape.bounds(), Some(corners));
        let mut found: Vec<_> = shape.tiles().collect();
        found.sort_unstable_by_key(|at| (at.z, at.x));
        assert_eq!(found, tiles[..3]);
        assert_eq!(Shape::default().bounds(), None);
    }
}
