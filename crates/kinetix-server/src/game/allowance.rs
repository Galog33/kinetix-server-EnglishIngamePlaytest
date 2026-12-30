// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How much a window that only OTClient has may ask for.

/// Requests a client may make at once, and how long it takes until it may make
/// one more, in milliseconds. Opening a window takes a few.
const MOST_AT_ONCE: u64 = 15;
const ONE_EVERY: u64 = 150;

#[derive(Debug, Default)]
pub struct Allowance {
    /// When all it asked for so far is paid for.
    busy_until: u64,
}

impl Allowance {
    pub fn take(&mut self, now: u64) -> bool {
        let after = self.busy_until.max(now) + ONE_EVERY;
        let may = after <= now + MOST_AT_ONCE * ONE_EVERY;
        if may {
            self.busy_until = after;
        }
        may
    }

    /// Lets it ask as if it had not for a while.
    #[cfg(test)]
    pub fn rest(&mut self) {
        self.busy_until = 0;
    }
}
