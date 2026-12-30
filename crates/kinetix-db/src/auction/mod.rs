// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Characters on sale. The auctions are in the database of the website, which
//! shows them. The server puts characters there, keeps them out of the world
//! meanwhile, and closes the sales. Both take bids.

mod bid;
mod cycle;
mod rules;
mod shelf;

use kinetix_core::{Coins, StoreEntry};
use sqlx::{AssertSqlSafe, MySqlConnection, MySqlPool, Row};

pub(crate) use bid::{Asked, place, withdraw};
pub use bid::{Bid, BidAnswer, Placed, Withdrawal};
pub(crate) use cycle::run;
pub use rules::{HIGHEST_BID, LEAST_RESERVE, RESERVE_PERCENT};
pub use shelf::{MOST_WATCHED, OpenSales, Past, SalePage, Shelf, Shown, Watched};
pub(crate) use shelf::{character_on_sale, open_sales, shelf, watch, watched};

use crate::{Database, character::number, purchase, staff, storage::is_deadlock, website};

/// How often a transaction is taken again when the database undid it because
/// two waited for each other.
const TRIES: u8 = 3;

const AUCTIONS: &str = "character_auctions";

/// What the sale of a character is announced with.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Highlight {
    Item { type_id: u16, tier: u8, amount: u32 },
    StoreItem { type_id: u16, amount: u32 },
    Text { id: u16, text: String },
}

/// A character to be put on sale.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Listing {
    pub account: u32,
    pub character: u32,
    /// Kept aside from the transferable coins until the sale is over.
    pub fee: u32,
    pub commission_percent: u8,
    pub start_bid: u32,
    /// Unix times.
    pub start_at: u64,
    pub end_at: u64,
    pub highlights: Vec<Highlight>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Listed {
    Done,
    TooFewCoins,
    /// The account sells another one already.
    AnotherOpen,
    /// The staff looks into the account.
    Frozen,
    /// The character is not of the account any more, was not saved, or the
    /// website sells none.
    Refused,
}

/// What only the databases know about a character who may be sold.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Outlook {
    /// Whether the website sells characters at all.
    pub is_offered: bool,
    pub has_open_auction: bool,
    pub coins: Coins,
    pub is_leaving_for_good: bool,
    /// Something of the store that was paid and not delivered.
    pub awaits_purchase: bool,
}

/// What closing the sales changed.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Closed {
    /// Characters who changed hands.
    pub sold: Vec<u32>,
    /// Names of all who did in the last 30 days.
    pub lately: Vec<Box<str>>,
    /// Accounts whose coins changed.
    pub accounts: Vec<u32>,
    /// Every auction that was open before, with the bids of the website too.
    pub contests: Vec<Contest>,
    pub notices: Vec<SaleNotice>,
}

/// Who leads an open auction. Without bids there is no leader and no price.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Contest {
    pub auction: u32,
    pub name: Box<str>,
    pub leader: u32,
    pub price: u32,
}

/// What an account may want to hear about a character on sale.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SaleNotice {
    pub account: u32,
    pub name: Box<str>,
    pub event: SaleEvent,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SaleEvent {
    Bought {
        price: u32,
    },
    /// Won with too few coins.
    MustPay {
        price: u32,
        days: u16,
    },
    /// Won and never paid.
    Forfeited,
    Sold {
        price: u32,
        payout: u32,
    },
    AwaitsPayment {
        price: u32,
    },
    Unsold,
    NotPaid,
    /// For the one who sells and the one who led.
    CalledOff,
}

/// Whether a character is on sale, and so out of the world.
pub(crate) async fn is_on_sale(website: &MySqlPool, character: u32) -> Result<bool, sqlx::Error> {
    if !website::has(website, AUCTIONS).await? {
        return Ok(false);
    }
    let open = sqlx::query(
        "SELECT 1 FROM character_auctions WHERE player_id = ? AND status IN (0, 1, 2) LIMIT 1",
    )
    .bind(character)
    .fetch_optional(website)
    .await?;
    Ok(open.is_some())
}

