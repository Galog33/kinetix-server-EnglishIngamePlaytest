// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The wall of daily rewards, with the layouts read from the 15.40 client.

use crate::wire::Writer;

/// What a day gives to a kind of account.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RewardBundle<'a> {
    Item(u16, &'a str, u8),
    PreyWildcards(u8),
    /// Minutes, and how much more in a hundred.
    Experience(u16, u16),
    CosmeticTokens(u8),
}

fn bundle(writer: &mut Writer, bundle: RewardBundle<'_>) {
    writer.u8(1);
    match bundle {
        RewardBundle::Item(item, name, amount) => writer.u8(1).u16(item).text(name).u8(amount),
        RewardBundle::PreyWildcards(amount) => writer.u8(2).u8(amount),
        RewardBundle::Experience(minutes, percent) => writer.u8(3).u16(minutes).u16(percent),
        RewardBundle::CosmeticTokens(amount) => writer.u8(4).u8(amount),
    };
}

/// What each day gives to free accounts and to premium ones, the chances of
/// the streak, in a hundred, and the streak.
pub fn reward_days(
    writer: &mut Writer,
    days: &[[RewardBundle<'_>; 2]],
    chances: &[u8],
    streak: u16,
) {
    let count = |length: usize| u8::try_from(length).unwrap_or(u8::MAX);
    writer.u8(0xE4).u8(count(days.len()));
    for &[free, premium] in days.iter().take(u8::MAX.into()) {
        bundle(writer, free);
        bundle(writer, premium);
    }
    writer.u8(count(chances.len()));
    for &chance in chances.iter().take(u8::MAX.into()) {
        writer.u32(chance.into());
    }
    writer.u16(streak);
}

/// How the streak goes, for who has not taken the reward of today.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RewardStreak {
    /// It begins again, for want of so many jokers.
    Lost(u16),
    /// It ends unless the reward is taken before the next day. So many jokers
    /// will be spent then.
    Runs(u16),
    /// There was no reward before.
    New,
}

/// Opens the wall. `state` is none if the reward was taken. `day` is the reward that comes now, from zero, and
/// `next_day` when the one after it does, in Unix time.
pub fn reward_wall(
    writer: &mut Writer,
    at_shrine: bool,
    day: u8,
    state: Option<RewardStreak>,
    next_day: u32,
    streak: u16,
) {
    const TAKEN: &str =
        "Sorry, you have already taken your daily reward or you are unable to collect it.";
    let is_taken = state.is_none();
    writer.u8(0xE2).bool(at_shrine);
    writer.u32(if is_taken { next_day } else { 0 }).u8(day);
    writer.bool(is_taken);
    match state {
        None => writer.text(TAKEN).u8(0),
        Some(RewardStreak::Lost(jokers)) => writer.u8(1).u16(jokers),
        Some(RewardStreak::Runs(jokers)) => writer.u8(2).u32(next_day).u16(jokers),
        Some(RewardStreak::New) => writer.u8(4),
    };
    writer.u16(streak);
}

/// Makes the button of the wall shine while there is a reward to take.
pub fn reward_today(writer: &mut Writer, is_taken: bool) {
    writer.u8(0xDE).bool(!is_taken);
}

/// Jokers, and tokens that take a reward far from a shrine.
pub fn reward_balance(writer: &mut Writer, jokers: u32, tokens: u32) {
    writer.u8(0xEE).u8(0x15).u64(jokers.into());
    writer.u8(0xEE).u8(0x14).u64(tokens.into());
}

/// When each reward was taken, what for and the streak then.
pub fn reward_history(writer: &mut Writer, taken: &[(u32, &str, u16)]) {
    let count = u8::try_from(taken.len()).unwrap_or(u8::MAX);
    writer.u8(0xE5).u8(count);
    for &(at, text, streak) in taken.iter().take(count.into()) {
        // A reward that was taken. The client also knows 1, a tool of the
        // support, and 2, a joker that was given.
        writer.u32(at).u8(0).text(text).u16(streak);
    }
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
    fn the_wall_is_written_as_the_client_reads_it() {
        let item = RewardBundle::Item(25_718, "ab", 1);
        let experience = RewardBundle::Experience(30, 25);
        assert_eq!(
            bytes(|it| reward_days(it, &[[item, experience]], &[1, 7], 3)),
            [
                0xE4, 1, 1, 1, 0x76, 0x64, 2, 0, b'a', b'b', 1, 1, 3, 30, 0, 25, 0, 2, 1, 0, 0, 0,
                7, 0, 0, 0, 3, 0
            ]
        );
        let tokens = [
            RewardBundle::CosmeticTokens(2),
            RewardBundle::PreyWildcards(4),
        ];
        assert_eq!(
            bytes(|it| reward_days(it, &[tokens], &[], 0)),
            [0xE4, 1, 1, 4, 2, 1, 2, 4, 0, 0, 0]
        );
        assert_eq!(
            bytes(|it| reward_wall(it, true, 2, Some(RewardStreak::Runs(3)), 258, 5)),
            [0xE2, 1, 0, 0, 0, 0, 2, 0, 2, 2, 1, 0, 0, 3, 0, 5, 0]
        );
        assert_eq!(
            bytes(|it| reward_wall(it, true, 2, Some(RewardStreak::Lost(3)), 258, 5)),
            [0xE2, 1, 0, 0, 0, 0, 2, 0, 1, 3, 0, 5, 0]
        );
        assert_eq!(
            bytes(|it| reward_wall(it, true, 0, Some(RewardStreak::New), 258, 0)),
            [0xE2, 1, 0, 0, 0, 0, 0, 0, 4, 0, 0]
        );
        let taken = bytes(|it| reward_wall(it, false, 2, None, 258, 5));
        assert_eq!(taken[..8], [0xE2, 0, 2, 1, 0, 0, 2, 1]);
        assert_eq!(taken[taken.len() - 3..], [0, 5, 0]);
        assert_eq!(bytes(|it| reward_today(it, false)), [0xDE, 1]);
        assert_eq!(
            bytes(|it| reward_history(it, &[(258, "a", 1)])),
            [0xE5, 1, 2, 1, 0, 0, 0, 1, 0, b'a', 1, 0]
        );
    }
}
