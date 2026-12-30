// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Bids, and sales given up by who made them. The website does the same with
//! the same tables: both lock the auction first and then the accounts, from
//! the lowest number to the highest.

use std::{
    collections::{BTreeMap, BTreeSet},
    time::Instant,
};

use kinetix_core::Coins;
use sqlx::MySqlConnection;

use super::{
    AUCTIONS, Books, TRIES,
    cycle::{lock, write_state},
    kept_by_bids, name_of, reserve,
    rules::{HIGHEST_BID, State, reserve_for},
};
use crate::{Database, purchase, staff, storage::is_deadlock, website};

/// The most an account wants to pay for a character.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Bid {
    pub account: u32,
    pub auction: u32,
    pub limit: u32,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BidAnswer {
    Placed(Placed),
    /// There is no such auction, or the website has none.
    Unknown,
    /// It did not begin, or is over.
    Closed,
    /// Who sells does not bid.
    Own,
    /// The staff looks into the account.
    Frozen,
    TooLow {
        lowest: u32,
    },
    TooHigh,
    TooFewCoins {
        needed: u32,
    },
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Placed {
    /// False if somebody else is willing to pay as much or more.
    pub leads: bool,
    pub price: u32,
    /// Coins that this bid kept aside.
    pub reserved: u32,
    /// Another account that led until now, and has its coins back.
    pub outbid: Option<u32>,
}

/// What came of giving up a sale.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Withdrawal {
    /// With the part of the fee that came back.
    Done { returned: u32 },
    /// There is no such auction, or it is of somebody else.
    Unknown,
    /// Somebody bid already, or it is over.
    TooLate,
    /// The staff looks into the account.
    Frozen,
}

/// The time when something was asked, which goes on while it waits.
#[derive(Clone, Copy, Debug)]
pub struct Asked {
    now: u64,
    since: Instant,
}

impl Asked {
    pub fn at(now: u64) -> Self {
        let since = Instant::now();
        Self { now, since }
    }

    fn now(self) -> u64 {
        self.now.saturating_add(self.since.elapsed().as_secs())
    }
}

pub(crate) async fn place(
    database: &Database,
    bid: Bid,
    asked: Asked,
) -> Result<BidAnswer, sqlx::Error> {
    let website = &database.website;
    if !website::has(website, AUCTIONS).await? {
        return Ok(BidAnswer::Unknown);
    }
    if staff::is_frozen(website, bid.account).await? {
        return Ok(BidAnswer::Frozen);
    }
    let books = Books::open(website).await?;
    let mut tries = 1;
    loop {
        match place_once(database, books, bid, asked).await {
            Err(problem) if tries < TRIES && is_deadlock(&problem) => tries += 1,
            done => return done,
        }
    }
}

async fn place_once(
    database: &Database,
    books: Books,
    Bid {
        account,
        auction: id,
        limit,
    }: Bid,
    asked: Asked,
) -> Result<BidAnswer, sqlx::Error> {
    let mut transaction = database.website.begin().await?;
    let Some(auction) = lock(&mut transaction, id).await? else {
        return Ok(BidAnswer::Unknown);
    };
    // Only now, as it may have ended while this waited for its turn.
    let now = asked.now();
    if !auction.takes_bids(now) {
        return Ok(BidAnswer::Closed);
    }
    if auction.seller == account {
        return Ok(BidAnswer::Own);
    }
    if limit > HIGHEST_BID {
        return Ok(BidAnswer::TooHigh);
    }
    let lowest = auction.lowest_bid(account);
    if limit < lowest {
        return Ok(BidAnswer::TooLow { lowest });
    }
    let Some((name, _)) = name_of(&mut transaction, auction.character).await? else {
        return Ok(BidAnswer::Closed);
    };
    let before = auction.lead;
    let lead = auction.lead_after(account, limit);
    let leads = lead.account == account;
    let outbid = before
        .map(|before| before.account)
        .filter(|other| leads && *other != account);

    let mut accounts = lock_accounts(&mut transaction, [Some(account), outbid]).await?;
    let Some(coins) = accounts.get(&account).copied() else {
        return Ok(BidAnswer::Unknown);
    };
    let kept: BTreeMap<_, _> = kept_by_bids(&mut transaction, id)
        .await?
        .into_iter()
        .collect();
    let kept_by = |account| kept.get(&account).copied().unwrap_or(0);
    let needed = reserve_for(limit).saturating_sub(kept_by(account));
    if coins.transferable < needed {
        return Ok(BidAnswer::TooFewCoins { needed });
    }
    // Who does not lead keeps nothing aside.
    let reserved = if leads { needed } else { 0 };
    sqlx::query(
        "INSERT INTO character_auction_bids (auction_id, account_id, bid_limit, reserved, \
         created_at) VALUES (?, ?, ?, ?, ?)",
    )
    .bind(id)
    .bind(account)
    .bind(limit)
    .bind(reserved)
    .bind(now)
    .execute(&mut *transaction)
    .await?;
    if reserved > 0 {
        let change = i64::from(reserved);
        reserve(&mut transaction, account, (-change, change)).await?;
        let told = format!("Character Auction bid reserve ({name})");
        books.note(&mut transaction, account, -change, told).await?;
    }
    let loser = if leads { outbid } else { Some(account) };
    if let Some(loser) = loser.filter(|loser| kept_by(*loser) > 0) {
        let coins = accounts.remove(&loser).unwrap_or_default();
        let told = format!("Character Auction bid reserve returned ({name})");
        let kept = kept_by(loser);
        unreserve(&mut transaction, books, (loser, coins), kept, Some(told)).await?;
        sqlx::query(
            "UPDATE character_auction_bids SET reserved = 0 \
             WHERE auction_id = ? AND account_id = ?",
        )
        .bind(id)
        .bind(loser)
        .execute(&mut *transaction)
        .await?;
    }
    sqlx::query(
        "UPDATE character_auctions SET bidder_account_id = ?, current_bid = ?, bid_limit = ? \
         WHERE id = ?",
    )
    .bind(lead.account)
    .bind(lead.price)
    .bind(lead.limit)
    .bind(id)
    .execute(&mut *transaction)
    .await?;
    transaction.commit().await?;
    Ok(BidAnswer::Placed(Placed {
        leads,
        price: lead.price,
        reserved,
        outbid,
    }))
}