pub(crate) async fn outlook(
    database: &Database,
    (account, character): (u32, u32),
) -> Result<Outlook, sqlx::Error> {
    let Database { game, website, .. } = database;
    if !website::has(website, AUCTIONS).await? {
        return Ok(Outlook::default());
    }
    let coins = purchase::coins(website, account).await?;
    let exists = async |sql: &'static str, id: u32| {
        let found: i64 = sqlx::query_scalar(sql).bind(id).fetch_one(website).await?;
        Ok::<_, sqlx::Error>(found > 0)
    };
    let has_open_auction = exists(
        "SELECT COUNT(*) FROM character_auctions WHERE seller_account_id = ? \
         AND status IN (0, 1, 2)",
        account,
    )
    .await?;
    let is_leaving_for_good = website::has(website, "character_deletions").await?
        && exists(
            "SELECT COUNT(*) FROM character_deletions WHERE player_id = ?",
            character,
        )
        .await?;
    let paid: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM store_purchases WHERE account_id = ? AND state = 0",
    )
    .bind(account)
    .fetch_one(game)
    .await?;
    Ok(Outlook {
        is_offered: true,
        has_open_auction,
        coins,
        is_leaving_for_good,
        awaits_purchase: paid > 0,
    })
}

/// Puts a character on sale and keeps the fee aside, both or neither. It has
/// to be out of the world and saved.
pub(crate) async fn list(
    database: &Database,
    run: u64,
    listing: &Listing,
) -> Result<Listed, sqlx::Error> {
    let website = &database.website;
    if !website::has(website, AUCTIONS).await? {
        return Ok(Listed::Refused);
    }
    if staff::is_frozen(website, listing.account).await? {
        return Ok(Listed::Frozen);
    }
    let books = Books::open(website).await?;
    let mut tries = 1;
    loop {
        match list_once(database, books, run, listing).await {
            Err(problem) if tries < TRIES && is_deadlock(&problem) => tries += 1,
            done => return done,
        }
    }
}

/// Locks auctions before characters and those before accounts, as bids and
/// the closing of the sales do.
async fn list_once(
    database: &Database,
    books: Books,
    run: u64,
    listing: &Listing,
) -> Result<Listed, sqlx::Error> {
    let mut transaction = database.website.begin().await?;
    // A server that was replaced must not sell who the new one has.
    if !is_latest(&mut transaction, database, run).await? {
        return Ok(Listed::Refused);
    }
    let open: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM character_auctions WHERE (seller_account_id = ? OR player_id = ?) \
         AND status IN (0, 1, 2) FOR UPDATE",
    )
    .bind(listing.account)
    .bind(listing.character)
    .fetch_one(&mut *transaction)
    .await?;
    let name: Option<String> = sqlx::query_scalar(
        "SELECT name FROM players WHERE id = ? AND account_id = ? AND deletion = 0 FOR UPDATE",
    )
    .bind(listing.character)
    .bind(listing.account)
    .fetch_optional(&mut *transaction)
    .await?;
    let Some(name) = name else {
        return Ok(Listed::Refused);
    };
    let Some(coins) = purchase::read(&mut transaction, listing.account, "FOR UPDATE").await? else {
        return Ok(Listed::Refused);
    };
    if open > 0 {
        return Ok(Listed::AnotherOpen);
    }
    if coins.transferable < listing.fee {
        return Ok(Listed::TooFewCoins);
    }
    let fee = i64::from(listing.fee);
    reserve(&mut transaction, listing.account, (-fee, fee)).await?;
    let told = format!("Character Auction fee reserved ({name})");
    books
        .note(&mut transaction, listing.account, -fee, told)
        .await?;
    let done = sqlx::query(
        "INSERT INTO character_auctions (player_id, seller_account_id, status, start_bid, fee, \
         commission_percent, created_at, start_at, end_at) \
         VALUES (?, ?, 0, ?, ?, ?, UNIX_TIMESTAMP(), ?, ?)",
    )
    .bind(listing.character)
    .bind(listing.account)
    .bind(listing.start_bid)
    .bind(listing.fee)
    .bind(listing.commission_percent)
    .bind(listing.start_at)
    .bind(listing.end_at)
    .execute(&mut *transaction)
    .await?;
    let auction = done.last_insert_id();
    write_highlights(&mut transaction, auction, &listing.highlights).await?;
    transaction.commit().await?;
    Ok(Listed::Done)
}

