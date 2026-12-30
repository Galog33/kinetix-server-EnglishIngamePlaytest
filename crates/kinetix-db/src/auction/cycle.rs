// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Begins and closes the sales whose time has come. Each step is one
//! transaction that begins by locking the auction and reading it again: one
//! that was interrupted is taken whole the next time, and none is taken twice.

use std::collections::BTreeMap;

use kinetix_core::Coins;
use sqlx::{AssertSqlSafe, MySqlConnection, MySqlPool, Row};
use tracing::{error, info};

use super::{
    AUCTIONS, Books, Closed, Contest, SaleEvent, SaleNotice, TRIES, is_latest, kept_by_bids,
    name_of, reserve,
    rules::{Auction, Lead, Settlement, State, Step, payment_due, settle},
};
use crate::{
    Database,
    character::{invalid, number},
    purchase,
    storage::is_deadlock,
    website,
};

/// ASSUMED(15.40): the official server gives the hirelings of who is sold "a
/// new generated name". Which ones it has is not known.
const MEN: [&str; 8] = [
    "Aldric", "Bertram", "Cedric", "Dunstan", "Edmund", "Godfrey", "Hadrian", "Osric",
];
const WOMEN: [&str; 8] = [
    "Adela", "Beatrix", "Cecily", "Edith", "Elinor", "Isolde", "Matilda", "Rowena",
];

/// Takes every step that is due. A sale that fails waits for the next time and
/// does not hold the others.
pub(crate) async fn run(database: &Database, run: u64, now: u64) -> Result<Closed, sqlx::Error> {
    let mut closed = Closed::default();
    if !website::has(&database.website, AUCTIONS).await? {
        return Ok(closed);
    }
    let books = Books::open(&database.website).await?;
    let held = held(&database.website).await?;
    closed.contests = contests(&database.website).await?;
    let open: Vec<_> = closed.contests.iter().map(|it| it.auction).collect();
    for id in open {
        let sale = Sale {
            run,
            id,
            held: held.as_ref().map(|held| held.contains(&id)),
        };
        // One that begins may be over already, if the server was closed long.
        while match insist(database, books, sale, now, &mut closed).await {
            Ok(goes_on) => goes_on,
            Err(problem) => {
                error!("the auction {id} waits: {problem}");
                false
            }
        } {}
    }
    closed.lately = sold_lately(database, now).await?;
    closed.accounts.sort_unstable();
    closed.accounts.dedup();
    Ok(closed)
}

/// The client warns of these for 30 days.
async fn sold_lately(database: &Database, now: u64) -> Result<Vec<Box<str>>, sqlx::Error> {
    const WARNED: u64 = 30 * 86_400;
    let game = &*database.game_name;
    let query = format!(
        "SELECT DISTINCT c.name FROM character_auctions a \
         JOIN {game}.characters c ON c.id = a.player_id \
         WHERE a.status = ? AND a.current_bid > 0 AND a.finished_at > ?"
    );
    let names: Vec<String> = sqlx::query_scalar(AssertSqlSafe(query))
        .bind(State::Finished as u8)
        .bind(now.saturating_sub(WARNED))
        .fetch_all(&database.website)
        .await?;
    Ok(names.into_iter().map(Into::into).collect())
}

/// Every open auction, also of who is gone.
async fn contests(website: &MySqlPool) -> Result<Vec<Contest>, sqlx::Error> {
    let rows = sqlx::query(
        "SELECT a.id, COALESCE(a.bidder_account_id, 0) AS bidder, a.current_bid, \
         COALESCE(p.name, '') AS name FROM character_auctions a \
         LEFT JOIN players p ON p.id = a.player_id WHERE a.status IN (0, 1, 2) ORDER BY a.id",
    )
    .fetch_all(website)
    .await?;
    let contests = rows.iter().map(|row| {
        Ok(Contest {
            auction: number(row, "id")?,
            name: row.try_get::<String, _>("name")?.into(),
            leader: number(row, "bidder")?,
            price: number(row, "current_bid")?,
        })
    });
    contests.collect()
}

/// An open auction, as it is looked at.
#[derive(Clone, Copy)]
struct Sale {
    /// Of the server.
    run: u64,
    id: u32,
    /// Whether the staff seemed to look into who sells or who wins. Nothing if
    /// the website never does.
    held: Option<bool>,
}

