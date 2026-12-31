// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Guilds, their members and their wars.

mod past;
mod write;

use std::collections::{BTreeMap, HashMap, HashSet};

use kinetix_core::{
    GoalKind, GuildApplicant, GuildBook, GuildEvent, GuildInvitation, GuildMember, GuildPerson,
    GuildRank, GuildRecord, GuildWar, RankGoal, WarOffer, WarTerms,
};
use sqlx::{MySqlConnection, MySqlPool, QueryBuilder, Row, mysql::MySqlRow};

use crate::{character::number, website};

pub use past::{news, wars_of};
pub use write::write;

/// How long guilds remember what happened, says the manual, and for how long
/// a refused war keeps two of them from another one.
const NEWS_DAYS: u8 = 30;
const TRUCE_DAYS: u8 = 7;

fn text(row: &MySqlRow, column: &str) -> Result<Box<str>, sqlx::Error> {
    Ok(row.try_get::<String, _>(column)?.into())
}

/// Drops what nobody will ask for again. Only while no other server is there.
async fn tidy(connection: &mut MySqlConnection) -> Result<(), sqlx::Error> {
    sqlx::query("DELETE FROM guild_log WHERE happened_at < UTC_TIMESTAMP() - INTERVAL ? DAY")
        .bind(NEWS_DAYS)
        .execute(&mut *connection)
        .await?;
    sqlx::query(
        "DELETE w FROM guild_wars w LEFT JOIN guilds a ON a.id = w.guild_id \
         LEFT JOIN guilds b ON b.id = w.enemy_id WHERE a.id IS NULL AND b.id IS NULL",
    )
    .execute(connection)
    .await?;
    Ok(())
}

/// Every guild with all its members, and the wars that are not over.
pub async fn read(
    connection: &mut MySqlConnection,
    website: &MySqlPool,
) -> Result<GuildBook, sqlx::Error> {
    tidy(connection).await?;
    let rows = sqlx::query(
        "SELECT id, name, motto, bank, description, emblem, takes_applications, is_active, \
         TIMESTAMPDIFF(SECOND, '1970-01-01', founded_at) AS founded_at, \
         COALESCE(TIMESTAMPDIFF(SECOND, '1970-01-01', ends_at), 0) AS ends_at \
         FROM guilds ORDER BY id",
    )
    .fetch_all(&mut *connection)
    .await?;
    let mut guilds = BTreeMap::new();
    for row in &rows {
        let guild = GuildRecord {
            id: number(row, "id")?,
            name: text(row, "name")?,
            motto: text(row, "motto")?,
            description: text(row, "description")?,
            emblem: number(row, "emblem")?,
            takes_applications: number::<u8>(row, "takes_applications")? != 0,
            bank: row.try_get("bank")?,
            founded_at: number(row, "founded_at")?,
            is_active: number::<u8>(row, "is_active")? != 0,
            ends_at: number(row, "ends_at")?,
            ..GuildRecord::default()
        };
        guilds.insert(guild.id, guild);
    }
    let rows = sqlx::query(
        "SELECT id, guild_id, name, level, COALESCE(goal_kind, 0) AS goal_kind, \
         COALESCE(goal_amount, 0) AS goal_amount \
         FROM guild_ranks ORDER BY level DESC, place, id",
    )
    .fetch_all(&mut *connection)
    .await?;
    for row in &rows {
        let kind = GoalKind::from_number(number(row, "goal_kind")?);
        let amount = number(row, "goal_amount")?;
        if let Some(guild) = guilds.get_mut(&number(row, "guild_id")?) {
            guild.ranks.push(GuildRank {
                id: number(row, "id")?,
                name: text(row, "name")?,
                level: number(row, "level")?,
                goal: kind.map(|kind| RankGoal { kind, amount }),
            });
        }
    }
    read_people(connection, website, &mut guilds).await?;
    read_events(connection, &mut guilds).await?;
    let rows = sqlx::query("SELECT character_id, guild_id, chosen_id FROM guild_votes")
        .fetch_all(&mut *connection)
        .await?;
    for row in &rows {
        if let Some(guild) = guilds.get_mut(&number(row, "guild_id")?) {
            let (by, chosen) = (number(row, "character_id")?, number(row, "chosen_id")?);
            guild.votes.insert(by, chosen);
        }
    }
    let last_war: Option<u32> = sqlx::query_scalar("SELECT MAX(id) FROM guild_wars")
        .fetch_one(&mut *connection)
        .await?;
    let last_guild: Option<u32> =
        sqlx::query_scalar("SELECT GREATEST(MAX(guild_id), MAX(enemy_id)) FROM guild_wars")
            .fetch_one(&mut *connection)
            .await?;
    let offers = read_offers(connection).await?;
    let truces = read_truces(connection).await?;
    Ok(GuildBook {
        guilds: guilds.into_values().collect(),
        wars: read_wars(connection).await?,
        offers,
        truces,
        next_guild: last_guild.unwrap_or(0).saturating_add(1),
        next_rank: 0,
        // The world counts on from those it reads.
        next_event: 0,
        next_war: last_war.unwrap_or(0).saturating_add(1),
    })
}

