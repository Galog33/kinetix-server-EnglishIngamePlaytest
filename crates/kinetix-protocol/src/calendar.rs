// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Anniversary Calendar, with the layout read from the 15.40 client.

use crate::wire::Writer;

/// What a day of the calendar gives. The numbers are those of the client.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum CalendarGift {
    BountyPoints = 0,
    CosmeticTokens = 1,
    PreyWildcards = 2,
    WeaponExperience = 3,
    HuntingPoints = 4,
    Presents = 5,
    Loot = 6,
    Bestiary = 7,
    BountyExperience = 8,
    Transcendence = 9,
    Onslaught = 10,
    Ruse = 11,
    Momentum = 12,
    Amplification = 13,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShownGift {
    pub gift: CalendarGift,
    /// How many, or tenths of a hundredth.
    pub amount: u32,
    pub is_percent: bool,
    pub text: String,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum ShownState {
    Claimed = 0,
    Missed = 1,
    Available = 2,
    Locked = 3,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShownDay {
    pub gifts: Vec<ShownGift>,
    pub state: ShownState,
    /// Whether the client asks before taking it.
    pub asks: bool,
    pub is_today: bool,
    /// Until it opens, or until it is gone.
    pub seconds: Option<u32>,
}

/// Opens the window, or shows it again. `hint` tells to choose the mount.
pub fn calendar(
    writer: &mut Writer,
    hint: bool,
    experience: u8,
    most_wildcards: u8,
    days: &[ShownDay],
) {
    let count = |length: usize| u8::try_from(length).unwrap_or(u8::MAX);
    writer.u8(0x5A).bool(hint).u8(experience).u8(most_wildcards);
    writer.u8(count(days.len()));
    for day in days.iter().take(u8::MAX.into()) {
        writer.u8(count(day.gifts.len()));
        for gift in day.gifts.iter().take(u8::MAX.into()) {
            let unit = if gift.is_percent { b'%' } else { b'x' };
            writer.u32(gift.amount).u8(unit).text(&gift.text);
            writer.u8(gift.gift as u8);
        }
        writer.u8(day.state as u8).bool(day.asks).bool(day.is_today);
        writer.bool(day.seconds.is_some());
        if let Some(seconds) = day.seconds {
            writer.u32(seconds);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_window_is_written_as_the_client_reads_it() {
        let day = |gift, amount, is_percent, state, seconds| ShownDay {
            gifts: vec![ShownGift {
                gift,
                amount,
                is_percent,
                text: "ab".into(),
            }],
            state,
            asks: is_percent,
            is_today: true,
            seconds,
        };
        let days = [
            day(CalendarGift::Ruse, 35, true, ShownState::Available, Some(9)),
            day(CalendarGift::Presents, 2, false, ShownState::Claimed, None),
        ];
        let mut writer = Writer::default();
        calendar(&mut writer, true, 7, 52, &days);
        #[rustfmt::skip]
        let expected = [
            0x5A, 1, 7, 52, 2,
            1, 35, 0, 0, 0, b'%', 2, 0, b'a', b'b', 11, 2, 1, 1, 1, 9, 0, 0, 0,
            1, 2, 0, 0, 0, b'x', 2, 0, b'a', b'b', 5, 0, 0, 1, 0,
        ];
        assert_eq!(writer.into_bytes(), expected);
    }
}
