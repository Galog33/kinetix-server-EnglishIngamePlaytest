// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the tags of the smaller XML files say.

use std::{collections::HashMap, str::FromStr};

use quick_xml::{XmlVersion, events::BytesStart};

pub(crate) type Values = HashMap<String, String>;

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
