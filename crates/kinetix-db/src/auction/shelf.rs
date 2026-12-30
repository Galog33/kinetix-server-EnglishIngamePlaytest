// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the window about characters on sale shows. Only reads, but for what an
//! account watches, which the website shows too.

use std::collections::HashMap;

use kinetix_core::{
    Outfit, Range, Sale, SaleEnding, SaleFilter, SaleHighlight, SaleLead, SaleOrder, SaleTraits,
};
use sqlx::{MySql, MySqlPool, QueryBuilder, Row, mysql::MySqlRow};

use super::AUCTIONS;
use crate::{Database, character::number, website};

const WATCHES: &str = "bazaar_watches";
/// Auctions an account may watch at a time.
pub const MOST_WATCHED: u8 = 100;
/// For how long who was on sale is still shown, in seconds.
const REMEMBERED: u64 = 30 * 86_400;
/// Auctions read at once.
const AT_ONCE: usize = 200;
/// What one costs, or the least it would have.
const PRICE: &str = "IF(a.current_bid > 0, a.current_bid, a.start_bid)";
/// The number of the ranking of boss points.
const BOSS_POINTS: u8 = 14;

/// The characters on sale now, against those that are known already. Who is
/// on sale does not play: only the bids change.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct OpenSales {
    pub leads: Vec<(u32, SaleLead)>,
    /// Those that were not known.
    pub fresh: Vec<(Sale, SaleTraits)>,
}

/// Which of the sales that are over.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Past {
    pub ending: Option<SaleEnding>,
    /// The levels of the filter: the least experience, and the first that is
    /// too much. A zero is no limit.
    pub experience: [u64; 2],
    /// Its levels and its items are not looked at.
    pub filter: SaleFilter,
}

/// Sales that are looked up one page at a time.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Shelf {
    History(Box<Past>),
    Mine,
    Bids,
    Watched,
    One(u32),
}

/// A sale and what whoever looks at it has to do with it.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Shown {
    pub sale: Sale,
    /// The most the account said it would pay, and what it keeps aside.
    pub limit: u32,
    pub kept: u32,
}

/// Some sales, and how many there are in all.
pub type SalePage = (Vec<Shown>, u32);

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Watched {
    Done,
    /// There is no such auction.
    Unknown,
    TooMany,
    /// The website keeps none.
    Unavailable,
}

/// Nothing, if the website sells no characters.
pub(crate) async fn open_sales(
    database: &Database,
    known: &[u32],
    now: u64,
) -> Result<Option<OpenSales>, sqlx::Error> {
    let website = &database.website;
    if !website::has(website, AUCTIONS).await? {
        return Ok(None);
    }
    let game = &*database.game_name;
    // Another world has its own characters in the same table.
    let mut query = QueryBuilder::<MySql>::new(format!(
        "SELECT a.id, a.current_bid, COALESCE(a.bidder_account_id, 0) AS bidder \
         FROM character_auctions a JOIN {game}.characters c ON c.id = a.player_id \
         WHERE a.status = 1 AND a.end_at > "
    ));
    query.push_bind(now);
    let rows = query.build().fetch_all(website).await?;
    let leads = rows.iter().map(|row| Ok((number(row, "id")?, lead(row)?)));
    let leads: Vec<(u32, SaleLead)> = leads.collect::<Result<_, sqlx::Error>>()?;
    let missing = leads.iter().map(|(auction, _)| *auction);
    let missing: Vec<_> = missing.filter(|it| !known.contains(it)).collect();
    let mut fresh = Vec::with_capacity(missing.len());
    for some in missing.chunks(AT_ONCE) {
        let mut query = faces(game, 0);
        query.push(" WHERE a.id IN ");
        numbers(&mut query, some);
        let rows = query.build().fetch_all(website).await?;
        let mut sales = read_faces(website, &rows).await?;
        let mut traits = read_traits(database, some).await?;
        fresh.extend(sales.drain(..).map(|shown| {
            let traits = traits.remove(&shown.sale.auction).unwrap_or_default();
            (shown.sale, traits)
        }));
    }
    Ok(Some(OpenSales { leads, fresh }))
}

