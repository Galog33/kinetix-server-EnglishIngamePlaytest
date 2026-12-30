// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What guilds remember, read when somebody asks for it.

use kinetix_core::{GuildNews, GuildNewsKind, PastWar, WarEnd};
use sqlx::{MySqlPool, Row};

use super::{NEWS_DAYS, text};
use crate::character::number;

/// A page of what happened in a guild in the last days, from the newest, and
/// how much there is in all.
pub async fn news(
    pool: &MySqlPool,
    guild: u32,
    (page, size): (u32, u8),
) -> Result<(Vec<GuildNews>, u32), sqlx::Error> {
    let total: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM guild_log WHERE guild_id = ? \
         AND happened_at > UTC_TIMESTAMP() - INTERVAL ? DAY",
    )
    .bind(guild)
    .bind(NEWS_DAYS)
    .fetch_one(pool)
    .await?;
    let rows = sqlx::query(
        "SELECT TIMESTAMPDIFF(SECOND, '1970-01-01', happened_at) AS happened_at, \
         kind, who, whom, gold, detail FROM guild_log WHERE guild_id = ? \
         AND happened_at > UTC_TIMESTAMP() - INTERVAL ? DAY ORDER BY id DESC LIMIT ? OFFSET ?",
    )
    .bind(guild)
    .bind(NEWS_DAYS)
    .bind(size)
    .bind(u64::from(page) * u64::from(size))
    .fetch_all(pool)
    .await?;
    let mut news = Vec::with_capacity(rows.len());
    for row in &rows {
        // One of a newer server is left out.
        let Some(kind) = GuildNewsKind::from_number(number(row, "kind")?) else {
            continue;
        };
        news.push(GuildNews {
            at: number(row, "happened_at")?,
            kind,
            who: text(row, "who")?,
            whom: text(row, "whom")?,
            gold: row.try_get("gold")?,
            detail: text(row, "detail")?,
        });
    }
    Ok((news, u32::try_from(total).unwrap_or(0)))
}

/// A page of the wars of a guild that are over, from the newest, and how many
/// there are.
pub async fn wars_of(
    pool: &MySqlPool,
    guild: u32,
    (page, size): (u32, u8),
) -> Result<(Vec<PastWar>, u32), sqlx::Error> {
    let total: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM guild_wars WHERE (guild_id = ? OR enemy_id = ?) \
         AND started_at IS NOT NULL AND outcome IS NOT NULL",
    )
    .bind(guild)
    .bind(guild)
    .fetch_one(pool)
    .await?;
    let rows = sqlx::query(
        "SELECT w.id, w.guild_id, w.enemy_id, w.guild_name, w.enemy_name, w.outcome, \
         COALESCE(w.winner_id, 0) AS winner_id, w.prize, \
         TIMESTAMPDIFF(SECOND, '1970-01-01', w.started_at) AS started_at, \
         COALESCE(TIMESTAMPDIFF(SECOND, '1970-01-01', w.ends_at), 0) AS ends_at, \
         (SELECT COUNT(*) FROM guild_war_kills k \
         WHERE k.war_id = w.id AND k.guild_id = w.guild_id) AS kills, \
         (SELECT COUNT(*) FROM guild_war_kills k \
         WHERE k.war_id = w.id AND k.guild_id = w.enemy_id) AS enemy_kills \
         FROM guild_wars w WHERE (w.guild_id = ? OR w.enemy_id = ?) \
         AND w.started_at IS NOT NULL AND w.outcome IS NOT NULL \
         ORDER BY w.ends_at DESC, w.id DESC LIMIT ? OFFSET ?",
    )
    .bind(guild)
    .bind(guild)
    .bind(size)
    .bind(u64::from(page) * u64::from(size))
    .fetch_all(pool)
    .await?;
    let mut wars = Vec::with_capacity(rows.len());
    for row in &rows {
        let Some(how) = WarEnd::from_number(number(row, "outcome")?) else {
            continue;
        };
        wars.push(PastWar {
            id: number(row, "id")?,
            guilds: [number(row, "guild_id")?, number(row, "enemy_id")?],
            names: [text(row, "guild_name")?, text(row, "enemy_name")?],
            kills: [number(row, "kills")?, number(row, "enemy_kills")?],
            started_at: number(row, "started_at")?,
            ended_at: number(row, "ends_at")?,
            how,
            winner: Some(number(row, "winner_id")?).filter(|winner| *winner != 0),
            prize: row.try_get("prize")?,
        });
    }
    Ok((wars, u32::try_from(total).unwrap_or(0)))
}
