// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Characters that were made on the website and are not in the game yet.

use kinetix_core::{Outfit, Position};
use sqlx::{MySqlPool, Row, mysql::MySqlRow};

use crate::{Character, Progress, Skill, character::number};

/// Looks for a character that was not deleted.
pub async fn find(website: &MySqlPool, name: &str) -> Result<Option<u32>, sqlx::Error> {
    let row = sqlx::query("SELECT id FROM players WHERE name = ? AND deletion = 0")
        .bind(name)
        .fetch_optional(website)
        .await?;
    row.map(|row| number(&row, "id")).transpose()
}

/// Reads a character as the website made it, if there is one.
pub async fn read(website: &MySqlPool, id: u32) -> Result<Option<Character>, sqlx::Error> {
    let row = sqlx::query(
        "SELECT id, account_id, name, sex, vocation, experience, health, mana, soul, \
         looktype, lookhead, lookbody, looklegs, lookfeet, lookaddons, \
         posx, posy, posz, town_id, stamina, offlinetraining_time, maglevel, manaspent, \
         skill_fist, skill_fist_tries, skill_club, skill_club_tries, \
         skill_sword, skill_sword_tries, skill_axe, skill_axe_tries, \
         skill_dist, skill_dist_tries, skill_shielding, skill_shielding_tries, \
         skill_fishing, skill_fishing_tries, lastlogin, lastlogout, \
         blessings1, blessings2, blessings3, blessings4, blessings5, blessings6, blessings7, \
         blessings8, balance, group_id, COALESCE(quickloot_fallback, 0) AS quickloot_fallback \
         FROM players WHERE id = ?",
    )
    .bind(id)
    .fetch_optional(website)
    .await?;
    row.as_ref().map(character_from).transpose()
}

fn character_from(row: &MySqlRow) -> Result<Character, sqlx::Error> {
    /// The lowest group that does not compete with players.
    const FIRST_STAFF: i64 = 4;
    /// The most dust for the forge that who never raised it can have.
    const DUST_LIMIT: u16 = 100;
    let skill = |level, tries| {
        Ok::<_, sqlx::Error>(Skill {
            level: number(row, level)?,
            tries: number(row, tries)?,
        })
    };
    let blessing = |column| {
        // The column lets it be negative.
        let amount: i64 = number(row, column)?;
        Ok::<_, sqlx::Error>(u8::try_from(amount.max(0)).unwrap_or(u8::MAX))
    };
    let progress = Progress {
        loot_to_backpack: number::<i64>(row, "quickloot_fallback")? != 0,
        is_staff: number::<i64>(row, "group_id")? >= FIRST_STAFF,
        dust_limit: DUST_LIMIT,
        sex: number(row, "sex")?,
        vocation: number(row, "vocation")?,
        town: number(row, "town_id")?,
        experience: number(row, "experience")?,
        health: number(row, "health")?,
        mana: number(row, "mana")?,
        soul: number(row, "soul")?,
        stamina_minutes: number(row, "stamina")?,
        offline_training_seconds: number(row, "offlinetraining_time")?,
        position: Position::new(
            number(row, "posx")?,
            number(row, "posy")?,
            number(row, "posz")?,
        ),
        outfit: Outfit {
            look: number(row, "looktype")?,
            colors: [
                number(row, "lookhead")?,
                number(row, "lookbody")?,
                number(row, "looklegs")?,
                number(row, "lookfeet")?,
            ],
            addons: number(row, "lookaddons")?,
            ..Outfit::default()
        },
        magic: skill("maglevel", "manaspent")?,
        skills: [
            skill("skill_fist", "skill_fist_tries")?,
            skill("skill_club", "skill_club_tries")?,
            skill("skill_sword", "skill_sword_tries")?,
            skill("skill_axe", "skill_axe_tries")?,
            skill("skill_dist", "skill_dist_tries")?,
            skill("skill_shielding", "skill_shielding_tries")?,
            skill("skill_fishing", "skill_fishing_tries")?,
        ],
        bank: number(row, "balance")?,
        blessings: [
            blessing("blessings1")?,
            blessing("blessings2")?,
            blessing("blessings3")?,
            blessing("blessings4")?,
            blessing("blessings5")?,
            blessing("blessings6")?,
            blessing("blessings7")?,
            blessing("blessings8")?,
        ],
        ..Progress::default()
    };
    Ok(Character {
        id: number(row, "id")?,
        account: number(row, "account_id")?,
        name: row.try_get("name")?,
        premium_until: 0,
        rank: 1,
        last_login: number(row, "lastlogin")?,
        last_logout: number(row, "lastlogout")?,
        progress,
        items: Vec::new(),
        guild: None,
        homecoming: None,
        facts: crate::AccountFacts::default(),
        circle: crate::Circle::default(),
        data: Vec::new(),
    })
}