/// A page, from zero, of so many sales, and how many there are in all. Nothing
/// if the website has none of these.
pub(crate) async fn shelf(
    database: &Database,
    (account, shelf): (u32, &Shelf),
    (page, size): (u32, u8),
    now: u64,
) -> Result<Option<SalePage>, sqlx::Error> {
    let website = &database.website;
    let table = if *shelf == Shelf::Watched {
        WATCHES
    } else {
        AUCTIONS
    };
    if !website::has(website, table).await? {
        return Ok(None);
    }
    let game = &*database.game_name;
    let mut count = QueryBuilder::new(format!(
        "SELECT COUNT(*) FROM character_auctions a JOIN {game}.characters c \
         ON c.id = a.player_id JOIN players p ON p.id = a.player_id"
    ));
    only(&mut count, game, (account, shelf), now);
    let total: i64 = count.build_query_scalar().fetch_one(website).await?;
    let total = u32::try_from(total).unwrap_or(u32::MAX);
    // One that is not there any more is the last one.
    let last = total.saturating_sub(1) / u32::from(size.max(1));
    let first = u64::from(page.min(last)) * u64::from(size);

    let mut query = faces(game, account);
    only(&mut query, game, (account, shelf), now);
    let (order, is_descending) = match shelf {
        Shelf::History(past) => (past.filter.order, past.filter.is_descending),
        Shelf::Watched => (SaleOrder::End, false),
        _ => (SaleOrder::End, true),
    };
    let order = match order {
        SaleOrder::End => "a.end_at",
        SaleOrder::Start => "a.start_at",
        SaleOrder::Price => PRICE,
        SaleOrder::Level => "c.experience",
        SaleOrder::Name => "p.name",
    };
    let direction = if is_descending { "DESC" } else { "ASC" };
    query.push(format!(
        " ORDER BY {order} {direction}, a.id {direction} LIMIT "
    ));
    query.push_bind(size).push(" OFFSET ").push_bind(first);
    let rows = query.build().fetch_all(website).await?;
    Ok(Some((read_faces(website, &rows).await?, total)))
}

fn only(query: &mut QueryBuilder<MySql>, game: &str, (account, shelf): (u32, &Shelf), now: u64) {
    let since = now.saturating_sub(REMEMBERED);
    match shelf {
        // One that ended is closed by the server within a minute.
        Shelf::History(past) => {
            query
                .push(" WHERE (a.status > 1 OR (a.status = 1 AND a.end_at <= ")
                .push_bind(now)
                .push(")) AND a.end_at >= ")
                .push_bind(since);
            only_past(query, game, past);
            query
        }
        Shelf::Mine => query
            .push(" WHERE a.seller_account_id = ")
            .push_bind(account)
            .push(" AND a.end_at >= ")
            .push_bind(since),
        Shelf::Bids => query
            .push(
                " WHERE a.id IN (SELECT auction_id FROM character_auction_bids WHERE account_id = ",
            )
            .push_bind(account)
            .push(")"),
        Shelf::Watched => query
            .push(" WHERE a.id IN (SELECT auction_id FROM bazaar_watches WHERE account_id = ")
            .push_bind(account)
            .push(")"),
        Shelf::One(auction) => query.push(" WHERE a.id = ").push_bind(*auction),
    };
}

fn only_past(query: &mut QueryBuilder<MySql>, game: &str, past: &Past) {
    let Past {
        ending,
        experience: [least, above],
        filter,
    } = past;
    query.push(match ending {
        None => "",
        Some(SaleEnding::Sold) => " AND a.status = 3 AND a.current_bid > 0",
        Some(SaleEnding::Unsold) => " AND a.status = 3 AND a.current_bid = 0",
        // Those that run are here only if their time is over.
        Some(SaleEnding::Processing) => " AND a.status IN (1, 2)",
        Some(SaleEnding::Cancelled) => " AND a.status IN (4, 5)",
    });
    if *least > 0 {
        query.push(" AND c.experience >= ").push_bind(*least);
    }
    if *above > 0 {
        query.push(" AND c.experience < ").push_bind(*above);
    }
    if let Some(vocation) = filter.vocation {
        // With its promotion.
        let promoted = match vocation {
            1..=4 => vocation + 4,
            9 => 10,
            _ => vocation,
        };
        query
            .push(" AND c.vocation IN (")
            .push_bind(vocation)
            .push(", ")
            .push_bind(promoted)
            .push(")");
    }
    let skill = |skill: u8| {
        format!(
            "COALESCE((SELECT level FROM {game}.character_skills \
             WHERE character_id = c.id AND skill = {skill}), 0)"
        )
    };
    let boss_points = format!(
        "COALESCE((SELECT points FROM {game}.character_scores \
         WHERE character_id = c.id AND ranking = {BOSS_POINTS}), 0)"
    );
    within(query, PRICE, filter.price);
    within(query, "c.charm_points", filter.charm_points);
    within(query, &boss_points, filter.boss_points);
    within(query, &skill(0), filter.magic);
    if let Some((number, range)) = filter.skill {
        within(query, &skill(number), range);
    }
    let search = filter.search.trim();
    if !search.is_empty() {
        // No letter means anything else here, as some would in a LIKE.
        query
            .push(" AND INSTR(p.name, ")
            .push_bind(search.to_owned())
            .push(") > 0");
    }
}

