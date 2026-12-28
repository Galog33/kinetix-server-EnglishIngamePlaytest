// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

use std::path::{Path, PathBuf};

use kinetix_data::map::BaseMap;
use mlua::{IntoLua, Lua, Value};

use crate::context::Context;

use super::Natives;

/// Adds what loading scripts takes.
pub fn add(natives: &Natives<'_>) -> mlua::Result<()> {
    // Lua files of a folder and of those inside it, always in the same order.
    natives.add("files", |_, folder: String| {
        let mut files = Vec::new();
        collect(Path::new(&folder), &mut files)
            .map_err(|error| mlua::Error::runtime(format!("{folder}: {error}")))?;
        files.sort();
        Ok(files
            .into_iter()
            .map(|file| file.to_string_lossy().replace('\\', "/"))
            .collect::<Vec<_>>())
    })?;
    // Puts a small map in the place of what is there, and tells how many
    // tiles it has.
    natives.add("lay_map", |lua, path: String| {
        let context = Context::of(lua)?;
        let mut world = context.world();
        let file = std::fs::File::open(&path);
        let file = file.map_err(|error| mlua::Error::runtime(format!("{path}: {error}")))?;
        let patch = BaseMap::load(std::io::BufReader::new(file), world.item_types());
        let patch = patch.map_err(|error| mlua::Error::runtime(format!("{path}: {error}")))?;
        Ok(world.lay_map(&patch))
    })?;
    // What a file of settings says, as tables. `[[boss]]` becomes a list. One
    // that may be missing is empty then.
    natives.add("read_settings", |lua, (path, may_miss): (String, bool)| {
        let text = match std::fs::read_to_string(&path) {
            Err(error) if may_miss && error.kind() == std::io::ErrorKind::NotFound => {
                tracing::warn!("{path} is missing, so nothing of it is in the game");
                Ok(String::new())
            }
            other => other,
        };
        let text = text.map_err(|error| mlua::Error::runtime(format!("{path}: {error}")))?;
        let table = toml::from_str::<toml::Table>(text.trim_start_matches('\u{FEFF}'));
        let table = table.map_err(|error| mlua::Error::runtime(format!("{path}: {error}")))?;
        settings(lua, toml::Value::Table(table))
    })?;
    natives.add("read", |lua, path: String| match std::fs::read(&path) {
        Ok(bytes) => {
            let bytes = bytes.strip_prefix(b"\xEF\xBB\xBF").unwrap_or(&bytes);
            Ok((Some(lua.create_string(bytes)?), None))
        }
        Err(error) => Ok((None, Some(format!("{path}: {error}")))),
    })
}

fn settings(lua: &Lua, value: toml::Value) -> mlua::Result<Value> {
    use toml::Value as Setting;
    Ok(match value {
        Setting::String(text) => Value::String(lua.create_string(text)?),
        Setting::Integer(number) => number.into_lua(lua)?,
        Setting::Float(number) => Value::Number(number),
        Setting::Boolean(is) => Value::Boolean(is),
        Setting::Datetime(moment) => Value::String(lua.create_string(moment.to_string())?),
        Setting::Array(list) => {
            let table = lua.create_table_with_capacity(list.len(), 0)?;
            for value in list {
                table.push(settings(lua, value)?)?;
            }
            Value::Table(table)
        }
        Setting::Table(names) => {
            let table = lua.create_table_with_capacity(0, names.len())?;
            for (name, value) in names {
                table.set(name, settings(lua, value)?)?;
            }
            Value::Table(table)
        }
    })
}

fn collect(folder: &Path, files: &mut Vec<PathBuf>) -> std::io::Result<()> {
    for entry in std::fs::read_dir(folder)? {
        let entry = entry?;
        let path = entry.path();
        if entry.file_type()?.is_dir() {
            collect(&path, files)?;
        } else if path.extension().is_some_and(|extension| extension == "lua") {
            files.push(path);
        }
    }
    Ok(())
}
