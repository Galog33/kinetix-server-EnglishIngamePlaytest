// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What comes next for a character on sale, and who pays what. Nothing here
//! touches the database.

const DAY: u64 = 86_400;

/// Of the most a bid may cost, how much is kept aside at once, in a hundred
/// and rounded up, and the least it may be (FAQ 192). The website has the same
/// numbers, and `bids.json` is tested in both.
pub const RESERVE_PERCENT: u32 = 10;
pub const LEAST_RESERVE: u32 = 51;
/// ASSUMED(15.40): the most anyone may bid.
pub const HIGHEST_BID: u32 = 999_999_999;

/// The numbers the website shares.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(u8)]
pub enum State {
    /// Waits for the server save that begins it.
    Pending = 0,
    Running = 1,
    /// It ended with a winner who has too few coins.
    AwaitingPayment = 2,
    Finished = 3,
    /// Who sold it gave up.
    Cancelled = 4,
    Annulled = 5,
}

impl State {
    pub const fn from_number(number: u8) -> Option<Self> {
        Some(match number {
            0 => Self::Pending,
            1 => Self::Running,
            2 => Self::AwaitingPayment,
            3 => Self::Finished,
            4 => Self::Cancelled,
            5 => Self::Annulled,
            _ => return None,
        })
    }
}

/// An auction, as it is written.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Auction {
    pub state: State,
    pub character: u32,
    pub seller: u32,
    pub start_bid: u32,
    /// Who wins for now.
    pub lead: Option<Lead>,
    pub fee: u32,
    pub commission_percent: u8,
    pub start_at: u64,
    pub end_at: u64,
    pub payment_due_at: u64,
}

/// The best bid. The price goes up only as far as others make it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Lead {
    pub account: u32,
    pub price: u32,
    pub limit: u32,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Step {
    Start,
    CloseUnsold,
    /// The winner pays, if it can.
    Collect {
        winner: u32,
        price: u32,
    },
    /// Nobody paid in time.
    Annul,
    /// The staff looks into one of the accounts. Never told by the time.
    CallOff,
}

impl Auction {
    pub fn next_step(&self, now: u64) -> Option<Step> {
        let collect = |lead: Lead| Step::Collect {
            winner: lead.account,
            price: lead.price,
        };
        match self.state {
            State::Pending if now >= self.start_at => Some(Step::Start),
            State::Running if now >= self.end_at => {
                Some(self.lead.map_or(Step::CloseUnsold, collect))
            }
            State::AwaitingPayment if now >= self.payment_due_at => Some(Step::Annul),
            State::AwaitingPayment => self.lead.map(collect),
            _ => None,
        }
    }

    pub fn takes_bids(&self, now: u64) -> bool {
        self.state == State::Running && (self.start_at..self.end_at).contains(&now)
    }

    /// The least an account may bid. Who leads only raises its own limit.
    pub fn lowest_bid(&self, account: u32) -> u32 {
        match self.lead {
            None => self.start_bid,
            Some(lead) if lead.account == account => lead.limit.saturating_add(1),
            Some(lead) => lead.price.saturating_add(1),
        }
    }

    /// Who leads once an account bids no less than it may.
    pub fn lead_after(&self, account: u32, limit: u32) -> Lead {
        match self.lead {
            None => Lead {
                account,
                price: self.start_bid,
                limit,
            },
            Some(lead) if lead.account == account => Lead { limit, ..lead },
            Some(lead) if limit > lead.limit => Lead {
                account,
                price: lead.limit.saturating_add(1).min(limit),
                limit,
            },
            // ASSUMED(15.40): of two that offer the same, the first one leads.
            Some(lead) => Lead {
                price: limit.saturating_add(1).min(lead.limit),
                ..lead
            },
        }
    }
}

/// What has to be kept aside in all for a bid of so much.
pub fn reserve_for(limit: u32) -> u32 {
    let share = (u64::from(limit) * u64::from(RESERVE_PERCENT)).div_ceil(100);
    // Not more than the limit, which fits.
    u32::try_from(share).unwrap_or(limit).max(LEAST_RESERVE)
}

/// When a winner who cannot pay loses the character.
pub fn payment_due(now: u64, days: u16) -> u64 {
    now + u64::from(days) * DAY
}

