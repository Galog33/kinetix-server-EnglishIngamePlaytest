// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who waits outside while the world is full.
//!
//! Nobody stays connected while waiting: the client is told its place and
//! comes back by itself some seconds later. Who does not come back loses the
//! place.

use super::SessionId;

/// Accounts that keep a place at once. Whoever comes later is told to wait
/// too, but behind all of them and without a place of its own.
const LONGEST: usize = 10_000;

/// What a client may be late, in milliseconds, before its place is given up.
const GRACE: u64 = 15_000;

/// How many players the world takes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Room {
    /// Of any account.
    most: usize,
    /// From this many on, only premium accounts come in.
    most_free: usize,
}

impl Room {
    /// Zero is no limit.
    pub fn new(most: usize, most_free: usize) -> Self {
        let limit = |most: usize| if most == 0 { usize::MAX } else { most };
        let most = limit(most);
        Self {
            most,
            most_free: limit(most_free).min(most),
        }
    }
}

/// What a client that has to wait is told.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Wait {
    /// The first in line has place 1.
    pub place: usize,
    /// When to come back.
    pub seconds: u8,
}

impl Wait {
    /// ASSUMED(15.40): players tell of 5 seconds for the first and 2 more for
    /// each place (tibiaqa.com/11815), and of 20 seconds at place 78
    /// (tibiaqa.com/15938). Short waits also leave no place empty for long.
    fn at(place: usize) -> Self {
        let seconds = place.saturating_mul(2).saturating_add(3).min(20);
        Self {
            place,
            seconds: u8::try_from(seconds).unwrap_or(20),
        }
    }
}

#[derive(Debug)]
struct Waiting {
    account: u32,
    premium: bool,
    /// When the place is lost, unless the client comes back.
    until: u64,
}

/// The line of those who wait: premium accounts first, and among equals who
/// came first. An account has one place, whatever character it asks for.
#[derive(Debug)]
pub struct Line {
    room: Room,
    waiting: Vec<Waiting>,
}

impl Line {
    pub const fn new(room: Room) -> Self {
        Self {
            room,
            waiting: Vec::new(),
        }
    }

    /// Lets an account in, which leaves the line, or tells it to wait.
    ///
    /// `online` counts the players in the world and those on their way in.
    pub fn ask(
        &mut self,
        account: u32,
        premium: bool,
        online: usize,
        now: u64,
    ) -> Result<(), Wait> {
        self.waiting.retain(|it| it.until > now);
        let known = self.waiting.iter().position(|it| it.account == account);
        // Who became premium, or no longer is, goes to the end of the others.
        let known = match known {
            Some(index)
                if self
                    .waiting
                    .get(index)
                    .is_some_and(|it| it.premium != premium) =>
            {
                self.waiting.remove(index);
                None
            }
            known => known,
        };
        let index = known.unwrap_or_else(|| {
            if premium {
                self.waiting.partition_point(|it| it.premium)
            } else {
                self.waiting.len()
            }
        });
        let most = if premium {
            self.room.most
        } else {
            self.room.most_free
        };
        // Those ahead have a right to the places there are.
        if online.saturating_add(index) < most {
            if known.is_some() {
                self.waiting.remove(index);
            }
            return Ok(());
        }
        let wait = Wait::at(index + 1);
        let until = now + u64::from(wait.seconds) * 1000 + GRACE;
        if let Some(it) = known.and_then(|index| self.waiting.get_mut(index)) {
            it.until = until;
        } else if self.waiting.len() < LONGEST {
            let newcomer = Waiting {
                account,
                premium,
                until,
            };
            self.waiting.insert(index, newcomer);
        }
        Err(wait)
    }

    /// Keeps the place, if there is one, of who is told to come back for a
    /// reason other than a full world.
    pub fn hold(&mut self, account: u32, seconds: u8, now: u64) {
        if let Some(it) = self.waiting.iter_mut().find(|it| it.account == account) {
            it.until = it.until.max(now + u64::from(seconds) * 1000 + GRACE);
        }
    }
}

/// What a client is told while more ask to come in than the server can take at
/// once, however many places the world has.
///
/// Ours: the official text for this, if there is one, is not known.
pub const RUSH: &str = "Too many players are logging in at the moment.";

