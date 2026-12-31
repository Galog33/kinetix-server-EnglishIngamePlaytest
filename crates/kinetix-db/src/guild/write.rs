// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What changed about guilds, written in the order it happened.

use kinetix_core::{GuildChange, GuildEvent, GuildNews, GuildRank, GuildRecord, WarOffer};
use sqlx::{MySqlConnection, QueryBuilder};

/// Writes what changed, in order. What is not in the database any more is left
/// alone, so that it never holds back what is saved along with it.
pub async fn write(
    connection: &mut MySqlConnection,
    changes: &[GuildChange],
) -> Result<(), sqlx::Error> {
    for change in changes {
        let query = match change {
            GuildChange::Bank { guild, gold } => {
                sqlx::query("UPDATE guilds SET bank = ? WHERE id = ?")
                    .bind(gold)
                    .bind(guild)
            }
            GuildChange::Motto { guild, text } => {
                sqlx::query("UPDATE guilds SET motto = ? WHERE id = ?")
                    .bind(text.as_ref())
                    .bind(guild)
            }
            GuildChange::Founded(record) => {
                found(connection, record).await?;
                continue;
            }
            GuildChange::Gone { guild } => {
                sqlx::query("DELETE FROM guilds WHERE id = ?").bind(guild)
            }
            GuildChange::Page {
                guild,
                description,
                emblem,
                takes_applications,
            } => sqlx::query(
                "UPDATE guilds SET description = ?, emblem = ?, takes_applications = ? \
                 WHERE id = ?",
            )
            .bind(description.as_ref())
            .bind(emblem)
            .bind(takes_applications)
            .bind(guild),
            GuildChange::Standing {
                guild,
                is_active,
                ends_at,
            } => sqlx::query(
                "UPDATE guilds SET is_active = ?, \
                 ends_at = TIMESTAMPADD(SECOND, ?, '1970-01-01') WHERE id = ?",
            )
            .bind(is_active)
            .bind((*ends_at != 0).then_some(*ends_at))
            .bind(guild),
            GuildChange::Invited {
                guild,
                character,
                at,
            } => sqlx::query(
                "INSERT INTO guild_invitations (character_id, guild_id, invited_at) \
                 SELECT ?, id, TIMESTAMPADD(SECOND, ?, '1970-01-01') FROM guilds WHERE id = ? \
                 ON DUPLICATE KEY UPDATE invited_at = VALUES(invited_at)",
            )
            .bind(character)
            .bind(at)
            .bind(guild),
            GuildChange::Uninvited { guild, character } => {
                sqlx::query("DELETE FROM guild_invitations WHERE character_id = ? AND guild_id = ?")
                    .bind(character)
                    .bind(guild)
            }
            GuildChange::Applied {
                guild,
                character,
                message,
                at,
            } => sqlx::query(
                "INSERT INTO guild_applications (character_id, guild_id, message, applied_at) \
                 SELECT ?, id, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01') FROM guilds WHERE id = ? \
                 ON DUPLICATE KEY UPDATE message = VALUES(message), \
                 applied_at = VALUES(applied_at), refused_at = NULL",
            )
            .bind(character)
            .bind(message.as_ref())
            .bind(at)
            .bind(guild),
            GuildChange::ApplicantRefused {
                guild,
                character,
                at,
            } => sqlx::query(
                "UPDATE guild_applications \
                 SET refused_at = TIMESTAMPADD(SECOND, ?, '1970-01-01') \
                 WHERE character_id = ? AND guild_id = ?",
            )
            .bind(at)
            .bind(character)
            .bind(guild),
            GuildChange::ApplicationGone { guild, character } => sqlx::query(
                "DELETE FROM guild_applications WHERE character_id = ? AND guild_id = ?",
            )
            .bind(character)
            .bind(guild),
            GuildChange::Vote {
                guild,
                by,
                for_whom,
            } => sqlx::query(
                "INSERT INTO guild_votes (character_id, guild_id, chosen_id) \
                 SELECT ?, id, ? FROM guilds WHERE id = ? ON DUPLICATE KEY UPDATE \
                 guild_id = VALUES(guild_id), chosen_id = VALUES(chosen_id)",
            )
            .bind(by)
            .bind(for_whom)
            .bind(guild),
            GuildChange::VotesGone { guild } => {
                sqlx::query("DELETE FROM guild_votes WHERE guild_id = ?").bind(guild)
            }
            GuildChange::News { guild, news } => {
                note(connection, *guild, news).await?;
                continue;
            }
            GuildChange::Event { guild, event } => {
                write_event(connection, *guild, event).await?;
                continue;
            }
            GuildChange::EventGone { guild, event } => {
                sqlx::query("DELETE FROM guild_events WHERE id = ? AND guild_id = ?")
                    .bind(event)
                    .bind(guild)
            }
            GuildChange::Offer { offer, names } => {
                write_offer(connection, offer, names).await?;
                continue;
            }
            GuildChange::OfferGone { war } => {
                sqlx::query("DELETE FROM guild_wars WHERE id = ? AND started_at IS NULL").bind(war)
            }
            GuildChange::WarBegan { war, at, ends_at } => sqlx::query(
                "UPDATE guild_wars SET started_at = TIMESTAMPADD(SECOND, ?, '1970-01-01'), \
                 ends_at = TIMESTAMPADD(SECOND, ?, '1970-01-01') WHERE id = ?",
            )
            .bind(at)
            .bind(ends_at)
            .bind(war),
            GuildChange::Ranks { guild, ranks } => {
                write_ranks(connection, *guild, ranks).await?;
                continue;
            }
            GuildChange::Member {
                guild,
                character,
                rank,
                nick,
                joined_at,
                is_held,
            } => sqlx::query(
                "INSERT INTO guild_members \
                 (character_id, guild_id, rank_id, nick, joined_at, is_held) \
                 SELECT ?, guild_id, id, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01'), ? \
                 FROM guild_ranks WHERE id = ? AND guild_id = ? \
                 ON DUPLICATE KEY UPDATE guild_id = VALUES(guild_id), \
                 rank_id = VALUES(rank_id), nick = VALUES(nick), joined_at = VALUES(joined_at), \
                 is_held = VALUES(is_held)",
            )
            .bind(character)
            .bind(nick.as_ref())
            .bind(joined_at)
            .bind(is_held)
            .bind(rank)
            .bind(guild),
            GuildChange::Left { guild, character } => {
                sqlx::query("DELETE FROM guild_members WHERE character_id = ? AND guild_id = ?")
                    .bind(character)
                    .bind(guild)
            }
            GuildChange::Kill {
                war,
                by,
                killer,
                victim,
                at,
            } => sqlx::query(
                "INSERT INTO guild_war_kills (war_id, guild_id, killer, victim, killed_at) \
                 SELECT id, ?, ?, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01') \
                 FROM guild_wars WHERE id = ?",
            )
            .bind(by)
            .bind(killer.as_ref())
            .bind(victim.as_ref())
            .bind(at)
            .bind(war),
            GuildChange::WarOver {
                war,
                at,
                winner,
                how,
                prize,
            } => sqlx::query(
                "UPDATE guild_wars SET ends_at = TIMESTAMPADD(SECOND, ?, '1970-01-01'), \
                 outcome = ?, winner_id = ?, prize = ? WHERE id = ?",
            )
            .bind(at)
            .bind(*how as u8)
            .bind(winner)
            .bind(prize)
            .bind(war),
        };
        query.execute(&mut *connection).await?;
    }
    Ok(())
}

