// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Banners over the map, which the client may also take a picture of.

use crate::Writer;

const GAME_EVENT: u8 = 0x75;
const QUEST: u8 = 8;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Banner<'a> {
    Moment(u8),
    Achievement(&'a str),
    Title(&'a str),
    Level(u16),
    /// Magic, or the number of a skill in the game, from fist to fishing.
    Skill(Option<usize>, u16),
    /// How well a race is known: 1 once found and one more for each stage.
    Beast(u16, u8),
    Boss(u16, u8),
    /// An outfit, one of its two addons or a mount, by its look.
    Look(u16, &'a str, u8),
    Spell(u16),
    /// A quest began, or was completed.
    Quest(&'a str, bool),
    /// A part of the map of the Cyclopedia, or an area.
    Part(u16),
    Area(u16),
}

/// How the client numbers skills here: fist, club, sword, axe, distance,
/// shielding and fishing.
const SKILLS: [u8; 7] = [5, 3, 2, 4, 6, 7, 8];
const MAGIC: u8 = 1;

pub fn banner(writer: &mut Writer, banner: Banner<'_>) {
    writer.u8(GAME_EVENT);
    match banner {
        Banner::Moment(which) => writer.u8(1).u8(which),
        Banner::Achievement(name) => writer.u8(2).text(name),
        Banner::Title(name) => writer.u8(3).text(name),
        Banner::Level(level) => writer.u8(4).u16(level),
        Banner::Skill(skill, level) => {
            let number = skill.map_or(MAGIC, |skill| SKILLS.get(skill).copied().unwrap_or(0));
            writer.u8(5).u8(number).u16(level)
        }
        Banner::Beast(race, stage) => writer.u8(6).u16(race).u8(stage),
        Banner::Boss(race, stage) => writer.u8(7).u16(race).u8(stage),
        Banner::Quest(name, is_done) => writer.u8(QUEST).text(name).u8(is_done.into()),
        Banner::Look(look, name, kind) => writer.u8(9).u16(look).text(name).u8(kind),
        Banner::Spell(spell) => writer.u8(13).u32(spell.into()),
        Banner::Part(part) => writer.u8(15).u16(part),
        Banner::Area(area) => writer.u8(16).u16(area),
    };
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Layouts read from the 15.40 client (`GAMEEVENT`).
    #[test]
    fn banners_have_the_exact_bytes() {
        let bytes = |what| {
            let mut writer = Writer::default();
            banner(&mut writer, what);
            writer.into_bytes()
        };
        assert_eq!(bytes(Banner::Moment(8)), [0x75, 1, 8]);
        assert_eq!(
            bytes(Banner::Achievement("ab")),
            [0x75, 2, 2, 0, b'a', b'b']
        );
        assert_eq!(bytes(Banner::Quest("a", true)), [0x75, 8, 1, 0, b'a', 1]);
        assert_eq!(bytes(Banner::Title("a")), [0x75, 3, 1, 0, b'a']);
        assert_eq!(bytes(Banner::Level(300)), [0x75, 4, 44, 1]);
        assert_eq!(bytes(Banner::Skill(None, 9)), [0x75, 5, 1, 9, 0]);
        assert_eq!(bytes(Banner::Skill(Some(2), 9)), [0x75, 5, 2, 9, 0]);
        assert_eq!(bytes(Banner::Beast(7, 4)), [0x75, 6, 7, 0, 4]);
        assert_eq!(bytes(Banner::Boss(7, 1)), [0x75, 7, 7, 0, 1]);
        assert_eq!(
            bytes(Banner::Look(128, "a", 3)),
            [0x75, 9, 128, 0, 1, 0, b'a', 3]
        );
        assert_eq!(bytes(Banner::Spell(5)), [0x75, 13, 5, 0, 0, 0]);
        assert_eq!(bytes(Banner::Part(28)), [0x75, 15, 28, 0]);
        assert_eq!(bytes(Banner::Area(24)), [0x75, 16, 24, 0]);
    }
}