/// When to come back from a rush. Different for each client, or all of them
/// would come back together.
pub fn after_rush(session: SessionId) -> u8 {
    const SHORTEST: u8 = 3;
    const SPREAD: u64 = 6;
    u8::try_from(session.0 % SPREAD).map_or(SHORTEST, |more| SHORTEST + more)
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const FREE: bool = false;
    const PREMIUM: bool = true;

    fn place(answer: Result<(), Wait>) -> usize {
        answer.unwrap_err().place
    }

    #[test]
    fn the_last_places_are_for_premium_accounts() {
        let mut line = Line::new(Room::new(10, 8));
        assert_eq!(line.ask(1, FREE, 7, 0), Ok(()));
        assert_eq!(place(line.ask(2, FREE, 8, 0)), 1);
        assert_eq!(line.ask(3, PREMIUM, 9, 0), Ok(()));
        assert_eq!(place(line.ask(4, PREMIUM, 10, 0)), 1);
        // The free account that came first is behind now.
        assert_eq!(place(line.ask(2, FREE, 10, 0)), 2);
    }

    #[test]
    fn nobody_overtakes_who_came_first() {
        let mut line = Line::new(Room::new(10, 10));
        assert_eq!(place(line.ask(1, FREE, 10, 0)), 1);
        assert_eq!(place(line.ask(2, FREE, 10, 0)), 2);
        // One place is free, and the first has not come back for it yet.
        assert_eq!(place(line.ask(2, FREE, 9, 1000)), 2);
        assert_eq!(place(line.ask(3, FREE, 9, 1000)), 3);
        assert_eq!(line.ask(1, FREE, 9, 2000), Ok(()));
        assert_eq!(place(line.ask(2, FREE, 10, 2000)), 1);
        // With two places the second need not wait for the first.
        assert_eq!(line.ask(3, FREE, 8, 2000), Ok(()));
    }

    #[test]
    fn who_does_not_come_back_loses_the_place() {
        let mut line = Line::new(Room::new(1, 1));
        assert_eq!(place(line.ask(1, FREE, 1, 0)), 1);
        assert_eq!(place(line.ask(2, FREE, 1, 0)), 2);
        assert_eq!(place(line.ask(2, FREE, 1, 19_999)), 2);
        assert_eq!(place(line.ask(2, FREE, 1, 20_000)), 1);
        assert_eq!(place(line.ask(1, FREE, 1, 20_000)), 2);
    }

    #[test]
    fn an_account_has_one_place() {
        let mut line = Line::new(Room::new(1, 1));
        for _ in 0..3 {
            assert_eq!(place(line.ask(1, FREE, 1, 0)), 1);
        }
        assert_eq!(place(line.ask(2, FREE, 1, 0)), 2);
        // It bought premium while it waited.
        assert_eq!(place(line.ask(2, PREMIUM, 1, 0)), 1);
        assert_eq!(place(line.ask(1, FREE, 1, 0)), 2);
        assert_eq!(line.waiting.len(), 2);
    }

    #[test]
    fn the_wait_grows_with_the_place_up_to_a_limit() {
        let seconds = [1, 2, 8, 9, 78, usize::MAX].map(|place| Wait::at(place).seconds);
        assert_eq!(seconds, [5, 7, 19, 20, 20, 20]);
    }

    #[test]
    fn the_line_has_an_end() {
        let mut line = Line::new(Room::new(1, 1));
        for account in 0..u32::try_from(LONGEST).unwrap() + 5 {
            assert!(line.ask(account, FREE, 1, 0).is_err());
        }
        assert_eq!(line.waiting.len(), LONGEST);
    }

    #[test]
    fn zero_is_no_limit() {
        assert_eq!(Line::new(Room::new(0, 0)).ask(1, FREE, 90_000, 0), Ok(()));
        let mut only_all = Line::new(Room::new(10, 0));
        assert_eq!(only_all.ask(1, FREE, 9, 0), Ok(()));
        assert!(only_all.ask(2, FREE, 10, 0).is_err());
        // More for free accounts than for all makes no sense.
        assert!(Line::new(Room::new(5, 9)).ask(1, FREE, 5, 0).is_err());
    }

    #[test]
    fn a_rush_does_not_cost_the_place() {
        let mut line = Line::new(Room::new(1, 0));
        assert_eq!(line.ask(1, FREE, 1, 0).unwrap_err().place, 1);
        assert_eq!(line.ask(2, FREE, 1, 0).unwrap_err().place, 2);
        // Told to come back in 8 seconds, just before the place was lost.
        line.hold(1, 8, 19_000);
        line.hold(3, 8, 19_000);
        assert_eq!(line.ask(3, FREE, 1, 21_000).unwrap_err().place, 3);
        assert_eq!(line.ask(1, FREE, 1, 28_000).unwrap_err().place, 1);
    }

    #[test]
    fn clients_come_back_from_a_rush_at_different_times() {
        let mut all: Vec<_> = (0..12).map(|n| after_rush(SessionId(n))).collect();
        all.sort_unstable();
        all.dedup();
        assert_eq!(all, [3, 4, 5, 6, 7, 8]);
    }
}
