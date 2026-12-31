// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the window of the battle pass asks for. The official game has none.

use crate::{
    window::{Fields, WindowAnswer, window_answer},
    wire::Writer,
};

/// The number of its messages.
pub(crate) const PASSES: u8 = 236;

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum PassRequest {
    /// All of it, for a window that was just opened.
    Open,
    /// Only what changes while one plays.
    Look,
    /// The chest of a level, of the premium ones or not.
    Collect {
        level: u16,
        is_premium: bool,
    },
    CollectAll,
    /// Another mission in the place of one, for the price it was told.
    Exchange {
        week: u8,
        key: Box<str>,
        price: u64,
    },
    /// What is at a place of the shop, for the price it was told.
    Buy {
        place: u16,
        price: u32,
    },
}

impl PassRequest {
    /// How it is called, also in its answer.
    #[must_use]
    pub fn verb(&self) -> &'static str {
        match self {
            Self::Open => "open",
            Self::Look => "look",
            Self::Collect { .. } => "collect",
            Self::CollectAll => "collect-all",
            Self::Exchange { .. } => "exchange",
            Self::Buy { .. } => "buy",
        }
    }

    pub(crate) fn read(text: &str) -> Option<Self> {
        let (verb, mut fields) = Fields::of(text)?;
        let request = match verb {
            "open" => Self::Open,
            "look" => Self::Look,
            "collect" => Self::Collect {
                level: fields.number()?,
                is_premium: fields.flag()?,
            },
            "collect-all" => Self::CollectAll,
            "exchange" => Self::Exchange {
                week: fields.number()?,
                key: fields.text()?,
                price: fields.number()?,
            },
            "buy" => Self::Buy {
                place: fields.number()?,
                price: fields.number()?,
            },
            _ => return None,
        };
        fields.end().then_some(request)
    }
}

pub fn pass_answer(writer: &mut Writer, answer: &WindowAnswer) {
    window_answer(writer, PASSES, answer);
}

#[cfg(test)]
mod tests {
    use super::*;

    // The client writes the same texts in its tests.
    #[test]
    fn requests_are_read_and_wrong_ones_are_not() {
        let read = PassRequest::read;
        assert_eq!(read("open"), Some(PassRequest::Open));
        assert_eq!(read("look"), Some(PassRequest::Look));
        assert_eq!(read("collect-all"), Some(PassRequest::CollectAll));
        let chest = PassRequest::Collect {
            level: 30,
            is_premium: true,
        };
        assert_eq!(read("collect\t30\t1"), Some(chest));
        let exchange = PassRequest::Exchange {
            week: 0,
            key: "daily-hunt".into(),
            price: 50_000,
        };
        assert_eq!(read("exchange\t0\tdaily-hunt\t50000"), Some(exchange));
        let buy = PassRequest::Buy {
            place: 2,
            price: 250,
        };
        assert_eq!(read("buy\t2\t250"), Some(buy));
        for wrong in [
            "buy\t2",
            "buy\t-1\t250",
            "",
            "dance",
            "open\t1",
            "collect\t30",
            "collect\t-1\t0",
            "collect\t70000\t0",
            "collect\t30\t2",
            "exchange\t1\tkey",
            "exchange\t1\tkey\t-5",
            "exchange\t300\tkey\t5",
        ] {
            assert_eq!(read(wrong), None, "{wrong:?}");
        }
    }
}
