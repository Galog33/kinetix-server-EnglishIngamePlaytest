// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window that puts a character on sale.

use kinetix_core::Outfit;

use crate::{
    Ware,
    profile::dress,
    wire::{Reader, WireError, Writer},
};

/// How a player wants to sell its character.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct BazaarSetup {
    pub start_bid: u32,
    /// Unix time.
    pub end_at: u32,
    /// Shown in front: type and tier.
    pub items: Vec<(u16, u8)>,
    pub store_items: Vec<u16>,
    /// The number of each argument the server offered.
    pub arguments: Vec<u16>,
}

/// The rest of a setup, whose items only have a tier where their type may have
/// one. Who knows the types can read it.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RawSetup(Vec<u8>);

impl RawSetup {
    /// # Errors
    /// Fails if it is not whole or something is left.
    pub fn read(&self, has_tier: impl Fn(u16) -> bool) -> Result<BazaarSetup, WireError> {
        let mut reader = Reader::new(&self.0);
        let start_bid = reader.u32()?;
        let end_at = reader.u32()?;
        let items = read_items(&mut reader, &has_tier)?;
        let store_items = read_items(&mut reader, &has_tier)?;
        let arguments = (0..reader.u8()?).map(|_| reader.u16());
        let arguments = arguments.collect::<Result<_, _>>()?;
        if !reader.rest().is_empty() {
            return Err(WireError::InvalidValue);
        }
        Ok(BazaarSetup {
            start_bid,
            end_at,
            items,
            store_items: store_items
                .into_iter()
                .map(|(type_id, _)| type_id)
                .collect(),
            arguments,
        })
    }
}