/// The open auctions of accounts the staff looks into.
async fn held(website: &MySqlPool) -> Result<Option<Vec<u32>>, sqlx::Error> {
    if !website::has(website, "account_freezes").await? {
        return Ok(None);
    }
    sqlx::query_scalar(
        "SELECT id FROM character_auctions WHERE status IN (0, 1, 2) AND EXISTS \
         (SELECT 1 FROM account_freezes WHERE lifted_at IS NULL \
         AND account_id IN (seller_account_id, bidder_account_id))",
    )
    .fetch_all(website)
    .await
    .map(Some)
}

/// Whether the staff looks into who sells or into who wins for now.
async fn is_held(connection: &mut MySqlConnection, auction: &Auction) -> Result<bool, sqlx::Error> {
    let winner = auction.lead.map_or(auction.seller, |lead| lead.account);
    let found: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM account_freezes WHERE lifted_at IS NULL AND account_id IN (?, ?)",
    )
    .bind(auction.seller)
    .bind(winner)
    .fetch_one(connection)
    .await?;
    Ok(found > 0)
}

async fn insist(
    database: &Database,
    books: Books,
    sale: Sale,
    now: u64,
    closed: &mut Closed,
) -> Result<bool, sqlx::Error> {
    let mut tries = 1;
    loop {
        match step(database, books, sale, now, closed).await {
            Err(problem) if tries < TRIES && is_deadlock(&problem) => tries += 1,
            done => return done,
        }
    }
}

/// Takes the next step of an auction. True if there may be another one.
async fn step(
    database: &Database,
    books: Books,
    Sale { run, id, held }: Sale,
    now: u64,
    closed: &mut Closed,
) -> Result<bool, sqlx::Error> {
    let mut transaction = database.website.begin().await?;
    if !is_latest(&mut transaction, database, run).await? {
        return Ok(false);
    }
    let Some(auction) = lock(&mut transaction, id).await? else {
        return Ok(false);
    };
    let due = auction.next_step(now);
    let suspected = held.unwrap_or(false);
    if due.is_none() && !suspected {
        return Ok(false);
    }
    // Looked at again now that no bid can come, and always before coins move.
    let calls_off = held.is_some() && is_held(&mut transaction, &auction).await?;
    let step = match due {
        _ if calls_off => Step::CallOff,
        Some(step) => step,
        None => return Ok(false),
    };
    if step == Step::Start {
        write_state(&mut transaction, id, State::Running, (0, 0)).await?;
        transaction.commit().await?;
        info!("the auction {id} began");
        return Ok(true);
    }
    let known = name_of(&mut transaction, auction.character).await?;
    let is_there = known
        .as_ref()
        .is_some_and(|(_, owner)| *owner == auction.seller);
    let name = known.map(|(name, _)| name);
    let mut till = Till::open(&mut transaction, id, &auction).await?;
    till.name = name.unwrap_or_else(|| auction.character.to_string());
    let leader = auction.lead.map(|lead| lead.account);
    // What who sells hears, and who won.
    let (state, sold_to, events) = match step {
        Step::Collect { winner, price } if is_there && till.has(winner) => {
            let paid = till.collect(&auction, (winner, price));
            match (paid, auction.state) {
                (Some(Settlement { payout, .. }), _) => (
                    State::Finished,
                    Some(winner),
                    [
                        SaleEvent::Sold { price, payout },
                        SaleEvent::Bought { price },
                    ],
                ),
                // It waits already.
                (None, State::AwaitingPayment) => return Ok(false),
                (None, _) => {
                    let days = database.payment_days;
                    (
                        State::AwaitingPayment,
                        None,
                        [
                            SaleEvent::AwaitsPayment { price },
                            SaleEvent::MustPay { price, days },
                        ],
                    )
                }
            }
        }
        // Neither who sells nor who won did anything wrong (FAQ 201).
        Step::Collect { .. } => {
            error!("auction {id}: the character or the winner is gone");
            till.give_back(None);
            till.return_fee(&auction);
            (State::Annulled, None, [SaleEvent::CalledOff; 2])
        }
        Step::CallOff => {
            info!("auction {id}: the staff looks into who sells or who wins");
            till.give_back(None);
            till.return_fee(&auction);
            (State::Annulled, None, [SaleEvent::CalledOff; 2])
        }
        // Who sells gets the fee back (FAQ 200 and 201).
        // ASSUMED(15.40): nobody gets what the winner loses.
        Step::Annul => {
            till.give_back(leader);
            till.return_fee(&auction);
            let events = [SaleEvent::NotPaid, SaleEvent::Forfeited];
            (State::Annulled, None, events)
        }
        Step::CloseUnsold | Step::Start => {
            till.give_back(None);
            till.take_fee(&auction);
            // There is nobody else to hear it.
            (State::Finished, None, [SaleEvent::Unsold; 2])
        }
    };
    let name: Box<str> = till.name.as_str().into();
    let accounts = till.close(&mut transaction, books, id, state).await?;
    if let Some(buyer) = sold_to {
        hand_over(&mut transaction, database, &auction, buyer).await?;
    }
    let times = match state {
        State::AwaitingPayment => (0, payment_due(now, database.payment_days)),
        _ => (now, 0),
    };
    write_state(&mut transaction, id, state, times).await?;
    transaction.commit().await?;
    info!("the auction {id} is now {state:?}");
    closed.accounts.extend(accounts);
    let hear = [Some(auction.seller), leader];
    let heard = hear.into_iter().zip(events);
    closed.notices.extend(heard.filter_map(|(account, event)| {
        Some(SaleNotice {
            account: account?,
            name: name.clone(),
            event,
        })
    }));
    if sold_to.is_some() {
        closed.sold.push(auction.character);
    }
    Ok(false)
}

