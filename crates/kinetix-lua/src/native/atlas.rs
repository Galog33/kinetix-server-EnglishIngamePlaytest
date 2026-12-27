// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia, for scripts.

use kinetix_core::Position;
use kinetix_game::MapRaid;

use crate::object::Who;

use super::Natives;

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // The number and the name of the part of the map a place is in.
    natives.ask("map_part", |world, (x, y, z): (u16, u16, u8)| {
        let part = world.map_part(Position::new(x, y, z));
        let name = part.and_then(|part| world.atlas.parts.get(&part));
        (part, name.map(|part| part.name.to_string()))
    })?;
    natives.ask("map_part_name", |world, part: u16| {
        let part = world.atlas.parts.get(&part);
        part.map(|part| part.name.to_string())
    })?;
    // Areas that can be discovered.
    natives.ask("map_areas", |world, ()| world.atlas.explorable().count())?;
    natives.ask("areas_discovered", |world, who: Who| {
        world.areas_discovered(who.0)
    })?;
    natives.change(
        "set_map_raid",
        |world, (name, x, y, z, is_running, starts_at): (String, u16, u16, u8, bool, Option<u64>)| {
            let raid = MapRaid {
                place: Position::new(x, y, z),
                is_running,
                starts_at,
            };
            world.set_map_raid(&name, Some(raid));
        },
    )?;
    natives.change("end_map_raid", |world, name: String| {
        world.set_map_raid(&name, None);
    })
}
