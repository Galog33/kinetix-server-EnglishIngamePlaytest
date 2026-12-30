// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What is seen and heard for a moment on a tile. The message is a list of
//! effects that ends with a zero.

use kinetix_core::Position;

use crate::wire::Writer;

const GRAPHICAL_EFFECTS: u8 = 0x83;
const END: u8 = 0;

/// Whose something is to who sees it. The client fades each kind as its
/// player likes, except for what is of nobody. Numbers of the client.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum Maker {
    #[default]
    Nobody = 0,
    Own = 1,
    OtherPlayer = 2,
    Creature = 3,
    Boss = 4,
}

pub fn effect(writer: &mut Writer, position: Position, effect: u16, maker: Maker) {
    writer.u8(GRAPHICAL_EFFECTS).position(position);
    writer.u8(3).u16(effect).u8(maker as u8).u8(END);
}

/// One that has no end of its own goes away.
pub fn effect_ended(writer: &mut Writer, position: Position, effect: u16) {
    writer.u8(0x84).position(position).u16(effect);
}

/// Something that flies from one tile to another. Nothing is shown if they
/// are too far apart for the message.
pub fn missile(writer: &mut Writer, from: Position, to: Position, missile: u16, maker: Maker) {
    let distance = |from: u16, to: u16| i8::try_from(i32::from(to) - i32::from(from));
    let (Ok(x), Ok(y)) = (distance(from.x, to.x), distance(from.y, to.y)) else {
        return;
    };
    writer.u8(GRAPHICAL_EFFECTS).position(from);
    writer.u8(4).u16(missile);
    writer.u8(x.cast_unsigned()).u8(y.cast_unsigned());
    writer.u8(maker as u8).u8(END);
}

pub fn sound(writer: &mut Writer, position: Position, sound: u16, maker: Maker) {
    writer.u8(GRAPHICAL_EFFECTS).position(position);
    writer.u8(6).u8(maker as u8).u16(sound).u8(END);
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Layout read from the 15.40 client (`GRAPHICALEFFECTS`).
    #[test]
    fn effects_have_the_exact_bytes() {
        let bytes = |write: &dyn Fn(&mut Writer)| {
            let mut writer = Writer::default();
            write(&mut writer);
            writer.into_bytes()
        };
        let here = Position::new(1, 2, 7);
        let start = [0x83, 1, 0, 2, 0, 7];
        let seen = bytes(&|writer| effect(writer, here, 0x0104, Maker::OtherPlayer));
        assert_eq!(seen, [&start[..], &[3, 4, 1, 2, 0]].concat());
        let heard = bytes(&|writer| sound(writer, here, 2674, Maker::Own));
        assert_eq!(heard, [&start[..], &[6, 1, 0x72, 0x0A, 0]].concat());
        let thrown =
            bytes(&|writer| missile(writer, here, Position::new(4, 1, 7), 5, Maker::Creature));
        assert_eq!(thrown, [&start[..], &[4, 5, 0, 3, 0xFF, 3, 0]].concat());
        let far =
            bytes(&|writer| missile(writer, here, Position::new(400, 1, 7), 5, Maker::Nobody));
        assert!(far.is_empty());
    }
}