async fn found(connection: &mut MySqlConnection, record: &GuildRecord) -> Result<(), sqlx::Error> {
    sqlx::query(
        "INSERT INTO guilds (id, name, motto, bank, description, emblem, takes_applications, \
         is_active, founded_at) \
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01'))",
    )
    .bind(record.id)
    .bind(record.name.as_ref())
    .bind(record.motto.as_ref())
    .bind(record.bank)
    .bind(record.description.as_ref())
    .bind(record.emblem)
    .bind(record.takes_applications)
    .bind(record.is_active)
    .bind(record.founded_at)
    .execute(&mut *connection)
    .await?;
    write_ranks(connection, record.id, &record.ranks).await?;
    for (character, member) in &record.members {
        sqlx::query(
            "INSERT INTO guild_members (character_id, guild_id, rank_id, nick, joined_at) \
             VALUES (?, ?, ?, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01')) \
             ON DUPLICATE KEY UPDATE guild_id = VALUES(guild_id), rank_id = VALUES(rank_id), \
             nick = VALUES(nick), joined_at = VALUES(joined_at)",
        )
        .bind(character)
        .bind(record.id)
        .bind(member.rank)
        .bind(member.nick.as_ref())
        .bind(member.joined_at)
        .execute(&mut *connection)
        .await?;
    }
    Ok(())
}

/// As much of a text as fits: news must not hold back what is saved along
/// with them.
fn fit(text: &str) -> String {
    text.chars().take(60).collect()
}

