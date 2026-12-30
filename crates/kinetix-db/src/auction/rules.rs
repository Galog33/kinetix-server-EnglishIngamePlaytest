// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What comes next for a character on sale, and who pays what. Nothing here
//! touches the database.

const DAY: u64 = 86_400;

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
    /// Only the website does this.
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
    /// Who wins for now, and for how much.
    pub winner: Option<(u32, u32)>,
    pub fee: u32,
    pub commission_percent: u8,
    pub start_at: u64,
    pub end_at: u64,
    pub payment_due_at: u64,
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
        let collect = |(winner, price)| Step::Collect { winner, price };
        match self.state {
            State::Pending if now >= self.start_at => Some(Step::Start),
            State::Running if now >= self.end_at => {
                Some(self.winner.map_or(Step::CloseUnsold, collect))
            }
            State::AwaitingPayment if now >= self.payment_due_at => Some(Step::Annul),
            State::AwaitingPayment => self.winner.map(collect),
            _ => None,
        }
    }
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
mod tests {
    use super::*;

    const SALE: Auction = Auction {
        state: State::Pending,
        character: 1,
        seller: 1,
        winner: None,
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
            winner: Some((2, 57)),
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
