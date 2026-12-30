// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quests and what they mark on the map, for scripts.

use std::{
    fs,
    io::ErrorKind,
    path::{Path, PathBuf},
};

use kinetix_data::{
    marks::{self, Sources},
    quests::{self, Numbers},
};
use kinetix_game::Quest;
use mlua::{Lua, Table, Value};

use crate::{context::Context, object::Who};

use super::Natives;

/// A file of the owner of the server. A server may do without it.
fn read(path: &Path, wrong: &mut Vec<String>) -> String {
    match fs::read_to_string(path) {
        Ok(text) => text.trim_start_matches('\u{FEFF}').to_owned(),
        Err(error) => {
            if error.kind() != ErrorKind::NotFound {
                wrong.push(format!("{}: {error}", path.display()));
            }
            String::new()
        }
    }
}

fn read_numbers(folder: &Path, wrong: &mut Vec<String>) -> Numbers {
    let text = read(&folder.join("quests/numbers.toml"), wrong);
    if text.is_empty() {
        return Numbers::default();
    }
    Numbers::read(&text).unwrap_or_else(|reason| {
        wrong.push(format!("quests/numbers.toml: {reason}"));
        Numbers::default()
    })
}

/// The files of the quest log. Their names give the order.
fn log_files(folder: &Path, wrong: &mut Vec<String>) -> Vec<PathBuf> {
    let entries = match fs::read_dir(folder) {
        Ok(entries) => entries,
        Err(error) => {
            if error.kind() != ErrorKind::NotFound {
                wrong.push(format!("{}: {error}", folder.display()));
            }
            return Vec::new();
        }
    };
    let paths = entries.filter_map(|entry| Some(entry.ok()?.path()));
    let mut files: Vec<_> = paths
        .filter(|path| path.extension().is_some_and(|it| it == "toml"))
        .collect();
    files.sort();
    files
}

/// Reads the quest log. A quest that cannot be read keeps its place, so that
/// the others keep theirs.
fn read_log(
    folder: &Path,
    numbers: &Numbers,
    setting: &impl Fn(&str) -> Option<String>,
    wrong: &mut Vec<String>,
) -> Vec<Quest> {
    let mut log = Vec::new();
    for path in log_files(folder, wrong) {
        let text = read(&path, wrong);
        let quest = quests::read(&text, numbers, setting);
        log.push(quest.unwrap_or_else(|reason| {
            let name = path.file_name().unwrap_or_default().to_string_lossy();
            wrong.push(format!("quests/log/{name}: {reason}"));
            Quest {
                name: "".into(),
                key: quests::NOTHING,
                from: 0,
                missions: Vec::new(),
            }
        }));
    }
    log
}

/// The numbers in tables within tables, as scripts look for them.
fn tree(lua: &Lua, numbers: &Numbers, of_quests: bool) -> mlua::Result<Table> {
    let root = lua.create_table()?;
    for (name, number) in numbers.all(of_quests) {
        let mut at = root.clone();
        let mut parts = name.split('.').peekable();
        while let Some(part) = parts.next() {
            // A step such as `Mission07.1` is `Mission07[1]` to them.
            let key = match part.parse::<i64>() {
                Ok(step) if step.to_string() == part => Value::Integer(step),
                _ => Value::String(lua.create_string(part)?),
            };
            if parts.peek().is_none() {
                at.raw_set(key, number)?;
            } else {
                at = match at.raw_get::<Option<Table>>(&key)? {
                    Some(inner) => inner,
                    None => {
                        let inner = lua.create_table()?;
                        at.raw_set(key, &inner)?;
                        inner
                    }
                };
            }
        }
    }
    Ok(root)
}

pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Reads the quests of a folder of systems. Texts show the settings given.
    // Tells the numbers of quests, the other ones and what is wrong.
    natives.add("read_quests", |lua, (folder, settings): (String, Table)| {
        let (folder, mut wrong) = (Path::new(&folder), Vec::new());
        let numbers = read_numbers(folder, &mut wrong);
        let setting = |name: &str| settings.get::<Option<String>>(name).ok().flatten();
        let log = read_log(&folder.join("quests/log"), &numbers, &setting, &mut wrong);
        wrong.extend(Context::of(lua)?.world().set_quests(log));
        Ok((
            tree(lua, &numbers, true)?,
            tree(lua, &numbers, false)?,
            wrong,
        ))
    })?;
    // Adds to the map what the same folder has for it. Tells what is wrong.
    natives.add("mark_places", |lua, folder: String| {
        let (folder, mut wrong) = (Path::new(&folder), Vec::new());
        // What is wrong with the numbers was told as the quests were read.
        let numbers = read_numbers(folder, &mut Vec::new());
        let mut file = |name| read(&folder.join("map").join(name), &mut wrong);
        let [doors, given, texts, items] =
            ["doors.toml", "marks.toml", "texts.toml", "items.toml"].map(&mut file);
        let sources = Sources {
            doors: &doors,
            marks: &given,
            texts: &texts,
            items: &items,
        };
        let (marks, mistakes) = marks::read(&sources, &numbers);
        wrong.extend(mistakes);
        let context = Context::of(lua)?;
        wrong.extend(context.world().mark_map(&marks));
        context.settle(lua);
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