async fn note(
    connection: &mut MySqlConnection,
    guild: u32,
    news: &GuildNews,
) -> Result<(), sqlx::Error> {
    sqlx::query(
        "INSERT INTO guild_log (guild_id, happened_at, kind, who, whom, gold, detail) \
         SELECT id, TIMESTAMPADD(SECOND, ?, '1970-01-01'), ?, ?, ?, ?, ? \
         FROM guilds WHERE id = ?",
    )
    .bind(news.at)
    .bind(news.kind as u8)
    .bind(fit(&news.who))
    .bind(fit(&news.whom))
    .bind(news.gold)
    .bind(fit(&news.detail))
    .bind(guild)
    .execute(connection)
    .await?;
    Ok(())
}

async fn write_event(
    connection: &mut MySqlConnection,
    guild: u32,
    event: &GuildEvent,
) -> Result<(), sqlx::Error> {
    sqlx::query(
        "INSERT INTO guild_events (id, guild_id, title, text, starts_at, is_public, announced_by) \
         SELECT ?, id, ?, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01'), ?, ? \
         FROM guilds WHERE id = ? ON DUPLICATE KEY UPDATE title = VALUES(title), \
         text = VALUES(text), starts_at = VALUES(starts_at), is_public = VALUES(is_public)",
    )
    .bind(event.id)
    .bind(event.title.as_ref())
    .bind(event.text.as_ref())
    .bind(event.starts_at)
    .bind(event.is_public)
    .bind(fit(&event.by))
    .bind(guild)
    .execute(connection)
    .await?;
    Ok(())
}

async fn write_offer(
    connection: &mut MySqlConnection,
    offer: &WarOffer,
    [name, enemy_name]: &[Box<str>; 2],
) -> Result<(), sqlx::Error> {
    let ([guild, enemy], [fee, enemy_fee]) = (offer.guilds, offer.terms.fees);
    sqlx::query(
        "INSERT INTO guild_wars (id, guild_id, enemy_id, guild_name, enemy_name, offered_at, \
         turn_id, is_accepted, days, kill_limit, guild_fee, enemy_fee, comment) \
         VALUES (?, ?, ?, ?, ?, TIMESTAMPADD(SECOND, ?, '1970-01-01'), ?, ?, ?, ?, ?, ?, ?) \
         ON DUPLICATE KEY UPDATE offered_at = VALUES(offered_at), turn_id = VALUES(turn_id), \
         is_accepted = VALUES(is_accepted), days = VALUES(days), \
         kill_limit = VALUES(kill_limit), guild_fee = VALUES(guild_fee), \
         enemy_fee = VALUES(enemy_fee), comment = VALUES(comment)",
    )
    .bind(offer.id)
    .bind(guild)
    .bind(enemy)
    .bind(name.as_ref())
    .bind(enemy_name.as_ref())
    .bind(offer.at)
    .bind(offer.turn)
    .bind(offer.is_accepted)
    .bind(offer.terms.days)
    .bind(offer.terms.kill_limit)
    .bind(fee)
    .bind(enemy_fee)
    .bind(offer.terms.comment.as_ref())
    .execute(connection)
    .await?;
    Ok(())
}

/// Leaves a guild with these ranks, in this order.
async fn write_ranks(
    connection: &mut MySqlConnection,
    guild: u32,
    ranks: &[GuildRank],
) -> Result<(), sqlx::Error> {
    for (place, rank) in ranks.iter().enumerate() {
        sqlx::query(
            "INSERT INTO guild_ranks (id, guild_id, name, level, place, goal_kind, goal_amount) \
             SELECT ?, id, ?, ?, ?, ?, ? FROM guilds WHERE id = ? \
             ON DUPLICATE KEY UPDATE name = VALUES(name), level = VALUES(level), \
             place = VALUES(place), goal_kind = VALUES(goal_kind), \
             goal_amount = VALUES(goal_amount)",
        )
        .bind(rank.id)
        .bind(rank.name.as_ref())
        .bind(rank.level)
        .bind(u8::try_from(place).unwrap_or(u8::MAX))
        .bind(rank.goal.map(|goal| goal.kind as u8))
        .bind(rank.goal.map(|goal| goal.amount))
        .bind(guild)
        .execute(&mut *connection)
        .await?;
    }
    let mut query = QueryBuilder::new("DELETE FROM guild_ranks WHERE guild_id = ");
    query.push_bind(guild);
    if !ranks.is_empty() {
        query.push(" AND id NOT IN (");
        let mut list = query.separated(", ");
        for rank in ranks {
            list.push_bind(rank.id);
        }
        query.push(")");
    }
    query.build().execute(connection).await?;
    Ok(())
}