fn read_items(
    reader: &mut Reader<'_>,
    has_tier: &impl Fn(u16) -> bool,
) -> Result<Vec<(u16, u8)>, WireError> {
    let read = (0..reader.u8()?).map(|_| {
        let type_id = reader.u16()?;
        let tier = if has_tier(type_id) { reader.u8()? } else { 0 };
        Ok((type_id, tier))
    });
    read.collect()
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum BazaarRequest {
    /// What has to be so for the character to be sold.
    AskConditions,
    /// What it can be announced with.
    AskGoods,
    Check(RawSetup),
    Confirm(RawSetup),
}

impl BazaarRequest {
    pub(crate) fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        let action = reader.u8()?;
        let setup = || RawSetup(reader.rest().into());
        Ok(match action {
            0 => Self::AskConditions,
            1 => Self::AskGoods,
            2 => Self::Check(setup()),
            3 => Self::Confirm(setup()),
            _ => return Err(WireError::InvalidValue),
        })
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct BazaarView<'a> {
    pub name: &'a str,
    pub level: u16,
    pub vocation: u8,
    pub outfit: Outfit,
    pub world_type: u8,
    /// Unix times between which it may end.
    pub ends: [u32; 2],
    pub minimum_bid: u16,
    pub conditions: &'a [(String, bool)],
}

fn begin(writer: &mut Writer, part: u8) {
    writer.u8(0x80).u8(part);
}

pub fn bazaar(writer: &mut Writer, view: &BazaarView<'_>) {
    begin(writer, 0);
    writer.text(view.name).u16(view.level).u8(view.vocation);
    dress(writer, view.outfit);
    writer.u8(view.world_type);
    for end in view.ends {
        writer.u32(end);
    }
    writer.u16(view.minimum_bid);
    let count = u8::try_from(view.conditions.len()).unwrap_or(u8::MAX);
    writer.u8(count);
    for (text, is_met) in view.conditions.iter().take(count.into()) {
        writer.text(text).bool(*is_met);
    }
}

/// The items a character has, or those of the store.
pub fn bazaar_items(writer: &mut Writer, of_store: bool, items: &[(Ware, u32)]) {
    begin(writer, if of_store { 2 } else { 1 });
    let count = u16::try_from(items.len()).unwrap_or(u16::MAX);
    writer.u16(count);
    for (ware, amount) in items.iter().take(count.into()) {
        writer.u16(ware.type_id);
        if let Some(tier) = ware.tier {
            writer.u8(tier);
        }
        writer.u32(*amount);
    }
}

/// Arguments of one kind, each with its number.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ArgumentGroup<'a> {
    pub category: u8,
    pub name: &'a str,
    pub arguments: Vec<(u16, &'a str)>,
}

pub fn bazaar_arguments(writer: &mut Writer, groups: &[ArgumentGroup<'_>]) {
    begin(writer, 3);
    let count = u8::try_from(groups.len()).unwrap_or(u8::MAX);
    writer.u8(count);
    for group in groups.iter().take(count.into()) {
        let lines = u16::try_from(group.arguments.len()).unwrap_or(u16::MAX);
        writer.u8(group.category).text(group.name).u16(lines);
        for (number, text) in group.arguments.iter().take(lines.into()) {
            writer.u16(*number).text(text);
        }
    }
}

/// What it costs, and why it cannot be done if there is anything.
pub fn bazaar_checked(writer: &mut Writer, fee: u16, problems: &[String]) {
    begin(writer, 4);
    let count = u8::try_from(problems.len()).unwrap_or(u8::MAX);
    writer.u16(fee).u8(count);
    for problem in problems.iter().take(count.into()) {
        writer.text(problem);
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    fn bytes(write: impl FnOnce(&mut Writer)) -> Vec<u8> {
        let mut writer = Writer::default();
        write(&mut writer);
        writer.into_bytes()
    }

    #[test]
    fn a_setup_is_read_with_the_tiers_that_are_there() {
        let sent = [
            3, 57, 0, 0, 0, 1, 0, 0, 0, // Confirm, price and end.
            2, 10, 0, 4, 11, 0, // Only the first one has a tier.
            1, 12, 0, // Of the store.
            1, 2, 1,
        ];
        let read = |bytes: &[u8]| BazaarRequest::read(&mut Reader::new(bytes));
        let Ok(BazaarRequest::Confirm(raw)) = read(&sent) else {
            unreachable!("another request");
        };
        let expected = BazaarSetup {
            start_bid: 57,
            end_at: 1,
            items: vec![(10, 4), (11, 0)],
            store_items: vec![12],
            arguments: vec![0x0102],
        };
        assert_eq!(raw.read(|type_id| type_id == 10).unwrap(), expected);
        assert!(raw.read(|_| true).is_err());
        assert!(raw.read(|_| false).is_err());
        for length in 1..sent.len() {
            if let Ok(BazaarRequest::Confirm(raw)) = read(&sent[..length]) {
                assert!(raw.read(|type_id| type_id == 10).is_err(), "{length}");
            }
        }
        assert_eq!(read(&[0]).unwrap(), BazaarRequest::AskConditions);
        assert_eq!(read(&[1]).unwrap(), BazaarRequest::AskGoods);
        assert!(read(&[4]).is_err());
        assert!(read(&[]).is_err());
    }

    #[test]
    fn windows_have_the_layout_of_the_client() {
        let view = BazaarView {
            name: "Ana",
            level: 300,
            vocation: 3,
            outfit: Outfit {
                look: 128,
                colors: [1, 2, 3, 4],
                addons: 3,
                ..Outfit::default()
            },
            world_type: 0,
            ends: [5, 6],
            minimum_bid: 57,
            conditions: &[("a".into(), true), ("b".into(), false)],
        };
        let expected = [
            0x80, 0, 3, 0, b'A', b'n', b'a', 44, 1, 3, 128, 0, 1, 2, 3, 4, 3, 0, 5, 0, 0, 0, 6, 0,
            0, 0, 57, 0, 2, 1, 0, b'a', 1, 1, 0, b'b', 0,
        ];
        assert_eq!(bytes(|writer| bazaar(writer, &view)), expected);
        let ware = |type_id, tier| Ware { type_id, tier };
        let items = [(ware(10, Some(2)), 1), (ware(11, None), 300)];
        assert_eq!(
            bytes(|writer| bazaar_items(writer, false, &items)),
            [0x80, 1, 2, 0, 10, 0, 2, 1, 0, 0, 0, 11, 0, 44, 1, 0, 0]
        );
        let group = ArgumentGroup {
            category: 1,
            name: "G",
            arguments: vec![(0x0100, "x")],
        };
        assert_eq!(
            bytes(|writer| bazaar_arguments(writer, &[group])),
            [0x80, 3, 1, 1, 1, 0, b'G', 1, 0, 0, 1, 1, 0, b'x']
        );
        assert_eq!(
            bytes(|writer| bazaar_checked(writer, 50, &["no".into()])),
            [0x80, 4, 50, 0, 1, 2, 0, b'n', b'o']
        );
    }
}
