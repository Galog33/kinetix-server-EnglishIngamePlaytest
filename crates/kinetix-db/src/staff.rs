// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the staff does: who may not come in any more, and a note of every
//! command it used.

use std::{
    net::IpAddr,
    time::{SystemTime, UNIX_EPOCH},
};

use kinetix_core::Position;
use sqlx::{AssertSqlSafe, MySqlConnection, MySqlPool, QueryBuilder};

use crate::{Database, website};

const DAY: i64 = 24 * 60 * 60;
/// Letters that fit in the tables.
const LONGEST: usize = 255;

/// Keeps an account out, whichever of its characters is named.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Ban {
    pub name: String,
    /// Zero for good.
    pub days: u16,
    pub reason: String,
    /// Who decides it, by number and rank.
    pub by: (u32, u8),
    /// Nobody may come in from here either.
    pub address: Option<IpAddr>,
}

/// What became of a ban.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Ruling {
    /// `days` are the ones it lasts from now; zero means for good.
    Banned {
        account: u32,
        name: String,
        days: u32,
    },
    /// It is banned for good already.
    BannedForGood { name: String },
    /// The account is of someone of the same rank or above.
    TooHigh,
    /// No character has the name.
    Nobody,
}

/// Why someone may not come in.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Bar {
    /// `until` is a unix time; zero means for good.
    Account {
        reason: String,
        until: i64,
    },
    Address {
        reason: String,
        until: i64,
    },
    /// The website holds the account while the staff looks into it.
    Frozen,
}

/// Who is in the game, to be compared with what was decided meanwhile.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Present {
    pub accounts: Vec<u32>,
    /// Without those of the staff.
    pub addresses: Vec<IpAddr>,
}

/// A command that someone of the staff used.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Deed {
    pub character: u32,
    pub name: String,
    pub words: String,
    pub position: Position,
}

fn short(text: &str) -> String {
    text.chars().take(LONGEST).collect()
}

fn unix_time() -> i64 {
    let elapsed = SystemTime::now().duration_since(UNIX_EPOCH);
    elapsed.map_or(0, |elapsed| {
        i64::try_from(elapsed.as_secs()).unwrap_or(i64::MAX)
    })
}

/// How the website writes an address: it knows only the fourth version, with
/// the bytes the other way around. Its column has a sign, so that the higher
/// half may be written below zero.
pub(crate) fn written(address: IpAddr) -> Option<[i64; 2]> {
    let IpAddr::V4(address) = address.to_canonical() else {
        return None;
    };
    let bytes = address.octets();
    Some([
        i64::from(u32::from_le_bytes(bytes)),
        i64::from(i32::from_le_bytes(bytes)),
    ])
}

/// Bans the account of a character. As in the official game, the time is
/// added to what is left of another ban.
pub(crate) async fn ban(database: &Database, ban: &Ban) -> Result<Ruling, sqlx::Error> {
    let now = unix_time();
    let mut change = database.website.begin().await?;
    // Locked, so that two of the staff do not decide at the same time.
    let account: Option<(u32, String, u8)> = sqlx::query_as(
        "SELECT CAST(a.id AS UNSIGNED), p.name, CAST(a.type AS UNSIGNED) \
         FROM players p JOIN accounts a ON a.id = p.account_id \
         WHERE p.name = ? FOR UPDATE",
    )
    .bind(&ban.name)
    .fetch_optional(&mut *change)
    .await?;
    let Some((account, name, rank)) = account else {
        return Ok(Ruling::Nobody);
    };
    if rank >= ban.by.1 {
        return Ok(Ruling::TooHigh);
    }
    let before: Option<i64> =
        sqlx::query_scalar("SELECT expires_at FROM account_bans WHERE account_id = ?")
            .bind(account)
            .fetch_optional(&mut *change)
            .await?;
    let is_for_good = before.is_some_and(|before| before <= 0);
    if is_for_good && ban.address.is_none() {
        return Ok(Ruling::BannedForGood { name });
    }
    let time = i64::from(ban.days) * DAY;
    let until = match ban.days {
        0 => 0,
        _ => before.unwrap_or(0).max(now) + time,
    };
    if !is_for_good {
        remember(&mut change, account, now).await?;
        sqlx::query(
            "INSERT INTO account_bans (account_id, reason, banned_at, expires_at, banned_by) \
             VALUES (?, ?, ?, ?, ?)",
        )
        .bind(account)
        .bind(short(&ban.reason))
        .bind(now)
        .bind(until)
        .bind(ban.by.0)
        .execute(&mut *change)
        .await?;
    }
    if let Some(address) = ban.address {
        let game = &database.game_name;
        let query = format!(
            "INSERT INTO {game}.address_bans (address, account_id, reason, banned_by, expires_at) \
             VALUES (?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE account_id = VALUES(account_id), \
             reason = VALUES(reason), banned_by = VALUES(banned_by), \
             expires_at = VALUES(expires_at)"
        );
        sqlx::query(AssertSqlSafe(query))
            .bind(address.to_string())
            .bind(account)
            .bind(short(&ban.reason))
            .bind(ban.by.0)
            // An address changes hands: it is not kept for the added time.
            .bind(if ban.days == 0 { 0 } else { now + time })
            .execute(&mut *change)
            .await?;
    }
    change.commit().await?;
    let days = if is_for_good || until == 0 {
        0
    } else {
        // Rounded up, as a day that began still counts.
        u32::try_from((until - now + DAY - 1) / DAY).unwrap_or(u32::MAX)
    };
    Ok(Ruling::Banned {
        account,
        name,
        days,
    })
}