fn within(query: &mut QueryBuilder<MySql>, what: &str, [least, most]: Range) {
    if least > 0 {
        query.push(format!(" AND {what} >= ")).push_bind(least);
    }
    if most > 0 {
        query.push(format!(" AND {what} <= ")).push_bind(most);
    }
}

/// The character of an auction that is not over. It does not play, so it is
/// still as it was when it was put on sale; who was sold may have changed.
pub(crate) async fn character_on_sale(
    website: &MySqlPool,
    auction: u32,
) -> Result<Option<u32>, sqlx::Error> {
    if !website::has(website, AUCTIONS).await? {
        return Ok(None);
    }
    let row =
        sqlx::query("SELECT player_id FROM character_auctions WHERE id = ? AND status IN (1, 2)")
            .bind(auction)
            .fetch_optional(website)
            .await?;
    row.map(|row| number(&row, "player_id")).transpose()
}

/// Every auction an account watches. Nothing if the website keeps none.
pub(crate) async fn watched(
    website: &MySqlPool,
    account: u32,
) -> Result<Option<Vec<u32>>, sqlx::Error> {
    if !website::has(website, WATCHES).await? {
        return Ok(None);
    }
    sqlx::query_scalar(
        "SELECT auction_id FROM bazaar_watches WHERE account_id = ? ORDER BY auction_id",
    )
    .bind(account)
    .fetch_all(website)
    .await
    .map(Some)
}

pub(crate) async fn watch(
    website: &MySqlPool,
    (account, auction): (u32, u32),
    watches: bool,
) -> Result<Watched, sqlx::Error> {
    if !website::has(website, WATCHES).await? {
        return Ok(Watched::Unavailable);
    }
    if !watches {
        sqlx::query("DELETE FROM bazaar_watches WHERE account_id = ? AND auction_id = ?")
            .bind(account)
            .bind(auction)
            .execute(website)
            .await?;
        return Ok(Watched::Done);
    }
    let exists: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM character_auctions WHERE id = ?")
        .bind(auction)
        .fetch_one(website)
        .await?;
    if exists == 0 {
        return Ok(Watched::Unknown);
    }
    let others: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM bazaar_watches WHERE account_id = ? AND auction_id <> ?",
    )
    .bind(account)
    .bind(auction)
    .fetch_one(website)
    .await?;
    if others >= i64::from(MOST_WATCHED) {
        return Ok(Watched::TooMany);
    }
    // One that is watched already stays as it is.
    sqlx::query("INSERT IGNORE INTO bazaar_watches (account_id, auction_id) VALUES (?, ?)")
        .bind(account)
        .bind(auction)
        .execute(website)
        .await?;
    Ok(Watched::Done)
}

/// The beginning of a query of auctions with what an account bid for them.
fn faces(game: &str, account: u32) -> QueryBuilder<MySql> {
    let mut query = QueryBuilder::new(
        "SELECT a.id, a.seller_account_id, a.status, a.start_bid, a.current_bid, \
         COALESCE(a.bidder_account_id, 0) AS bidder, a.start_at, a.end_at, a.payment_due_at, \
         p.name, c.experience, c.vocation, c.sex, c.look, c.look_head, c.look_body, \
         c.look_legs, c.look_feet, c.look_addons, CAST(COALESCE((SELECT MAX(bid_limit) \
         FROM character_auction_bids WHERE auction_id = a.id AND account_id = ",
    );
    query
        .push_bind(account)
        .push(
            "), 0) AS UNSIGNED) AS own_limit, CAST(COALESCE((SELECT SUM(reserved) \
             FROM character_auction_bids WHERE auction_id = a.id AND account_id = ",
        )
        .push_bind(account)
        .push(format!(
            "), 0) AS UNSIGNED) AS kept FROM character_auctions a \
             JOIN {game}.characters c ON c.id = a.player_id JOIN players p ON p.id = a.player_id"
        ));
    query
}

fn numbers(query: &mut QueryBuilder<MySql>, all: &[u32]) {
    query.push("(");
    let mut list = query.separated(", ");
    for number in all {
        list.push_bind(*number);
    }
    query.push(")");
}

fn lead(row: &MySqlRow) -> Result<SaleLead, sqlx::Error> {
    let (account, price) = (number(row, "bidder")?, number(row, "current_bid")?);
    // Both or none.
    Ok(if account > 0 && price > 0 {
        SaleLead { account, price }
    } else {
        SaleLead::default()
    })
}