pub(super) async fn lock(
    connection: &mut MySqlConnection,
    id: u32,
) -> Result<Option<Auction>, sqlx::Error> {
    let row = sqlx::query(
        "SELECT player_id, seller_account_id, status, start_bid, current_bid, bid_limit, \
         COALESCE(bidder_account_id, 0) AS bidder, fee, commission_percent, start_at, end_at, payment_due_at FROM character_auctions \
         WHERE id = ? FOR UPDATE",
    )
    .bind(id)
    .fetch_optional(connection)
    .await?;
    let Some(row) = row else { return Ok(None) };
    let state = State::from_number(number(&row, "status")?);
    let price: u32 = number(&row, "current_bid")?;
    let account: u32 = number(&row, "bidder")?;
    let limit = number(&row, "bid_limit")?;
    Ok(Some(Auction {
        state: state.ok_or_else(|| invalid("status", "unknown state of an auction"))?,
        character: number(&row, "player_id")?,
        seller: number(&row, "seller_account_id")?,
        start_bid: number(&row, "start_bid")?,
        lead: (account > 0 && price > 0).then_some(Lead {
            account,
            price,
            limit,
        }),
        fee: number(&row, "fee")?,
        commission_percent: number(&row, "commission_percent")?,
        start_at: number(&row, "start_at")?,
        end_at: number(&row, "end_at")?,
        payment_due_at: number(&row, "payment_due_at")?,
    }))
}

pub(super) async fn write_state(
    connection: &mut MySqlConnection,
    id: u32,
    state: State,
    (finished_at, payment_due_at): (u64, u64),
) -> Result<(), sqlx::Error> {
    // When it had to be paid stays known.
    sqlx::query(
        "UPDATE character_auctions SET status = ?, finished_at = ?, \
         payment_due_at = GREATEST(payment_due_at, ?) WHERE id = ?",
    )
    .bind(state as u8)
    .bind(finished_at)
    .bind(payment_due_at)
    .bind(id)
    .execute(connection)
    .await?;
    Ok(())
}

/// The accounts of an auction, locked, and what changes about their coins.
#[derive(Debug)]
struct Till {
    name: String,
    /// What there is, by account.
    coins: BTreeMap<u32, Coins>,
    /// What each account keeps aside for its bids.
    kept: BTreeMap<u32, u32>,
    /// Changes of transferable and of reserved coins.
    changes: BTreeMap<u32, (i64, i64)>,
    notes: Vec<(u32, i64, String)>,
}