/// Members, and who was invited or applied, with what the website knows.
async fn read_people(
    connection: &mut MySqlConnection,
    website: &MySqlPool,
    guilds: &mut BTreeMap<u32, GuildRecord>,
) -> Result<(), sqlx::Error> {
    /// Joined to each of the three tables, which are `m`.
    const PERSON: &str = "m.character_id, m.guild_id, COALESCE(c.name, '') AS name, \
         COALESCE(c.account_id, 0) AS account_id, COALESCE(c.vocation, 0) AS vocation, \
         COALESCE(c.experience, 0) AS experience, CAST(LEAST(GREATEST(COALESCE( \
         CAST(d.value AS SIGNED), 0), 0), 65535) AS UNSIGNED) AS achievement_points";
    let query = |more: &str, table: &str| {
        let query = format!(
            "SELECT {PERSON}, {more} FROM {table} m \
             LEFT JOIN characters c ON c.id = m.character_id \
             LEFT JOIN character_data d ON d.character_id = m.character_id \
             AND d.name = 'achievements.points' AND JSON_TYPE(d.value) = 'INTEGER'"
        );
        sqlx::AssertSqlSafe(query)
    };
    let members = query(
        "m.rank_id, m.nick, m.is_held, TIMESTAMPDIFF(SECOND, '1970-01-01', m.joined_at) AS joined_at",
        "guild_members",
    );
    let members = sqlx::query(members).fetch_all(&mut *connection).await?;
    let invited = query(
        "TIMESTAMPDIFF(SECOND, '1970-01-01', m.invited_at) AS invited_at",
        "guild_invitations",
    );
    let invited = sqlx::query(invited).fetch_all(&mut *connection).await?;
    let applicants = query(
        "m.message, TIMESTAMPDIFF(SECOND, '1970-01-01', m.applied_at) AS applied_at, \
         COALESCE(TIMESTAMPDIFF(SECOND, '1970-01-01', m.refused_at), 0) AS refused_at",
        "guild_applications",
    );
    let applicants = sqlx::query(applicants).fetch_all(&mut *connection).await?;
    let all = members.iter().chain(&invited).chain(&applicants);
    let wanted: HashSet<u32> = all
        .map(|row| number(row, "character_id"))
        .collect::<Result<_, _>>()?;
    let known = read_accounts(website, wanted.into_iter().collect()).await?;
    let person = |row: &MySqlRow| {
        let character = number(row, "character_id")?;
        let mut who = GuildPerson {
            name: text(row, "name")?,
            account: number(row, "account_id")?,
            premium_until: 0,
            vocation: number(row, "vocation")?,
            experience: number(row, "experience")?,
            achievement_points: number(row, "achievement_points")?,
        };
        // Nothing is known of who the website has not any more.
        let leaves_at = match known.get(&character) {
            Some(known) => {
                who.premium_until = known.premium_until;
                if who.name.is_empty() {
                    // It has not come to this world yet.
                    (who.name, who.account) = (known.name.clone(), known.account);
                }
                known.leaves_at
            }
            None => 1,
        };
        Ok::<_, sqlx::Error>((character, who, leaves_at))
    };
    for row in &members {
        let (character, who, leaves_at) = person(row)?;
        let member = GuildMember {
            who,
            rank: number(row, "rank_id")?,
            nick: text(row, "nick")?,
            joined_at: number(row, "joined_at")?,
            leaves_at,
            is_held: number::<u8>(row, "is_held")? != 0,
        };
        if let Some(guild) = guilds.get_mut(&number(row, "guild_id")?) {
            guild.members.insert(character, member);
        }
    }
    let mut gone = Vec::new();
    for row in &invited {
        let (character, who, leaves_at) = person(row)?;
        let guild = guilds.get_mut(&number(row, "guild_id")?);
        if let Some(guild) = guild.filter(|_| leaves_at == 0) {
            let at = number(row, "invited_at")?;
            guild.invited.insert(character, GuildInvitation { who, at });
        } else {
            gone.push(character);
        }
    }
    for row in &applicants {
        let (character, who, leaves_at) = person(row)?;
        let guild = guilds.get_mut(&number(row, "guild_id")?);
        if let Some(guild) = guild.filter(|_| leaves_at == 0) {
            let applicant = GuildApplicant {
                who,
                message: text(row, "message")?,
                at: number(row, "applied_at")?,
                refused_at: number(row, "refused_at")?,
            };
            guild.applicants.insert(character, applicant);
        } else {
            gone.push(character);
        }
    }
    for some in gone.chunks(1_000) {
        for start in [
            "DELETE FROM guild_invitations WHERE character_id IN (",
            "DELETE FROM guild_applications WHERE character_id IN (",
        ] {
            let mut query = QueryBuilder::<sqlx::MySql>::new(start);
            list(&mut query, some);
            query.build().execute(&mut *connection).await?;
        }
    }
    Ok(())
}