async fn write_highlights(
    connection: &mut MySqlConnection,
    auction: u64,
    highlights: &[Highlight],
) -> Result<(), sqlx::Error> {
    for (position, highlight) in (0_u8..).zip(highlights) {
        let (kind, item, id, text) = match highlight {
            Highlight::Item {
                type_id,
                tier,
                amount,
            } => (0_u8, (*type_id, *tier, *amount), 0, ""),
            Highlight::StoreItem { type_id, amount } => (1, (*type_id, 0, *amount), 0, ""),
            Highlight::Text { id, text } => (2, (0, 0, 0), *id, &**text),
        };
        let [category, _] = id.to_be_bytes();
        sqlx::query(
            "INSERT INTO character_auction_highlights (auction_id, kind, position, item_id, \
             tier, amount, highlight_id, category, text) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
        )
        .bind(auction)
        .bind(kind)
        .bind(position)
        .bind(item.0)
        .bind(item.1)
        .bind(item.2)
        .bind(id)
        .bind(category)
        .bind(text)
        .execute(&mut *connection)
        .await?;
    }
    Ok(())
}

/// Whether no server was started after this one. None can be until the
/// transaction ends.
async fn is_latest(
    connection: &mut MySqlConnection,
    database: &Database,
    run: u64,
) -> Result<bool, sqlx::Error> {
    let game = &*database.game_name;
    let query = format!("SELECT id FROM {game}.server_runs ORDER BY id DESC LIMIT 1 FOR SHARE");
    let latest: u32 = sqlx::query_scalar(AssertSqlSafe(query))
        .fetch_one(connection)
        .await?;
    Ok(u64::from(latest) == run)
}

/// Adds to the transferable and to the reserved coins of an account, or takes
/// from them. The database refuses a result below zero.
async fn reserve(
    connection: &mut MySqlConnection,
    account: u32,
    (transferable, reserved): (i64, i64),
) -> Result<(), sqlx::Error> {
    sqlx::query(
        "UPDATE accounts SET coins_transferable = CAST(coins_transferable AS SIGNED) + ?, \
         coins_reserved = CAST(coins_reserved AS SIGNED) + ? WHERE id = ?",
    )
    .bind(transferable)
    .bind(reserved)
    .bind(account)
    .execute(connection)
    .await?;
    Ok(())
}

/// Where the movements of coins are written. The statement of the staff is
/// written along with that of the player if the website has it, as it does
/// so with every bid.
#[derive(Clone, Copy)]
struct Books {
    has_statement: bool,
}

impl Books {
    async fn open(website: &MySqlPool) -> Result<Self, sqlx::Error> {
        let has_statement = website::has(website, "coins_transactions").await?;
        Ok(Self { has_statement })
    }

    async fn note(
        self,
        connection: &mut MySqlConnection,
        account: u32,
        amount: i64,
        description: String,
    ) -> Result<(), sqlx::Error> {
        const ADDED: u8 = 1;
        const TAKEN: u8 = 2;
        const TRANSFERABLE: u8 = 3;
        if amount == 0 {
            return Ok(());
        }
        if self.has_statement {
            sqlx::query(
                "INSERT INTO coins_transactions (account_id, type, coin_type, amount, \
                 description) VALUES (?, ?, ?, ?, ?)",
            )
            .bind(account)
            .bind(if amount < 0 { TAKEN } else { ADDED })
            .bind(TRANSFERABLE)
            .bind(amount.unsigned_abs())
            .bind(&description)
            .execute(&mut *connection)
            .await?;
        }
        let entry = StoreEntry {
            currency: 1,
            amount: i32::try_from(amount).unwrap_or(if amount < 0 { i32::MIN } else { i32::MAX }),
            description,
            ..StoreEntry::default()
        };
        purchase::note(connection, account, &entry).await.map(drop)
    }
}

/// What the bids of each account still keep aside, in order of account.
async fn kept_by_bids(
    connection: &mut MySqlConnection,
    auction: u32,
) -> Result<Vec<(u32, u32)>, sqlx::Error> {
    let rows = sqlx::query(
        "SELECT account_id, CAST(SUM(reserved) AS SIGNED) AS kept FROM character_auction_bids \
         WHERE auction_id = ? GROUP BY account_id HAVING kept > 0 ORDER BY account_id",
    )
    .bind(auction)
    .fetch_all(connection)
    .await?;
    let kept = rows.iter();
    kept.map(|row| Ok((number(row, "account_id")?, number(row, "kept")?)))
        .collect()
}

async fn name_of(
    connection: &mut MySqlConnection,
    character: u32,
) -> Result<Option<(String, u32)>, sqlx::Error> {
    let row = sqlx::query(
        "SELECT name, account_id FROM players WHERE id = ? AND deletion = 0 FOR UPDATE",
    )
    .bind(character)
    .fetch_optional(connection)
    .await?;
    row.map(|row| Ok((row.try_get("name")?, number(&row, "account_id")?)))
        .transpose()
}
