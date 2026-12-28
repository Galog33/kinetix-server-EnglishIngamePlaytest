// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quest log, for scripts.

use kinetix_game::{Mission, Quest};
use mlua::{Table, Value};

use crate::{context::Context, object::Who};

use super::Natives;

fn mission(table: &Table) -> mlua::Result<Mission> {
    Ok(Mission {
        number: table.get("missionId")?,
        name: table.get::<String>("name")?.into(),
        key: table.get("storageId")?,
        from: table.get("startValue")?,
        to: table.get("endValue")?,
    })
}

fn quest(table: &Table) -> mlua::Result<Quest> {
    let missions = table.get::<Table>("missions")?;
    let missions = missions.sequence_values::<Table>();
    Ok(Quest {
        name: table.get::<String>("name")?.into(),
        key: table.get("startStorageId")?,
        from: table.get("startStorageValue")?,
        missions: missions.map(|it| mission(&it?)).collect::<Result<_, _>>()?,
    })
}

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Tells what is wrong with them. A quest that cannot be read keeps its
    // number, so that the others keep theirs.
    natives.add("set_quests", |lua, list: Table| {
        let (mut quests, mut wrong) = (Vec::new(), Vec::new());
        for (number, table) in (1..).zip(list.sequence_values::<Value>()) {
            let read = match &table? {
                Value::Table(table) => quest(table),
                _ => Err(mlua::Error::runtime("it is not a table")),
            };
            quests.push(read.unwrap_or_else(|problem| {
                wrong.push(format!("quest {number}: {problem}"));
                Quest {
                    name: "".into(),
                    key: -1,
                    from: 0,
                    missions: Vec::new(),
                }
            }));
        }
        wrong.extend(Context::of(lua)?.world().set_quests(quests));
        Ok(wrong)
    })?;
    // The last two: whether to tell the player, and whether to celebrate.
    natives.change(
        "note_quest",
        |world, (who, key, before, tells, celebrates): (Who, i64, i64, bool, bool)| {
            world.note_quest(who.0, key, before, (tells, celebrates));
        },
    )
}
