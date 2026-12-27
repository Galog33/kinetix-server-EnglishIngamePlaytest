// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia, with the layouts read from the 15.40 client.

use kinetix_core::Position;

use crate::wire::{Reader, WireError, Writer};

const MAP: u8 = 0xDD;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MapRequest {
    /// Gives a part other points of interest.
    Reset(u16),
    /// Gold for monsters to return faster in an area.
    Donate { area: u16, gold: u32 },
    /// What was found in a part.
    Show(u16),
}

impl MapRequest {
    pub(crate) fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        Ok(match reader.u8()? {
            0 => Self::Reset(reader.u16()?),
            1 => Self::Donate {
                area: reader.u16()?,
                gold: reader.u32()?,
            },
            2 => Self::Show(reader.u16()?),
            _ => return Err(WireError::InvalidValue),
        })
    }
}

/// How much of an area was discovered: what is given for it, from 0 to 3, and
/// the share in a hundred, which is more than that where there is nothing to
/// discover.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct AreaShare {
    pub area: u16,
    pub grade: u8,
    pub share: u8,
}

/// A creature that lives in a part of the map.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Dweller {
    pub race: u16,
    pub is_known: bool,
    /// 0 is common, 1 is rare and 2 varies.
    pub occurrence: u8,
}

fn short<T>(items: &[T]) -> (u8, &[T]) {
    let count = u8::try_from(items.len()).unwrap_or(u8::MAX);
    (count, items.get(..count.into()).unwrap_or_default())
}

fn long<T>(items: &[T]) -> (u16, &[T]) {
    let count = u16::try_from(items.len()).unwrap_or(u16::MAX);
    (count, items.get(..count.into()).unwrap_or_default())
}

/// How much of each area was discovered, the parts that were and those that
/// still can be.
pub fn map_discovered(writer: &mut Writer, areas: &[AreaShare], done: &[u16], left: &[u16]) {
    let (count, areas) = long(areas);
    writer.u8(MAP).u8(1).u16(count);
    for area in areas {
        writer.u16(area.area).u8(area.grade).u8(area.share);
    }
    for parts in [done, left] {
        let (count, parts) = long(parts);
        writer.u16(count);
        for &part in parts {
            writer.u16(part);
        }
    }
}

/// Puts the raid of a place on the map or takes it from there.
pub fn map_raid(writer: &mut Writer, place: Position, is_on: bool) {
    writer.u8(MAP).u8(2).position(place).u8(u8::from(!is_on));
}

/// How many raids come soon to an area.
pub fn area_raids(writer: &mut Writer, area: u16, count: u8) {
    writer.u8(MAP).u8(3).u16(area).u8(count);
}

/// How many raids come very soon to a part of an area.
pub fn part_raids(writer: &mut Writer, part: u16, count: u8) {
    writer.u8(MAP).u8(4).u16(part).u8(count);
}

/// What was found in a part, whose points are drawn if it is the current one.
pub fn map_part(writer: &mut Writer, part: u16, is_current: bool, total: u8, found: &[Position]) {
    /// Points that were reached.
    const REACHED: u8 = 1;
    let (count, found) = short(found);
    writer.u8(MAP).u8(5).u16(part).bool(is_current);
    writer.u8(total).u8(count);
    for &point in found {
        writer.position(point).u8(REACHED);
    }
}

/// An entrance and the parts it leads to.
pub fn map_passage(writer: &mut Writer, place: Position, parts: &[u16]) {
    let (count, parts) = short(parts);
    writer.u8(MAP).u8(6).position(place).u8(count);
    for &part in parts {
        writer.u16(part);
    }
}

/// The creatures of each part.
pub fn map_creatures(writer: &mut Writer, parts: &[(u16, Vec<Dweller>)]) {
    let (count, parts) = short(parts);
    writer.u8(MAP).u8(7).u8(count);
    for (part, creatures) in parts {
        let (count, creatures) = short(creatures);
        writer.u16(*part).u8(count);
        for it in creatures {
            writer.u16(it.race).bool(it.is_known).u8(it.occurrence);
        }
    }
}