async fn read_faces(website: &MySqlPool, rows: &[MySqlRow]) -> Result<Vec<Shown>, sqlx::Error> {
    if rows.is_empty() {
        return Ok(Vec::new());
    }
    let ids = rows.iter().map(|row| number(row, "id"));
    let ids: Vec<u32> = ids.collect::<Result<_, _>>()?;
    let mut query = QueryBuilder::new(
        "SELECT auction_id, kind, item_id, tier, amount, category, text \
         FROM character_auction_highlights WHERE auction_id IN ",
    );
    numbers(&mut query, &ids);
    query.push(" ORDER BY auction_id, position, id");
    let mut highlights = HashMap::<u32, Vec<SaleHighlight>>::new();
    for row in query.build().fetch_all(website).await? {
        let (type_id, amount) = (number(&row, "item_id")?, number(&row, "amount")?);
        let highlight = match number(&row, "kind")? {
            0_u8 => SaleHighlight::Item {
                type_id,
                tier: number(&row, "tier")?,
                amount,
            },
            1 => SaleHighlight::StoreItem { type_id, amount },
            _ => SaleHighlight::Text {
                category: number(&row, "category")?,
                text: row.try_get::<String, _>("text")?.into(),
            },
        };
        let auction = number(&row, "auction_id")?;
        highlights.entry(auction).or_default().push(highlight);
    }
    let shown = rows.iter().zip(ids).map(|(row, auction)| {
        let sale = Sale {
            auction,
            name: row.try_get::<String, _>("name")?.into(),
            experience: number(row, "experience")?,
            vocation: number(row, "vocation")?,
            sex: number(row, "sex")?,
            outfit: Outfit {
                look: number(row, "look")?,
                colors: [
                    number(row, "look_head")?,
                    number(row, "look_body")?,
                    number(row, "look_legs")?,
                    number(row, "look_feet")?,
                ],
                addons: number(row, "look_addons")?,
                ..Outfit::default()
            },
            state: number(row, "status")?,
            seller: number(row, "seller_account_id")?,
            start_bid: number(row, "start_bid")?,
            lead: lead(row)?,
            start_at: number(row, "start_at")?,
            end_at: number(row, "end_at")?,
            payment_due_at: number(row, "payment_due_at")?,
            highlights: highlights.remove(&auction).unwrap_or_default(),
        };
        Ok(Shown {
            sale,
            limit: number(row, "own_limit")?,
            kept: number(row, "kept")?,
        })
    });
    shown.collect()
}

/// What can be looked for in some characters on sale, by auction.
async fn read_traits(
    database: &Database,
    auctions: &[u32],
) -> Result<HashMap<u32, SaleTraits>, sqlx::Error> {
    let (website, game) = (&database.website, &*database.game_name);
    let mut all = HashMap::<u32, SaleTraits>::new();
    let of = async |columns: &str, table: &str, end: &str| {
        let mut query = QueryBuilder::new(format!(
            "SELECT DISTINCT a.id, {columns} FROM character_auctions a \
             JOIN {game}.{table} WHERE a.id IN "
        ));
        numbers(&mut query, auctions);
        query.push(end);
        query.build().fetch_all(website).await
    };
    for row in of(
        "c.charm_points, CAST(COALESCE(s.points, 0) AS UNSIGNED) AS boss_points",
        &format!(
            "characters c ON c.id = a.player_id LEFT JOIN {game}.character_scores s \
             ON s.character_id = c.id AND s.ranking = {BOSS_POINTS}"
        ),
        "",
    )
    .await?
    {
        let traits = all.entry(number(&row, "id")?).or_default();
        traits.charm_points = number(&row, "charm_points")?;
        traits.boss_points = number(&row, "boss_points")?;
    }
    let skills = "character_skills t ON t.character_id = a.player_id";
    for row in of("t.skill, t.level", skills, "").await? {
        let traits = all.entry(number(&row, "id")?).or_default();
        let skill: usize = number(&row, "skill")?;
        if let Some(level) = traits.skills.get_mut(skill) {
            *level = number(&row, "level")?;
        }
    }
    let mut items = HashMap::<u32, Vec<u16>>::new();
    // Furniture in a decoration kit is looked for by its own name.
    let packed = "t.type_id, IF(t.type_id = 23398 \
         AND JSON_TYPE(t.attributes->'$.\"custom.unWrapId\"') = 'INTEGER', \
         CAST(t.attributes->'$.\"custom.unWrapId\"' AS SIGNED), NULL) AS packed";
    let plain = "t.type_id, CAST(NULL AS SIGNED) AS packed";
    for (table, columns) in [("items", packed), ("character_stash", plain)] {
        let table = format!("{table} t ON t.character_id = a.player_id");
        for row in of(columns, &table, "").await? {
            let auction = number(&row, "id")?;
            let type_id = number(&row, "type_id")?;
            let inside = row.try_get::<Option<i64>, _>("packed")?;
            let inside = inside.and_then(|inside| u16::try_from(inside).ok());
            let shown = inside.filter(|&inside| inside > 0).unwrap_or(type_id);
            items.entry(auction).or_default().push(shown);
        }
    }
    for (auction, mut items) in items {
        items.sort_unstable();
        items.dedup();
        all.entry(auction).or_default().items = items.into();
    }
    Ok(all)
}