/// Gives up a sale. The fee comes back only if it did not begin.
pub(crate) async fn withdraw(
    database: &Database,
    (account, auction): (u32, u32),
    asked: Asked,
) -> Result<Withdrawal, sqlx::Error> {
    let website = &database.website;
    if !website::has(website, AUCTIONS).await? {
        return Ok(Withdrawal::Unknown);
    }
    if staff::is_frozen(website, account).await? {
        return Ok(Withdrawal::Frozen);
    }
    let books = Books::open(website).await?;
    let mut tries = 1;
    loop {
        match withdraw_once(database, books, (account, auction), asked).await {
            Err(problem) if tries < TRIES && is_deadlock(&problem) => tries += 1,
            done => return done,
        }
    }
}

async fn withdraw_once(
    database: &Database,
    books: Books,
    (account, id): (u32, u32),
    asked: Asked,
) -> Result<Withdrawal, sqlx::Error> {
    let mut transaction = database.website.begin().await?;
    let auction = lock(&mut transaction, id).await?;
    let Some(auction) = auction.filter(|auction| auction.seller == account) else {
        return Ok(Withdrawal::Unknown);
    };
    let returns_fee = match auction.state {
        State::Pending => true,
        State::Running if auction.lead.is_none() => false,
        _ => return Ok(Withdrawal::TooLate),
    };
    let known = name_of(&mut transaction, auction.character).await?;
    let name = known.map_or_else(|| auction.character.to_string(), |(name, _)| name);
    let accounts = lock_accounts(&mut transaction, [Some(account), None]).await?;
    let coins = accounts.get(&account).copied().unwrap_or_default();
    let told = returns_fee.then(|| format!("Character Auction fee returned ({name})"));
    let taken = unreserve(&mut transaction, books, (account, coins), auction.fee, told).await?;
    write_state(&mut transaction, id, State::Cancelled, (asked.now(), 0)).await?;
    transaction.commit().await?;
    let returned = if returns_fee { taken } else { 0 };
    Ok(Withdrawal::Done { returned })
}

/// The coins of some accounts, which nobody else changes until the end.
async fn lock_accounts(
    connection: &mut MySqlConnection,
    accounts: [Option<u32>; 2],
) -> Result<BTreeMap<u32, Coins>, sqlx::Error> {
    let mut locked = BTreeMap::new();
    for account in accounts.into_iter().flatten().collect::<BTreeSet<_>>() {
        let coins = purchase::read(connection, account, "FOR UPDATE").await?;
        locked.extend(coins.map(|coins| (account, coins)));
    }
    Ok(locked)
}

/// Takes coins out of what an account keeps aside and tells how many. They go
/// back to the account if there is something to tell about it. Never more than
/// are there, or coins would come from nothing.
async fn unreserve(
    connection: &mut MySqlConnection,
    books: Books,
    (account, coins): (u32, Coins),
    amount: u32,
    returned: Option<String>,
) -> Result<u32, sqlx::Error> {
    let taken = amount.min(coins.reserved);
    let change = i64::from(taken);
    let back = if returned.is_some() { change } else { 0 };
    reserve(connection, account, (back, -change)).await?;
    if let Some(told) = returned {
        books.note(connection, account, change, told).await?;
    }
    Ok(taken)
}