/// Takes a ban away, keeping it in what the website tells of the past.
async fn remember(
    change: &mut MySqlConnection,
    account: u32,
    now: i64,
) -> Result<bool, sqlx::Error> {
    let keeps: Option<i64> = sqlx::query_scalar(
        "SELECT COUNT(*) FROM information_schema.TABLES \
         WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'account_ban_history' HAVING COUNT(*) > 0",
    )
    .fetch_optional(&mut *change)
    .await?;
    if keeps.is_some() {
        sqlx::query(
            "INSERT INTO account_ban_history (account_id, reason, banned_at, expired_at, banned_by) \
             SELECT account_id, reason, banned_at, IF(expires_at <= 0, ?, LEAST(expires_at, ?)), \
             banned_by FROM account_bans WHERE account_id = ?",
        )
        .bind(now)
        .bind(now)
        .bind(account)
        .execute(&mut *change)
        .await?;
    }
    let gone = sqlx::query("DELETE FROM account_bans WHERE account_id = ?")
        .bind(account)
        .execute(change)
        .await?;
    Ok(gone.rows_affected() > 0)
}

/// Lets an account in again, and the address banned along with it. Nothing if
/// no character has the name; false if it was not banned.
pub(crate) async fn pardon(database: &Database, name: &str) -> Result<Option<bool>, sqlx::Error> {
    let mut change = database.website.begin().await?;
    let account: Option<u32> = sqlx::query_scalar(
        "SELECT CAST(a.id AS UNSIGNED) FROM players p JOIN accounts a ON a.id = p.account_id \
         WHERE p.name = ? FOR UPDATE",
    )
    .bind(name)
    .fetch_optional(&mut *change)
    .await?;
    let Some(account) = account else {
        return Ok(None);
    };
    let query = format!(
        "DELETE FROM {}.address_bans WHERE account_id = ?",
        database.game_name
    );
    sqlx::query(AssertSqlSafe(query))
        .bind(account)
        .execute(&mut *change)
        .await?;
    let was_banned = remember(&mut change, account, unix_time()).await?;
    change.commit().await?;
    Ok(Some(was_banned))
}

/// Why an account may not play now.
pub(crate) async fn bar_of(
    database: &Database,
    account: u32,
    now: i64,
) -> Result<Option<Bar>, sqlx::Error> {
    let ban: Option<(String, i64)> = sqlx::query_as(
        "SELECT reason, expires_at FROM account_bans \
         WHERE account_id = ? AND (expires_at <= 0 OR expires_at > ?)",
    )
    .bind(account)
    .bind(now)
    .fetch_optional(&database.website)
    .await?;
    if let Some((reason, until)) = ban {
        return Ok(Some(Bar::Account { reason, until }));
    }
    let frozen = freezes(&database.website, &[account], true).await?;
    Ok((!frozen.is_empty()).then_some(Bar::Frozen))
}

/// Why nobody may come in from an address.
pub(crate) async fn bar_from(
    database: &Database,
    address: IpAddr,
    now: i64,
) -> Result<Option<Bar>, sqlx::Error> {
    let found = banned_from(database, &[address], now).await?.pop();
    Ok(found.map(|(_, reason, until)| Bar::Address { reason, until }))
}

