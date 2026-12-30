// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The auctions of characters: what they cost and how long they last.

use serde::Deserialize;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct BazaarRules {
    /// In transferable coins.
    pub fee: u32,
    pub commission_percent: u8,
    /// The client reads it in this size.
    pub minimum_bid: u16,
    pub minimum_days: u16,
    pub maximum_days: u16,
    pub minimum_level: u32,
    pub payment_days: u16,
    /// Whether the window of `OTClient` shows the auctions, and takes bids.
    pub window: bool,
    pub bids: bool,
}

impl BazaarRules {
    /// # Errors
    /// Fails with what is wrong in the text.
    pub fn read(text: &str) -> Result<Self, String> {
        const LONGEST: u16 = 365;
        let rules: Self = toml::from_str(text).map_err(|error| error.to_string())?;
        if rules.commission_percent > 100 {
            return Err("commission_percent goes from 0 to 100".into());
        }
        // The client tells the fee in this size.
        if u16::try_from(rules.fee).is_err() {
            return Err("fee goes up to 65535".into());
        }
        if rules.minimum_bid == 0 {
            return Err("minimum_bid is at least 1".into());
        }
        if rules.minimum_days == 0
            || rules.maximum_days < rules.minimum_days
            || rules.maximum_days > LONGEST
        {
            return Err(format!(
                "an auction lasts from minimum_days, at least 1, to maximum_days, up to {LONGEST}"
            ));
        }
        Ok(rules)
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str = include_str!("../../../data/systems/char-bazaar/char-bazaar.toml");

    #[test]
    fn the_file_of_the_server_is_read() {
        let rules = BazaarRules::read(REAL).unwrap();
        assert_eq!((rules.fee, rules.commission_percent), (50, 12));
        assert_eq!((rules.minimum_bid, rules.minimum_level), (57, 8));
        assert_eq!((rules.minimum_days, rules.maximum_days), (1, 29));
        assert_eq!(rules.payment_days, 7);
        assert!(rules.window && rules.bids);
    }

    #[test]
    fn mistakes_are_told() {
        for (from, to) in [
            ("commission_percent = 12", "commission_percent = 101"),
            ("fee = 50", "fee = 70000"),
            ("fee = 50", "fee = -1"),
            ("minimum_bid = 57", "minimum_bid = 0"),
            ("minimum_days = 1", "minimum_days = 0"),
            ("minimum_days = 1", "minimum_days = 30"),
            ("maximum_days = 29", "maximum_days = 400"),
            ("payment_days = 7", "payment_day = 7"),
            ("bids = true", "bids = 1"),
            ("window = true", ""),
        ] {
            assert!(REAL.contains(from), "{from}");
            assert!(
                BazaarRules::read(&REAL.replacen(from, to, 1)).is_err(),
                "{to}"
            );
        }
    }
}