/// How the price of a sale is shared.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Settlement {
    /// Of what was reserved, what pays and what goes back.
    pub from_reserve: u32,
    pub back: u32,
    /// What is still missing, from the coins of the winner.
    pub charge: u32,
    pub commission: u32,
    pub payout: u32,
}

/// Nothing if the winner has too few coins.
pub fn settle(price: u32, percent: u8, reserved: u32, coins: u32) -> Option<Settlement> {
    let from_reserve = reserved.min(price);
    let charge = price - from_reserve;
    if charge > coins {
        return None;
    }
    let commission = u64::from(price) * u64::from(percent.min(100)) / 100;
    // Not more than the price, which fits.
    let commission = u32::try_from(commission).unwrap_or(price);
    Some(Settlement {
        from_reserve,
        back: reserved - from_reserve,
        charge,
        commission,
        payout: price - commission,
    })
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const SALE: Auction = Auction {
        state: State::Pending,
        character: 1,
        seller: 1,
        start_bid: 57,
        lead: None,
        fee: 50,
        commission_percent: 12,
        start_at: 100,
        end_at: 200,
        payment_due_at: 0,
    };

    #[test]
    fn an_auction_goes_from_one_state_to_the_next() {
        assert_eq!(SALE.next_step(99), None);
        assert_eq!(SALE.next_step(100), Some(Step::Start));
        let running = Auction {
            state: State::Running,
            ..SALE
        };
        assert_eq!(running.next_step(199), None);
        assert_eq!(running.next_step(200), Some(Step::CloseUnsold));
        let won = Auction {
            lead: Some(Lead {
                account: 2,
                price: 57,
                limit: 90,
            }),
            ..running
        };
        let collect = Some(Step::Collect {
            winner: 2,
            price: 57,
        });
        assert_eq!(won.next_step(200), collect);
        let unpaid = Auction {
            state: State::AwaitingPayment,
            payment_due_at: 300,
            ..won
        };
        assert_eq!(unpaid.next_step(299), collect);
        assert_eq!(unpaid.next_step(300), Some(Step::Annul));
        for state in [State::Finished, State::Cancelled, State::Annulled] {
            assert_eq!(Auction { state, ..won }.next_step(u64::MAX), None);
        }
    }

    #[test]
    fn bids_go_as_on_the_website() {
        let cases: Vec<[u32; 11]> = serde_json::from_str(include_str!("bids.json")).unwrap();
        assert!(cases.len() > 50);
        for case in cases {
            let [start_bid, account, price, limit, bidder, bid, expected @ ..] = case;
            let lead = (account > 0).then_some(Lead {
                account,
                price,
                limit,
            });
            let auction = Auction {
                start_bid,
                lead,
                ..SALE
            };
            let after = auction.lead_after(bidder, bid);
            let found = [
                auction.lowest_bid(bidder),
                after.account,
                after.price,
                after.limit,
                reserve_for(bid),
            ];
            assert_eq!(found, expected, "{case:?}");
        }
    }

    #[test]
    fn bids_are_taken_from_the_first_second_to_the_last() {
        let running = Auction {
            state: State::Running,
            ..SALE
        };
        let open = [99, 100, 199, 200].map(|now| running.takes_bids(now));
        assert_eq!(open, [false, true, true, false]);
        assert!(!SALE.takes_bids(150));
    }

    #[test]
    fn no_coin_appears_or_is_lost_in_a_sale() {
        for price in [57, 58, 99, 1000, 999_999_999, u32::MAX] {
            for reserved in [0, 51, price / 10, price, price.saturating_add(9)] {
                let Some(it) = settle(price, 12, reserved, u32::MAX) else {
                    panic!("{price} was not paid");
                };
                assert_eq!(it.from_reserve + it.charge, price);
                assert_eq!(it.commission + it.payout, price);
                assert_eq!(it.from_reserve + it.back, reserved);
            }
        }
        // Rounded down, in favor of who sells.
        assert_eq!(settle(57, 12, 51, 6).map(|it| it.commission), Some(6));
        assert_eq!(settle(57, 12, 51, 5), None);
        assert_eq!(settle(10, 255, 10, 0).map(|it| it.payout), Some(0));
    }
}