/// Which of these addresses are banned, by the game or by the website, why
/// and until when.
async fn banned_from(
    database: &Database,
    addresses: &[IpAddr],
    now: i64,
) -> Result<Vec<(IpAddr, String, i64)>, sqlx::Error> {
    if addresses.is_empty() {
        return Ok(Vec::new());
    }
    // It ends with the ban of the account, which the website may forgive
    // without knowing of the address.
    let mut query = QueryBuilder::new(format!(
        "SELECT b.address, b.reason, b.expires_at FROM {}.address_bans b \
         JOIN account_bans a ON a.account_id = b.account_id \
         WHERE (a.expires_at <= 0 OR a.expires_at > ",
        database.game_name
    ));
    query
        .push_bind(now)
        .push(") AND (b.expires_at <= 0 OR b.expires_at > ");
    query.push_bind(now).push(") AND b.address IN (");
    let mut list = query.separated(", ");
    for address in addresses {
        list.push_bind(address.to_string());
    }
    query.push(")");
    let ours: Vec<(String, String, i64)> =
        query.build_query_as().fetch_all(&database.website).await?;
    let mut found: Vec<_> = ours
        .into_iter()
        .filter_map(|(address, reason, until)| Some((address.parse().ok()?, reason, until)))
        .collect();

    let numbers: Vec<_> = addresses
        .iter()
        .filter_map(|&address| Some((address, written(address)?)))
        .collect();
    if numbers.is_empty() || !website::has(&database.website, "ip_bans").await? {
        return Ok(found);
    }
    let mut query = QueryBuilder::new(
        "SELECT CAST(ip AS SIGNED), reason, expires_at FROM ip_bans \
         WHERE (expires_at <= 0 OR expires_at > ",
    );
    query.push_bind(now).push(") AND ip IN (");
    let mut list = query.separated(", ");
    for number in numbers.iter().flat_map(|(_, numbers)| numbers) {
        list.push_bind(*number);
    }
    query.push(")");
    let theirs: Vec<(i64, String, i64)> =
        query.build_query_as().fetch_all(&database.website).await?;
    for (number, reason, until) in theirs {
        let mut numbers = numbers.iter();
        if let Some((address, _)) = numbers.find(|(_, numbers)| numbers.contains(&number)) {
            found.push((*address, reason, until));
        }
    }
    Ok(found)
}

/// Which of these accounts the website holds: from the game, or at least from
/// what is worth money.
async fn freezes(
    website: &MySqlPool,
    accounts: &[u32],
    from_the_game: bool,
) -> Result<Vec<u32>, sqlx::Error> {
    if accounts.is_empty() || !website::has(website, "account_freezes").await? {
        return Ok(Vec::new());
    }
    let mut query = QueryBuilder::new(
        "SELECT DISTINCT CAST(account_id AS UNSIGNED) FROM account_freezes WHERE lifted_at IS NULL",
    );
    if from_the_game {
        query.push(" AND level = 'full'");
    }
    query.push(" AND account_id IN (");
    let mut list = query.separated(", ");
    for account in accounts {
        list.push_bind(*account);
    }
    query.push(")");
    query.build_query_scalar().fetch_all(website).await
}

/// Whether an account may not spend or give coins.
pub(crate) async fn is_frozen(website: &MySqlPool, account: u32) -> Result<bool, sqlx::Error> {
    Ok(!freezes(website, &[account], false).await?.is_empty())
}

/// Who of those in the game may not be there any more.
pub(crate) async fn barred(database: &Database, present: &Present) -> Result<Present, sqlx::Error> {
    let now = unix_time();
    let mut accounts = freezes(&database.website, &present.accounts, true).await?;
    if !present.accounts.is_empty() {
        let mut query = QueryBuilder::new(
            "SELECT CAST(account_id AS UNSIGNED) FROM account_bans \
             WHERE (expires_at <= 0 OR expires_at > ",
        );
        query.push_bind(now).push(") AND account_id IN (");
        let mut list = query.separated(", ");
        for account in &present.accounts {
            list.push_bind(*account);
        }
        query.push(")");
        let banned: Vec<u32> = query
            .build_query_scalar()
            .fetch_all(&database.website)
            .await?;
        accounts.extend(banned);
    }
    let addresses = banned_from(database, &present.addresses, now).await?;
    Ok(Present {
        accounts,
        addresses: addresses.into_iter().map(|(address, ..)| address).collect(),
    })
}

pub(crate) async fn note(game: &MySqlPool, deed: &Deed) -> Result<(), sqlx::Error> {
    sqlx::query(
        "INSERT INTO staff_deeds (character_id, character_name, words, x, y, z) \
         VALUES (?, ?, ?, ?, ?, ?)",
    )
    .bind(deed.character)
    .bind(&deed.name)
    .bind(short(&deed.words))
    .bind(deed.position.x)
    .bind(deed.position.y)
    .bind(deed.position.z)
    .execute(game)
    .await?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn an_address_is_written_like_the_website_does() {
        let written = |address: &str| address.parse().ok().and_then(written);
        // PHP: unpack('V', pack('N', ip2long('10.0.0.1')))
        assert_eq!(written("10.0.0.1"), Some([16_777_226; 2]));
        assert_eq!(written("::ffff:10.0.0.1"), Some([16_777_226; 2]));
        assert_eq!(written("10.0.0.200"), Some([3_355_443_210, -939_524_086]));
        assert_eq!(written("2001:db8::"), None);
    }
}
