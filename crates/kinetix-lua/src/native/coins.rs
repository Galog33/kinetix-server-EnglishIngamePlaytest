// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Coins of the account and names, which are for the store to change: scripts
//! only look at them.

use crate::object::Who;

use super::Natives;

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Regular, transferable and reserved ones, as last heard of.
    natives.ask("coins", |world, who: Who| {
        let coins = world.coins(who.0);
        (coins.regular, coins.transferable, coins.reserved)
    })?;
    natives.ask("world_name", |world, (): ()| world.name.to_string())?;
    natives.change("set_sex", |world, (who, is_male): (Who, bool)| {
        world.set_sex(who.0, is_male);
    })?;
    // Opens the store where a name is changed, or asks for the new one.
    natives.change("ask_name", |world, (who, opens): (Who, bool)| {
        world.ask_name(who.0, opens);
    })
}