async fn read_events(
    connection: &mut MySqlConnection,
    guilds: &mut BTreeMap<u32, GuildRecord>,
) -> Result<(), sqlx::Error> {
    let rows = sqlx::query(
        "SELECT id, guild_id, title, text, is_public, announced_by, \
         TIMESTAMPDIFF(SECOND, '1970-01-01', starts_at) AS starts_at \
         FROM guild_events ORDER BY starts_at, id",
    )
    .fetch_all(connection)
    .await?;
    for row in &rows {
        if let Some(guild) = guilds.get_mut(&number(row, "guild_id")?) {
            guild.events.push(GuildEvent {
                id: number(row, "id")?,
                title: text(row, "title")?,
                text: text(row, "text")?,
                starts_at: number(row, "starts_at")?,
                is_public: number::<u8>(row, "is_public")? != 0,
                by: text(row, "announced_by")?,
            });
        }
    }
    Ok(())
}

/// What the website knows about a character.
struct Known {
    name: Box<str>,
    account: u32,
    premium_until: u64,
    /// When it is deleted; zero if it stays.
    leaves_at: u64,
}

async fn read_accounts(
    website: &MySqlPool,
    wanted: Vec<u32>,
) -> Result<HashMap<u32, Known>, sqlx::Error> {
    let mut known = HashMap::with_capacity(wanted.len());
    let has_dates = website::has(website, "character_deletions").await?;
    for some in wanted.chunks(1_000) {
        // Staff counts as premium without having paid for it.
        let mut query = QueryBuilder::<sqlx::MySql>::new(
            "SELECT p.id, p.name, p.account_id, p.deletion, \
             CAST(IF(p.group_id >= 4, 4294967295, COALESCE(a.lastday, 0)) AS UNSIGNED) \
             AS premium_until FROM players p LEFT JOIN accounts a ON a.id = p.account_id \
             WHERE p.id IN (",
        );
        list(&mut query, some);
        for row in &query.build().fetch_all(website).await? {
            let person = Known {
                name: text(row, "name")?,
                account: number(row, "account_id")?,
                premium_until: number(row, "premium_until")?,
                leaves_at: number(row, "deletion")?,
            };
            known.insert(number(row, "id")?, person);
        }
        if has_dates {
            let mut query = QueryBuilder::<sqlx::MySql>::new(
                "SELECT player_id, TIMESTAMPDIFF(SECOND, '1970-01-01', delete_at) AS delete_at \
                 FROM character_deletions WHERE player_id IN (",
            );
            list(&mut query, some);
            for row in &query.build().fetch_all(website).await? {
                if let Some(person) = known.get_mut(&number(row, "player_id")?)
                    && person.leaves_at == 0
                {
                    person.leaves_at = number(row, "delete_at")?;
                }
            }
        }
    }
    Ok(known)
}

/// Ends a query that asks for some numbers.
fn list(query: &mut QueryBuilder<sqlx::MySql>, numbers: &[u32]) {
    let mut list = query.separated(", ");
    for number in numbers {
        list.push_bind(*number);
    }
    query.push(")");
}

/// Wars that were declared and did not begin.
async fn read_offers(connection: &mut MySqlConnection) -> Result<Vec<WarOffer>, sqlx::Error> {
    let rows = sqlx::query(
        "SELECT w.id, w.guild_id, w.enemy_id, w.turn_id, w.is_accepted, w.days, w.kill_limit, \
         w.guild_fee, w.enemy_fee, w.comment, \
         TIMESTAMPDIFF(SECOND, '1970-01-01', w.offered_at) AS offered_at \
         FROM guild_wars w JOIN guilds a ON a.id = w.guild_id JOIN guilds b ON b.id = w.enemy_id \
         WHERE w.started_at IS NULL AND w.outcome IS NULL ORDER BY w.id",
    )
    .fetch_all(connection)
    .await?;
    let offers = rows.iter().map(|row| {
        Ok(WarOffer {
            id: number(row, "id")?,
            guilds: [number(row, "guild_id")?, number(row, "enemy_id")?],
            terms: WarTerms {
                days: number(row, "days")?,
                kill_limit: number(row, "kill_limit")?,
                fees: [row.try_get("guild_fee")?, row.try_get("enemy_fee")?],
                comment: text(row, "comment")?,
            },
            at: number(row, "offered_at")?,
            turn: number(row, "turn_id")?,
            is_accepted: number::<u8>(row, "is_accepted")? != 0,
        })
    });
    offers.collect()
}