impl Till {
    async fn open(
        connection: &mut MySqlConnection,
        id: u32,
        auction: &Auction,
    ) -> Result<Self, sqlx::Error> {
        let kept = kept_by_bids(connection, id).await?;
        let mut accounts: Vec<_> = kept.iter().map(|(account, _)| *account).collect();
        accounts.push(auction.seller);
        accounts.extend(auction.lead.map(|lead| lead.account));
        // In order, so that two servers never wait for each other.
        accounts.sort_unstable();
        accounts.dedup();
        let mut coins = BTreeMap::new();
        for account in accounts {
            let known = purchase::read(connection, account, "FOR UPDATE").await?;
            coins.extend(known.map(|known| (account, known)));
        }
        Ok(Self {
            name: String::new(),
            coins,
            kept: kept.into_iter().collect(),
            changes: BTreeMap::new(),
            notes: Vec::new(),
        })
    }

    fn has(&self, account: u32) -> bool {
        self.coins.contains_key(&account)
    }

    /// Takes reserved coins out and tells how many there were. Never more than
    /// the account has, or coins would come from nothing.
    fn release(&mut self, account: u32, amount: u32) -> u32 {
        let Some(coins) = self.coins.get_mut(&account) else {
            return 0;
        };
        let taken = amount.min(coins.reserved);
        if taken < amount {
            error!("account {account} should have {amount} coins aside and has {taken}");
        }
        coins.reserved -= taken;
        self.changes.entry(account).or_default().1 -= i64::from(taken);
        taken
    }

    fn add(&mut self, account: u32, amount: i64) {
        if self.has(account) {
            self.changes.entry(account).or_default().0 += amount;
        }
    }

    fn note(&mut self, account: u32, amount: u32, takes: bool, told: String) {
        let amount = i64::from(amount);
        let amount = if takes { -amount } else { amount };
        if self.has(account) {
            self.notes.push((account, amount, told));
        }
    }

    /// Ends the reserves of every bid. All but one of the accounts, if one is
    /// told, get the coins back.
    fn give_back(&mut self, except: Option<u32>) {
        for (account, kept) in std::mem::take(&mut self.kept) {
            let taken = self.release(account, kept);
            if Some(account) != except {
                self.add(account, taken.into());
                self.note_returned(account, taken);
            }
        }
    }

    fn note_returned(&mut self, account: u32, amount: u32) {
        let told = format!("Character Auction bid reserve returned ({})", self.name);
        self.note(account, amount, false, told);
    }

    fn take_fee(&mut self, auction: &Auction) {
        self.release(auction.seller, auction.fee);
    }

    fn return_fee(&mut self, auction: &Auction) {
        let taken = self.release(auction.seller, auction.fee);
        self.add(auction.seller, taken.into());
        let told = format!("Character Auction fee returned ({})", self.name);
        self.note(auction.seller, taken, false, told);
    }

    /// The price goes from who won to who sells. Nothing, but giving the others
    /// theirs back, if the winner has too few coins.
    fn collect(&mut self, auction: &Auction, (winner, price): (u32, u32)) -> Option<Settlement> {
        let kept = self.kept.remove(&winner).unwrap_or(0);
        self.give_back(None);
        let coins = self.coins.get(&winner).copied().unwrap_or_default();
        // The fee of another sale may be aside in the same account, but what
        // was kept for this one is told by its bids.
        let kept = kept.min(coins.reserved);
        let shares = settle(price, auction.commission_percent, kept, coins.transferable);
        let Some(shares) = shares else {
            self.kept.insert(winner, kept);
            return None;
        };
        self.release(winner, kept);
        let change = i64::from(shares.back) - i64::from(shares.charge);
        self.add(winner, change);
        // They read of all they had kept aside and of the whole price.
        self.note_returned(winner, kept);
        let name = self.name.clone();
        let won = format!("Character Auction won ({name})");
        self.note(winner, price, true, won);
        self.take_fee(auction);
        self.add(auction.seller, shares.payout.into());
        let sold = format!(
            "Character Auction sold ({name}), {} Tibia Coins commission kept",
            shares.commission
        );
        self.note(auction.seller, shares.payout, false, sold);
        Some(shares)
    }

