// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the tags of the smaller XML files say.

use std::{collections::HashMap, str::FromStr};

use quick_xml::{
    Reader, XmlVersion,
    events::{BytesStart, Event},
};
use thiserror::Error;

#[derive(Debug, Error)]
#[error("invalid list at byte {position}: {reason}")]
pub struct ListError {
    position: u64,
    reason: String,
}

pub(crate) type Values = HashMap<String, String>;

/// Shows every tag with one of these names, in the order of the text.
pub(crate) fn visit(
    text: &str,
    names: &[&str],
    mut show: impl FnMut(&str, &Values) -> Result<(), String>,
) -> Result<(), ListError> {
    let mut reader = Reader::from_str(text);
    loop {
        let event = reader.read_event().map_err(|error| ListError {
            position: reader.error_position(),
            reason: error.to_string(),
        })?;
        let tag = match &event {
            Event::Eof => return Ok(()),
            Event::Start(tag) | Event::Empty(tag) => tag,
            _ => continue,
        };
        let name = tag.name();
        let Some(name) = names.iter().find(|&&known| name.as_ref() == known) else {
            continue;
        };
        values(tag)
            .and_then(|values| show(name, &values))
            .map_err(|reason| ListError {
                position: reader.buffer_position(),
                reason,
            })?;
    }
}

/// A misspelled name would otherwise change nothing without a word.
pub(crate) fn only(values: &Values, known: &[&str]) -> Result<(), String> {
    match values.keys().find(|key| !known.contains(&key.as_str())) {
        Some(key) => Err(format!("nothing is known about {key:?}")),
        None => Ok(()),
    }
}

pub(crate) fn values(tag: &BytesStart<'_>) -> Result<Values, String> {
    let values = tag.attributes().map(|attribute| {
        let attribute = attribute.map_err(|error| error.to_string())?;
        let value = attribute.normalized_value(XmlVersion::Implicit1_0);
        let value = value.map_err(|error| error.to_string())?;
        let name = attribute.key.as_ref().to_lowercase();
        Ok((name, value.into_owned()))
    });
    values.collect()
}

pub(crate) fn text<'a>(values: &'a Values, key: &str) -> Result<&'a str, String> {
    let text = values.get(key).ok_or_else(|| format!("{key} is missing"))?;
    Ok(text.trim())
}

pub(crate) fn number<T: FromStr>(values: &Values, key: &str) -> Result<T, String> {
    let text = text(values, key)?;
    text.parse().map_err(|_| format!("invalid {key}: {text:?}"))
}