/// A creature of the map became known.
pub fn map_creature_met(writer: &mut Writer, race: u16) {
    writer.u8(MAP).u8(8).u16(race).bool(true);
}

/// The gold an area needs, and for each one whether monsters return faster
/// there now and the gold it has.
pub fn map_donations(writer: &mut Writer, price: u64, areas: &[(u16, bool, u64)]) {
    let (count, areas) = short(areas);
    writer.u8(MAP).u8(9).u64(price).u8(count);
    for &(area, is_improved, gold) in areas {
        writer.u16(area).bool(is_improved).u64(gold);
    }
}

/// The part where the player is; zero for none.
pub fn map_here(writer: &mut Writer, part: u16) {
    writer.u8(MAP).u8(10).u16(part);
}

/// What the player walks faster by in the areas it discovered.
pub fn map_speed(writer: &mut Writer, speed: u16) {
    writer.u8(MAP).u8(11).u16(speed);
}

#[cfg(test)]
mod tests {
    use super::*;

    fn bytes(write: impl FnOnce(&mut Writer)) -> Vec<u8> {
        let mut writer = Writer::default();
        write(&mut writer);
        writer.into_bytes()
    }

    #[test]
    fn requests_are_read() {
        let read = |bytes: &[u8]| MapRequest::read(&mut Reader::new(bytes));
        assert_eq!(read(&[0, 28, 0]), Ok(MapRequest::Reset(28)));
        let gift = MapRequest::Donate { area: 24, gold: 5 };
        assert_eq!(read(&[1, 24, 0, 5, 0, 0, 0]), Ok(gift));
        assert_eq!(read(&[2, 28, 0]), Ok(MapRequest::Show(28)));
        assert!(read(&[3, 28, 0]).is_err());
        assert!(read(&[1, 24, 0]).is_err());
    }

    #[test]
    fn the_map_is_written_as_the_client_reads_it() {
        let place = Position::new(258, 3, 7);
        let area = AreaShare {
            area: 24,
            grade: 1,
            share: 40,
        };
        let discovered = bytes(|it| map_discovered(it, &[area], &[28], &[29, 30]));
        assert_eq!(
            discovered,
            [0xDD, 1, 1, 0, 24, 0, 1, 40, 1, 0, 28, 0, 2, 0, 29, 0, 30, 0]
        );
        assert_eq!(
            bytes(|it| map_raid(it, place, true)),
            [0xDD, 2, 2, 1, 3, 0, 7, 0]
        );
        assert_eq!(bytes(|it| area_raids(it, 24, 1)), [0xDD, 3, 24, 0, 1]);
        assert_eq!(bytes(|it| part_raids(it, 28, 2)), [0xDD, 4, 28, 0, 2]);
        assert_eq!(
            bytes(|it| map_part(it, 28, true, 7, &[place])),
            [0xDD, 5, 28, 0, 1, 7, 1, 2, 1, 3, 0, 7, 1]
        );
        assert_eq!(
            bytes(|it| map_passage(it, place, &[28])),
            [0xDD, 6, 2, 1, 3, 0, 7, 1, 28, 0]
        );
        let rat = Dweller {
            race: 21,
            is_known: true,
            occurrence: 1,
        };
        assert_eq!(
            bytes(|it| map_creatures(it, &[(28, vec![rat])])),
            [0xDD, 7, 1, 28, 0, 1, 21, 0, 1, 1]
        );
        assert_eq!(bytes(|it| map_creature_met(it, 21)), [0xDD, 8, 21, 0, 1]);
        assert_eq!(
            bytes(|it| map_donations(it, 5, &[(24, true, 6)])),
            [
                0xDD, 9, 5, 0, 0, 0, 0, 0, 0, 0, 1, 24, 0, 1, 6, 0, 0, 0, 0, 0, 0, 0
            ]
        );
        assert_eq!(bytes(|it| map_here(it, 28)), [0xDD, 10, 28, 0]);
        assert_eq!(bytes(|it| map_speed(it, 195)), [0xDD, 11, 195, 0]);
    }
}