    /// Writes all of it and tells whose coins changed.
    async fn close(
        self,
        connection: &mut MySqlConnection,
        books: Books,
        id: u32,
        state: State,
    ) -> Result<Vec<u32>, sqlx::Error> {
        let mut accounts = Vec::new();
        for (account, change) in self.changes {
            reserve(connection, account, change).await?;
            accounts.push(account);
        }
        for (account, amount, told) in self.notes {
            books.note(connection, account, amount, told).await?;
        }
        // Only who still has to pay keeps something.
        let waits = match state {
            State::AwaitingPayment => self.kept.keys().next().copied(),
            _ => None,
        };
        sqlx::query(
            "UPDATE character_auction_bids SET reserved = 0 \
             WHERE auction_id = ? AND account_id <> ?",
        )
        .bind(id)
        .bind(waits.unwrap_or(0))
        .execute(connection)
        .await?;
        Ok(accounts)
    }
}

/// Moves a character to the account that bought it, in both databases.
async fn hand_over(
    connection: &mut MySqlConnection,
    database: &Database,
    auction: &Auction,
    buyer: u32,
) -> Result<(), sqlx::Error> {
    let character = auction.character;
    let game = &*database.game_name;
    sqlx::query("UPDATE players SET account_id = ? WHERE id = ?")
        .bind(buyer)
        .bind(character)
        .execute(&mut *connection)
        .await?;
    // Whether it was hidden or the main one was the choice of who sold it.
    if website::has(&database.website, "character_options").await? {
        sqlx::query("DELETE FROM character_options WHERE player_id = ?")
            .bind(character)
            .execute(&mut *connection)
            .await?;
    }
    let moved = format!("UPDATE {game}.characters SET account_id = ? WHERE id = ?");
    sqlx::query(AssertSqlSafe(moved))
        .bind(buyer)
        .bind(character)
        .execute(&mut *connection)
        .await?;
    for table in ["guild_members", "guild_invitations", "guild_applications"] {
        let left = format!("DELETE FROM {game}.{table} WHERE character_id = ?");
        sqlx::query(AssertSqlSafe(left))
            .bind(character)
            .execute(&mut *connection)
            .await?;
    }
    // Nobody is a friend of itself.
    let friend =
        format!("DELETE FROM {game}.account_friends WHERE account_id = ? AND character_id = ?");
    sqlx::query(AssertSqlSafe(friend))
        .bind(buyer)
        .bind(character)
        .execute(&mut *connection)
        .await?;
    // Who is sold is married no more, nor is who it was married to. Scripts
    // keep it under these names.
    let divorce = format!(
        "DELETE FROM {game}.world_data WHERE name = ? \
         OR (name LIKE 'wedding.%' AND JSON_EXTRACT(value, '$.spouse') = ?)"
    );
    sqlx::query(AssertSqlSafe(divorce))
        .bind(format!("wedding.{character}"))
        .bind(character)
        .execute(&mut *connection)
        .await?;
    rename_hirelings(connection, game, character).await
}

async fn rename_hirelings(
    connection: &mut MySqlConnection,
    game: &str,
    character: u32,
) -> Result<(), sqlx::Error> {
    let lamps = format!(
        "SELECT id, COALESCE(JSON_EXTRACT(attributes, '$.\"hireling.male\"') = TRUE, FALSE) \
         AS is_male FROM {game}.items WHERE character_id = ? \
         AND JSON_CONTAINS_PATH(attributes, 'one', '$.\"hireling.name\"') ORDER BY id"
    );
    let rows = sqlx::query(AssertSqlSafe(lamps))
        .bind(character)
        .fetch_all(&mut *connection)
        .await?;
    // Far apart from the start, so that not every buyer gets the same names.
    let first = usize::try_from(character).unwrap_or(0);
    for (index, row) in rows.iter().enumerate() {
        let id: u64 = number(row, "id")?;
        let is_male = number::<i64>(row, "is_male")? != 0;
        let names = if is_male { &MEN } else { &WOMEN };
        let name = names.iter().cycle().nth((first + index) % names.len());
        let renamed = format!(
            "UPDATE {game}.items SET attributes = \
             JSON_SET(attributes, '$.\"hireling.name\"', ?) WHERE id = ?"
        );
        sqlx::query(AssertSqlSafe(renamed))
            .bind(name)
            .bind(id)
            .execute(&mut *connection)
            .await?;
    }
    Ok(())
}
