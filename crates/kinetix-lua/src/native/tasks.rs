// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The task board, for scripts that give or ask for its points.

use kinetix_game::{Creature, TaskFund};

use crate::object::Who;

use super::Natives;

fn fund(name: &str) -> mlua::Result<TaskFund> {
    Ok(match name {
        "bounty" => TaskFund::Bounty,
        "elite" => TaskFund::Elite,
        "soulseals" => TaskFund::Soulseals,
        _ => {
            return Err(mlua::Error::runtime(format!(
                "there are no '{name}' points"
            )));
        }
    })
}

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Points of hunting tasks, of bounties and of elite ones, and soulseals.
    natives.ask("task_funds", |world, who: Who| {
        let player = world.creature(who.0).and_then(Creature::player);
        player.map_or((0, 0, 0, 0), |player| {
            let board = &player.tasks;
            (
                player.task_points(),
                board.bounty_points,
                board.elite_points,
                board.soulseals,
            )
        })
    })?;
    natives.change(
        "give_task_points",
        |world, (who, amount, refund): (Who, u64, bool)| {
            world.give_task_points(who.0, amount, refund);
        },
    )?;
    natives.change(
        "take_task_points",
        |world, (who, amount, invests): (Who, u64, bool)| {
            world.take_task_points(who.0, amount, invests)
        },
    )?;
    natives.add(
        "change_task_fund",
        |lua, (who, name, by): (Who, String, i64)| {
            let fund = fund(&name)?;
            let context = crate::context::Context::of(lua)?;
            let done = context.world().change_task_fund(who.0, fund, by);
            Ok(done)
        },
    )?;
    natives.change("expand_tasks", |world, (who, expanded): (Who, bool)| {
        world.expand_tasks(who.0, expanded);
    })?;
    natives.change("stock_deliveries", |world, who: Who| {
        world.stock_deliveries(who.0)
    })?;
    natives.change("open_pit", |world, who: Who| world.open_pit(who.0))
}
