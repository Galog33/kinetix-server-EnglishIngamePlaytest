// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The daily reward, for scripts.

use kinetix_core::Position;

use crate::object::Who;

use super::Natives;

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Opens the wall, from the shrine that is there.
    natives.change(
        "open_rewards",
        |world, (who, x, y, z): (Who, u16, u16, u8)| {
            world.open_rewards(who.0, Some(Position::new(x, y, z)));
        },
    )?;
    // Begins another day, if the time of the server save has passed.
    natives.change("renew_reward_day", |world, ()| world.renew_reward_day())
}
