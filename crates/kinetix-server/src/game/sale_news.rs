// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What whoever sells or bids hears about it while playing. The website takes
//! bids too and tells the server nothing: who leads is compared each time the
//! auctions are looked at. The client translates these texts.

use std::collections::HashMap;

use kinetix_db::{Contest, Placed, SaleEvent, SaleNotice};
use kinetix_game::Creature;
use kinetix_protocol::Message;

use super::Game;

/// Who leads each open auction, as far as the server knows.
#[derive(Debug, Default)]
pub struct Contests(HashMap<u32, Contest>);

/// An account that led and does not any more.
#[derive(Debug, PartialEq, Eq)]
pub struct Outbid {
    pub account: u32,
    name: Box<str>,
    price: u32,
}

impl Contests {
    /// Compares all open auctions with what was known. What is not among them
    /// is over.
    pub fn follow(&mut self, now: Vec<Contest>) -> Vec<Outbid> {
        let mut known = std::mem::take(&mut self.0);
        let mut outbid = Vec::new();
        for contest in now {
            let before = known.remove(&contest.auction);
            // Another leader always costs more: with a lower price this was
            // read before a bid that is known already.
            let latest = match before {
                Some(before) if before.price >= contest.price => before,
                Some(before) => {
                    if before.leader > 0 && before.leader != contest.leader {
                        outbid.push(Outbid {
                            account: before.leader,
                            name: contest.name.clone(),
                            price: contest.price,
                        });
                    }
                    contest
                }
                None => contest,
            };
            self.0.insert(latest.auction, latest);
        }
        outbid
    }

    /// Who hears of a bid made here: who it outbid, and who was outbid on the
    /// website since the auctions were last looked at.
    fn note(&mut self, account: u32, auction: u32, placed: Placed) -> Vec<Outbid> {
        // The one who still leads may have changed too, which is seen later.
        let Some(contest) = self.0.get_mut(&auction).filter(|_| placed.leads) else {
            return Vec::new();
        };
        let before = (contest.price < placed.price).then_some(contest.leader);
        let mut accounts: Vec<_> = placed.outbid.into_iter().chain(before).collect();
        accounts.retain(|&other| other > 0 && other != account);
        accounts.dedup();
        if contest.price <= placed.price {
            contest.leader = account;
            contest.price = placed.price;
        }
        let outbid = accounts.into_iter().map(|account| Outbid {
            account,
            name: contest.name.clone(),
            price: placed.price,
        });
        outbid.collect()
    }
}

fn describe(name: &str, event: SaleEvent) -> String {
    match event {
        SaleEvent::Bought { price } => format!(
            "You bought {name} for {price} Tibia Coins. The character is now in your account."
        ),
        SaleEvent::MustPay { price, days } => format!(
            "You won the auction of {name} for {price} Tibia Coins, but you do not have enough \
             of them. The payment is taken as soon as you do, within {days} days."
        ),
        SaleEvent::Forfeited => format!(
            "You did not pay for {name} in time. The auction was cancelled and what was reserved \
             for your bid is lost."
        ),
        SaleEvent::Sold { price, payout } => {
            format!("{name} was sold for {price} Tibia Coins. You received {payout} of them.")
        }
        SaleEvent::AwaitsPayment { price } => format!(
            "The auction of {name} ended at {price} Tibia Coins. You receive your share once the \
             buyer has paid."
        ),
        SaleEvent::Unsold => {
            format!("Nobody bid for {name}. The character is back in your account.")
        }
        SaleEvent::NotPaid => format!(
            "The buyer of {name} did not pay in time. The character is back in your account and \
             the fee was returned."
        ),
        SaleEvent::CalledOff => {
            format!("The auction of {name} was cancelled. Your reserved Tibia Coins were returned.")
        }
    }
}

impl Game {
    fn tell_account(&self, account: u32, text: &str) {
        for id in self.everyone() {
            let is_theirs = {
                let world = self.world.borrow();
                let player = world.creature(id).and_then(Creature::player);
                player.is_some_and(|player| player.account == account)
            };
            if is_theirs {
                self.clients.get().message(id, Message::Event, text);
            }
        }
    }

    fn tell_outbid(&mut self, outbid: Vec<Outbid>) {
        for Outbid {
            account,
            name,
            price,
        } in outbid
        {
            // Its coins are its own again.
            self.look_again(account);
            let text = format!(
                "You were outbid in the auction of {name}. The current bid is {price} Tibia Coins."
            );
            self.tell_account(account, &text);
        }
    }

    pub(super) fn hear_who_leads(&mut self, contests: Vec<Contest>) {
        let outbid = self.sales.contests.follow(contests);
        self.tell_outbid(outbid);
    }

    pub(super) fn tell_of_bid(&mut self, account: u32, auction: u32, placed: Placed) {
        let outbid = self.sales.contests.note(account, auction, placed);
        self.tell_outbid(outbid);
    }

    pub(super) fn tell_of_sales(&self, notices: &[SaleNotice]) {
        for notice in notices {
            self.tell_account(notice.account, &describe(&notice.name, notice.event));
        }
    }
}
