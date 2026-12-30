// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the official client says each NPC buys and sells, as its Cyclopedia
//! shows it. Our shops are checked against it.

use crate::{
    items::ItemsError,
    protobuf::{Fields, Malformed},
};

/// A good of an NPC. A price of zero is a deal that is not made.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Sale {
    pub type_id: u16,
    pub npc: String,
    /// What players pay, and what they get.
    pub price: u32,
    pub offer: u32,
}

/// All the goods in an appearances file.
pub fn read(file: &[u8]) -> Result<Vec<Sale>, ItemsError> {
    const OBJECT: u64 = 1;
    const FLAGS: u64 = 3;
    const SALE: u64 = 40;
    let mut sales = Vec::new();
    for field in Fields::new(file) {
        let (OBJECT, object) = field? else {
            continue;
        };
        let (mut id, mut flags) = (0, None);
        for field in object.message()? {
            match field? {
                (1, value) => id = value.number()?,
                (FLAGS, value) => flags = Some(value.message()?),
                _ => {}
            }
        }
        let type_id = u16::try_from(id).map_err(|_| ItemsError::IdOutOfRange(id))?;
        for flag in flags.into_iter().flatten() {
            if let (SALE, sale) = flag? {
                sales.push(read_sale(type_id, sale.message()?)?);
            }
        }
    }
    Ok(sales)
}

fn read_sale(type_id: u16, fields: Fields<'_>) -> Result<Sale, ItemsError> {
    let mut sale = Sale {
        type_id,
        npc: String::new(),
        price: 0,
        offer: 0,
    };
    let price = |number| u32::try_from(number).map_err(|_| Malformed);
    for field in fields {
        match field? {
            (1, value) => sale.npc = String::from_utf8_lossy(value.bytes()?).into_owned(),
            (3, value) => sale.price = price(value.number()?)?,
            (4, value) => sale.offer = price(value.number()?)?,
            _ => {}
        }
    }
    Ok(sale)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_good_is_read_from_its_item() {
        let mut sale = vec![0x0A, 3];
        sale.extend(b"Sam");
        sale.extend([0x18, 50, 0x20, 8]);
        let mut flags = vec![0xC2, 0x02, u8::try_from(sale.len()).unwrap_or(0)];
        flags.extend(sale);
        let mut object = vec![0x08, 100, 0x1A, u8::try_from(flags.len()).unwrap_or(0)];
        object.extend(flags);
        let mut file = vec![0x0A, u8::try_from(object.len()).unwrap_or(0)];
        file.extend(object);
        let sold = Sale {
            type_id: 100,
            npc: "Sam".into(),
            price: 50,
            offer: 8,
        };
        assert_eq!(read(&file).ok(), Some(vec![sold]));
        file.pop();
        assert!(read(&file).is_err());
    }
}