/// Guilds that refused a war of each other not long ago.
async fn read_truces(
    connection: &mut MySqlConnection,
) -> Result<Vec<([u32; 2], u64)>, sqlx::Error> {
    let rows = sqlx::query(
        "SELECT guild_id, enemy_id, TIMESTAMPDIFF(SECOND, '1970-01-01', ends_at) AS ends_at \
         FROM guild_wars WHERE outcome = 5 AND ends_at > UTC_TIMESTAMP() - INTERVAL ? DAY",
    )
    .bind(TRUCE_DAYS)
    .fetch_all(connection)
    .await?;
    let truces = rows.iter().map(|row| {
        let guilds = [number(row, "guild_id")?, number(row, "enemy_id")?];
        Ok((guilds, number(row, "ends_at")?))
    });
    truces.collect()
}

/// Those whose time went by while the server was closed too: the world ends
/// them and tells who won.
async fn read_wars(connection: &mut MySqlConnection) -> Result<Vec<GuildWar>, sqlx::Error> {
    let rows = sqlx::query(
        "SELECT w.id, w.guild_id, w.enemy_id, w.kill_limit, w.guild_fee, w.enemy_fee, \
         TIMESTAMPDIFF(SECOND, '1970-01-01', w.started_at) AS started_at, \
         COALESCE(TIMESTAMPDIFF(SECOND, '1970-01-01', w.ends_at), 0) AS ends_at \
         FROM guild_wars w JOIN guilds a ON a.id = w.guild_id JOIN guilds b ON b.id = w.enemy_id \
         WHERE w.started_at IS NOT NULL AND w.outcome IS NULL ORDER BY w.id",
    )
    .fetch_all(&mut *connection)
    .await?;
    let mut wars = Vec::with_capacity(rows.len());
    for row in &rows {
        wars.push(GuildWar {
            id: number(row, "id")?,
            guilds: [number(row, "guild_id")?, number(row, "enemy_id")?],
            fees: [row.try_get("guild_fee")?, row.try_get("enemy_fee")?],
            started_at: number(row, "started_at")?,
            kills: [0; 2],
            kill_limit: number(row, "kill_limit")?,
            ends_at: number(row, "ends_at")?,
            fallen: Vec::new(),
        });
    }
    if wars.is_empty() {
        return Ok(wars);
    }
    let mut query = of_wars(
        "SELECT war_id, guild_id, COUNT(*) AS kills FROM guild_war_kills WHERE war_id IN (",
        &wars,
    );
    query.push(") GROUP BY war_id, guild_id");
    let mut kills = HashMap::new();
    for row in &query.build().fetch_all(&mut *connection).await? {
        let key: (u32, u32) = (number(row, "war_id")?, number(row, "guild_id")?);
        kills.insert(key, number(row, "kills")?);
    }
    for war in &mut wars {
        for (count, guild) in war.kills.iter_mut().zip(war.guilds) {
            *count = kills.get(&(war.id, guild)).copied().unwrap_or(0);
        }
    }
    let mut query = of_wars(
        "SELECT war_id, victim, TIMESTAMPDIFF(SECOND, '1970-01-01', killed_at) AS killed_at \
         FROM guild_war_kills WHERE war_id IN (",
        &wars,
    );
    query.push(") AND killed_at > UTC_TIMESTAMP() - INTERVAL 1 DAY ORDER BY id");
    for row in &query.build().fetch_all(connection).await? {
        let id: u32 = number(row, "war_id")?;
        if let Some(war) = wars.iter_mut().find(|war| war.id == id) {
            let victim = row.try_get::<String, _>("victim")?;
            war.fallen.push((victim.into(), number(row, "killed_at")?));
        }
    }
    Ok(wars)
}

/// A query about some wars, open for what comes after them.
fn of_wars(start: &'static str, wars: &[GuildWar]) -> QueryBuilder<sqlx::MySql> {
    let mut query = QueryBuilder::new(start);
    let mut list = query.separated(", ");
    for war in wars {
        list.push_bind(war.id);
    }
    query
}
