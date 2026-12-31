// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Copies of the map, for scripts: going in and out, and the rooms of bosses.

use kinetix_core::Position;
use kinetix_game::{Creature, GameEvent, InstanceId, World};

use super::{Natives, Outcome, position};
use crate::{context::Context, object::Who};

type Place = (u16, u16, u8);

/// A copy as scripts know it. The number is far from what Lua counts exactly,
/// and that of a closed copy means nothing.
fn copy(number: f64) -> InstanceId {
    #[allow(clippy::cast_possible_truncation, clippy::cast_sign_loss)]
    InstanceId::from_number(number as u64)
}

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    natives.ask("in_instance", |world, Who(id): Who| {
        world.is_in_instance(id)
    })?;
    // Whether any creature is in a copy.
    natives.ask("copy_of", |world, Who(id): Who| {
        let at = world.creature(id).map(Creature::position);
        at.is_some_and(|at| world.instance_at(at).is_some())
    })?;
    natives.change("enter_instance", |world, Who(id): Who| -> Outcome {
        match world.enter_instance(id) {
            Ok(_) => (true, None),
            Err(reason) => (false, Some(reason.to_string())),
        }
    })?;
    natives.change("leave_instance", |world, Who(id): Who| {
        world.leave_instance(id)
    })?;

    // The area of the room of a boss that has a place of the map.
    natives.ask("boss_area", |world, (x, y, z): Place| {
        world.boss_ground(position((x, y, z)))
    })?;
    natives.change(
        "exit_of_area",
        |world, (area, x, y, z): (usize, u16, u16, u8)| {
            world.set_instance_exit(area, position((x, y, z)));
        },
    )?;
    natives.ask("why_no_copy", |world, area: usize| {
        world.why_no_copy(area).map(|it| it.to_string())
    })?;
    natives.change("open_copy", |world, area: usize| {
        #[allow(clippy::cast_precision_loss)]
        match world.open_instance(area) {
            Ok(id) => (Some(id.number() as f64), None),
            Err(reason) => (None, Some(reason.to_string())),
        }
    })?;
    natives.change("close_copy", |world, number: f64| {
        world.close_instance(copy(number))
    })?;
    // Where a copy has a place of the map.
    natives.ask(
        "place_in_copy",
        |world, (number, x, y, z): (f64, u16, u16, u8)| {
            let place = world.place_in_instance(copy(number), position((x, y, z)));
            place.map_or((None, None, None), |Position { x, y, z }| {
                (Some(x), Some(y), Some(z))
            })
        },
    )?;
    // Everyone in a copy, the staff too.
    natives.ask("players_in_copy", |world, number: f64| {
        let players = world.players_in_instance(copy(number));
        players.into_iter().map(Who).collect::<Vec<_>>()
    })?;
    // Without a boss, nothing is asked any more.
    natives.change("offer_rooms", |world: &mut World, given: Offer| {
        let (Who(id), boss, common, copy, has_difficulty) = given;
        world.tell_once(GameEvent::RoomsOffered {
            id,
            boss: boss.map(Into::into),
            problems: [common, copy].map(|it| it.map(Into::into)),
            has_difficulty: has_difficulty == Some(true),
        });
    })?;
    natives.add("way_out_of_room", |lua, (x, y, z): Place| {
        let context = Context::of(lua)?;
        context
            .registry
            .borrow_mut()
            .add_way_out(position((x, y, z)));
        Ok(())
    })?;
    // Where who is there is on the map that everyone sees.
    natives.ask("true_position", |world, Who(id): Who| {
        let at = world.creature(id).map(Creature::position);
        at.map_or((None, None, None), |at| {
            let Position { x, y, z } = world.true_place(at);
            (Some(x), Some(y), Some(z))
        })
    })
}

type Offer = (
    Who,
    Option<String>,
    Option<String>,
    Option<String>,
    Option<bool>,
);
