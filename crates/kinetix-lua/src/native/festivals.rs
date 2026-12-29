// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year and the Anniversary Calendar, for scripts.

use kinetix_game::{Bounty, MountState};

use crate::object::Who;

use super::Natives;

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    natives.ask("has_festival", |world, name: String| {
        world.has_festival(&name)
    })?;
    // What changes today, in hundredths of the usual.
    natives.add("festivity", |lua, ()| {
        let context = crate::context::Context::of(lua)?;
        let now = context.world().festivity();
        let table = lua.create_table()?;
        table.set("experience", now.experience)?;
        table.set("skill", now.skill)?;
        table.set("loot", now.loot)?;
        table.set("boss_loot", now.boss_loot)?;
        table.set("births", now.births)?;
        table.set("boss_wait", now.boss_wait)?;
        table.set("forge", now.forge)?;
        table.set("double_bestiary", now.double_bestiary)?;
        table.set("double_bosstiary", now.double_bosstiary)?;
        table.set("fast_exercise", now.fast_exercise)?;
        Ok(table)
    })?;
    natives.change(
        "give_experience",
        |world, (name, percent, premium, races): (String, u16, bool, Vec<u16>)| {
            world.grant_bounty(Bounty {
                name: name.into(),
                percent,
                premium,
                races: races.into(),
            });
        },
    )?;
    // In how many times the usual.
    natives.ask("experience_today", |world, who: Who| world.feast(who.0))?;
    natives.change("end_experience", |world, name: String| {
        world.end_bounty(&name)
    })?;

    natives.change("open_calendar", |world, who: Who| {
        world.open_calendar(who.0);
    })?;
    natives.ask("calendar_is_on", |world, ()| world.calendar_is_on())?;
    // How far a player is from its mount, and how many rewards it took.
    natives.ask("calendar_mount", |world, who: Who| {
        let state = world.calendar_mount(who.0);
        match state.unwrap_or(MountState::Over) {
            MountState::Claims(claims) => ("claims", claims),
            MountState::Waits => ("waits", 0),
            MountState::Ready => ("ready", 0),
            MountState::Chosen => ("chosen", 0),
            MountState::Over => ("over", 0),
        }
    })?;
    // The mounts there are, how many rewards they take and when they come.
    natives.add("calendar_mounts", |lua, ()| {
        let context = crate::context::Context::of(lua)?;
        let world = context.world();
        let rules = std::sync::Arc::clone(&world.calendar);
        let Some((mount, (from, until))) = rules.mount.as_ref().zip(world.mount_days()) else {
            return Ok(None);
        };
        let kinds = lua.create_table()?;
        for kind in &mount.kinds {
            let colors: Vec<_> = kind.colors.keys().map(String::as_str).collect();
            kinds.push(lua.create_table_from([
                ("name", mlua::IntoLua::into_lua(kind.name.as_str(), lua)?),
                ("colors", mlua::IntoLua::into_lua(colors, lua)?),
            ])?)?;
        }
        let table = lua.create_table()?;
        table.set("claims", mount.claims)?;
        table.set("from", from)?;
        table.set("until", until)?;
        table.set("kinds", kinds)?;
        Ok(Some(table))
    })?;
    natives.change(
        "choose_calendar_mount",
        |world, (who, kind, color): (Who, String, String)| {
            world.choose_calendar_mount(who.0, &kind, &color)
        },
    )
}
