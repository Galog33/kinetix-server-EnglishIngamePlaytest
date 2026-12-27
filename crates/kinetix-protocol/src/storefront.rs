// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The store window: its pages, what is asked to buy something, and the
//! history of what was bought.

use kinetix_core::Coins;

use crate::wire::{Reader, WireError, Writer};

/// What a player does in the store.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum StoreRequest {
    Open,
    Show {
        target: StoreTarget,
        /// How the player had the products sorted; zero for as they come.
        sorting: u8,
    },
    Buy {
        offer: u32,
        with_tokens: bool,
        answer: StoreAnswer,
    },
    Describe(u32),
    /// Reads a page of what was bought, from zero, with some lines.
    History {
        page: u32,
        lines: u8,
    },
    /// What a line of the history is about.
    Examine(u32),
    Give {
        to: String,
        coins: u32,
    },
    NameHireling {
        name: String,
        offer: u32,
        hireling: u32,
    },
    /// Something that the client only counts.
    Watched,
}

/// What a page is asked for by.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum StoreTarget {
    Home,
    /// Pages and products the client knows by numbers of its own.
    KnownPage(u8),
    KnownOffer(u8),
    Page {
        name: String,
        group: String,
    },
    Offer(u32),
    Search(String),
}

/// What was written in the window of an offer that asks for something.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum StoreAnswer {
    /// Nothing was asked yet.
    None,
    Name(String),
    World(String),
    Hireling {
        name: String,
        is_male: bool,
    },
    Character(String),
}

impl StoreRequest {
    pub(crate) const OPCODES: [u8; 10] =
        [0xC9, 0xE8, 0xE9, 0xEC, 0xEF, 0xFA, 0xFB, 0xFC, 0xFD, 0xFE];

    pub(crate) fn read(opcode: u8, reader: &mut Reader<'_>) -> Result<Self, WireError> {
        Ok(match opcode {
            0xC9 => Self::Examine(reader.u32()?),
            0xE8 => Self::Describe(reader.u32()?),
            0xEC => Self::NameHireling {
                name: reader.text()?,
                offer: reader.u32()?,
                hireling: reader.u32()?,
            },
            0xEF => Self::Give {
                to: reader.text()?,
                coins: reader.u32()?,
            },
            0xFA => Self::Open,
            0xFB => {
                let target = StoreTarget::read(reader)?;
                let sorting = reader.u8()?;
                // Where it was clicked, which changes nothing.
                reader.u8()?;
                Self::Show { target, sorting }
            }
            0xFC => Self::Buy {
                offer: reader.u32()?,
                with_tokens: reader.u8()? != 0,
                answer: StoreAnswer::read(reader)?,
            },
            0xFD => Self::History {
                page: 0,
                lines: reader.u8()?,
            },
            0xFE => Self::History {
                page: reader.u32()?,
                lines: reader.u8()?,
            },
            _ => Self::Watched,
        })
    }
}

impl StoreTarget {
    fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        Ok(match reader.u8()? {
            1 => Self::KnownPage(reader.u8()?),
            2 => Self::Page {
                name: reader.text()?,
                group: reader.text()?,
            },
            3 => Self::KnownOffer(reader.u8()?),
            4 => Self::Offer(reader.u32()?),
            5 => Self::Search(reader.text()?),
            _ => Self::Home,
        })
    }
}

impl StoreAnswer {
    fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        Ok(match reader.u8()? {
            1 => Self::Name(reader.text()?),
            2 => Self::World(reader.text()?),
            3 => Self::Hireling {
                name: reader.text()?,
                is_male: reader.u8()? == 1,
            },
            4 => Self::Character(reader.text()?),
            _ => Self::None,
        })
    }
}

/// A page of the list on the left.
#[derive(Clone, Copy, Debug, Default)]
pub struct StoreSection<'a> {
    pub name: &'a str,
    pub icon: &'a str,
    /// The one it is under; empty for none.
    pub inside: &'a str,
    pub mark: u8,
}

pub fn store_sections(writer: &mut Writer, pages: &[StoreSection<'_>]) {
    writer
        .u8(0xFB)
        .u16(u16::try_from(pages.len()).unwrap_or(u16::MAX));
    for page in pages.iter().take(u16::MAX.into()) {
        writer.text(page.name).u8(page.mark);
        writer.u8(1).text(page.icon).text(page.inside);
    }
}

/// Coins there are. The client shows them as being counted until it gets them.
pub fn store_coins(writer: &mut Writer, coins: Coins) {
    let all = coins.regular.saturating_add(coins.transferable);
    writer.u8(0xF2).u8(0);
    writer.u8(0xF2).u8(1);
    writer.u8(0xDF).u8(1).u32(all);
    writer.u32(coins.transferable).u32(coins.reserved);
}

/// How a product looks.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StoreLook<'a> {
    Picture(&'a str),
    /// By the number of its look.
    Mount(u16),
    Outfit {
        look: u16,
        colors: [u8; 4],
    },
    Item(u16),
    Hireling {
        is_male: bool,
        male: u16,
        female: u16,
        colors: [u8; 4],
    },
}

impl StoreLook<'_> {
    fn write(self, writer: &mut Writer) {
        let paint = |writer: &mut Writer, colors: [u8; 4]| {
            for color in colors {
                writer.u8(color);
            }
        };
        match self {
            Self::Picture(name) => {
                writer.u8(0).text(name);
            }
            Self::Mount(look) => {
                writer.u8(1).u16(look);
            }
            Self::Outfit { look, colors } => {
                writer.u8(2).u16(look);
                paint(writer, colors);
            }
            Self::Item(type_id) => {
                writer.u8(3).u16(type_id);
            }
            Self::Hireling {
                is_male,
                male,
                female,
                colors,
            } => {
                writer.u8(4).u8(if is_male { 1 } else { 2 });
                writer.u16(male).u16(female);
                paint(writer, colors);
            }
        }
    }

    fn can_be_tried(self) -> bool {
        matches!(self, Self::Mount(_) | Self::Outfit { .. })
    }
}

/// How much of a product is bought at once, and for how much.
#[derive(Clone, Copy, Debug, Default)]
pub struct StoreAmount {
    pub offer: u32,
    pub count: u16,
    pub price: u32,
    /// Which of the reasons of the page keeps the player from buying it.
    pub refusal: Option<u16>,
    /// What stands out: 1 new and 3 for some time only.
    pub mark: u8,
    /// Until when it is on sale and what it costs after that.
    pub sale: Option<(u32, u32)>,
    pub takes_tokens: bool,
}

#[derive(Clone, Debug)]
pub struct StoreProduct<'a> {
    pub name: &'a str,
    pub amounts: Vec<StoreAmount>,
    pub look: StoreLook<'a>,
    pub group: &'a str,
    /// How many times it was bought.
    pub popularity: u16,
    pub new_until: u32,
    /// Whether the client asks for something before it is paid.
    pub asks: bool,
    pub contents: Vec<(&'a str, StoreLook<'a>)>,
}

/// A picture on the first page, and the offer it opens.
#[derive(Clone, Copy, Debug)]
pub struct StoreBanner<'a> {
    pub image: &'a str,
    pub offer: u32,
}

/// What comes after the products.
#[derive(Clone, Debug)]
pub enum StoreEnd<'a> {
    Nothing,
    /// The pictures of the first page and for how many seconds each stays.
    Banners(Vec<StoreBanner<'a>>, u8),
    /// Whether more was found than fits.
    Search {
        has_more: bool,
    },
}

#[derive(Clone, Debug)]
pub struct StoreShelf<'a> {
    pub title: &'a str,
    /// The offer to be marked; zero for none.
    pub marked: u32,
    pub sorting: u8,
    pub groups: Vec<&'a str>,
    pub group: &'a str,
    /// Why some things cannot be bought.
    pub refusals: Vec<String>,
    pub products: Vec<StoreProduct<'a>>,
    pub end: StoreEnd<'a>,
}

fn few(count: usize) -> u8 {
    u8::try_from(count).unwrap_or(u8::MAX)
}

fn many(count: usize) -> u16 {
    u16::try_from(count).unwrap_or(u16::MAX)
}

pub fn store_shelf(writer: &mut Writer, shelf: &StoreShelf<'_>) {
    writer.u8(0xFC).text(shelf.title);
    writer.u32(shelf.marked).u8(shelf.sorting);
    writer.u8(few(shelf.groups.len()));
    for group in shelf.groups.iter().take(u8::MAX.into()) {
        writer.text(group);
    }
    writer.text(shelf.group);
    writer.u16(many(shelf.refusals.len()));
    for refusal in shelf.refusals.iter().take(u16::MAX.into()) {
        writer.text(refusal);
    }
    writer.u16(many(shelf.products.len()));
    for product in shelf.products.iter().take(u16::MAX.into()) {
        write_product(writer, product);
    }
    match &shelf.end {
        StoreEnd::Nothing => {}
        StoreEnd::Search { has_more } => {
            writer.bool(*has_more);
        }
        StoreEnd::Banners(banners, seconds) => {
            writer.u8(few(banners.len()));
            for banner in banners.iter().take(u8::MAX.into()) {
                // It opens an offer, sorted as it comes, from a banner.
                writer.text(banner.image).u8(4).u32(banner.offer);
                writer.u8(0).u8(2);
            }
            writer.u8(*seconds);
        }
    }
}

fn write_product(writer: &mut Writer, product: &StoreProduct<'_>) {
    writer.text(product.name).u8(few(product.amounts.len()));
    for amount in product.amounts.iter().take(u8::MAX.into()) {
        writer.u32(amount.offer).u16(amount.count).u32(amount.price);
        // Transferable coins, which regular ones help to pay.
        writer.u8(1);
        writer.bool(amount.refusal.is_some());
        if let Some(refusal) = amount.refusal {
            writer.u8(1).u16(refusal);
        }
        match amount.sale {
            Some((until, usual)) => writer.u8(2).u32(until).u32(usual),
            None => writer.u8(amount.mark),
        };
        writer.bool(amount.takes_tokens);
    }
    product.look.write(writer);
    writer.bool(product.look.can_be_tried());
    writer.text(product.group).u16(product.popularity);
    writer.u32(product.new_until).bool(product.asks);
    writer.u16(many(product.contents.len()));
    for (name, look) in product.contents.iter().take(u16::MAX.into()) {
        writer.text(name);
        look.write(writer);
    }
}

pub fn store_description(writer: &mut Writer, offer: u32, text: &str) {
    writer.u8(0xEA).u32(offer).text(text);
}

/// Whether the button of the store shines for a sale or for something new.
pub fn store_button(writer: &mut Writer, sale: bool, new: bool) {
    writer.u8(0x19).bool(sale).bool(new);
}

/// The offer that the button of the store opens.
pub fn store_featured(writer: &mut Writer, offer: u32) {
    writer.u8(0xA8).u8(4).u32(offer).u8(0).u8(3);
}

/// What a message that something went wrong is about.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StoreTrouble {
    Purchase = 0,
    Network = 1,
    History = 2,
    Transfer = 3,
    Information = 4,
}

pub fn store_refusal(writer: &mut Writer, about: StoreTrouble, text: &str) {
    writer.u8(0xE0).u8(about as u8).text(text);
}

pub fn store_bought(writer: &mut Writer, text: &str) {
    writer.u8(0xFE).u8(0).text(text);
}

/// Another character of the account.
#[derive(Clone, Debug)]
pub struct StoreSibling<'a> {
    pub name: &'a str,
    pub world: &'a str,
    pub vocation: &'a str,
    pub level: u16,
}

/// What the client is asked before something is paid.
#[derive(Clone, Debug)]
pub enum StoreQuestion<'a> {
    Name,
    /// Where to go, with what has to be settled before: a red skull, a black
    /// one, a guild that it leads, a house and coins in the market.
    World([bool; 5]),
    Hireling,
    Character(Vec<StoreSibling<'a>>),
}

pub fn store_question(writer: &mut Writer, offer: u32, question: &StoreQuestion<'_>) {
    writer.u8(0xE1).u32(offer).u8(0);
    match question {
        StoreQuestion::Name => {
            writer.u8(1);
        }
        StoreQuestion::World(hindrances) => {
            // Not an express one, and no world to go to.
            writer.u8(2).u8(0).u8(0);
            for &has_it in hindrances {
                writer.bool(has_it);
            }
        }
        StoreQuestion::Hireling => {
            writer.u8(3);
        }
        StoreQuestion::Character(siblings) => {
            writer.u8(4).u8(few(siblings.len()));
            for sibling in siblings.iter().take(u8::MAX.into()) {
                writer.text(sibling.name).text(sibling.world);
                writer.text(sibling.vocation).u16(sibling.level);
            }
        }
    }
}

/// Asks for the new name of a hireling. Both numbers come back.
pub fn ask_hireling_name(writer: &mut Writer, offer: u32, hireling: u32) {
    writer.u8(0xDB).u32(offer).u32(hireling);
}

/// A line of what was bought.
#[derive(Clone, Copy, Debug, Default)]
pub struct StoreLine<'a> {
    pub number: u32,
    pub time: u32,
    pub mode: u8,
    pub amount: i32,
    pub currency: u8,
    pub description: &'a str,
    /// Whether there is more to tell about it.
    pub has_details: bool,
}

pub fn store_history(writer: &mut Writer, (page, pages): (u32, u32), lines: &[StoreLine<'_>]) {
    writer.u8(0xFD).u32(page).u32(pages).u8(few(lines.len()));
    for line in lines.iter().take(u8::MAX.into()) {
        writer.u32(line.number).u32(line.time).u8(line.mode);
        writer.u32(line.amount.cast_unsigned()).u8(line.currency);
        writer.text(line.description).bool(line.has_details);
    }
}

/// Coins sold or bought in the market.
#[derive(Clone, Debug)]
pub enum StoreTrade<'a> {
    Single {
        time: u32,
        description: &'a str,
        /// Negative if they were sold.
        coins: i32,
    },
    /// An offer that was sold little by little.
    InParts {
        /// How many are still in the market.
        standing: u32,
        /// How many were not sold yet, there or not.
        left: u32,
        sold: Vec<(u32, u32)>,
    },
}

pub fn store_trade(
    writer: &mut Writer,
    line: u32,
    (character, price): (&str, u64),
    trade: &StoreTrade<'_>,
) {
    let gold = |coins: i64| {
        let price = i64::try_from(price).unwrap_or(i64::MAX);
        coins.saturating_mul(price).cast_unsigned()
    };
    writer.u8(0xCB).u32(line);
    match trade {
        StoreTrade::Single {
            time,
            description,
            coins,
        } => {
            writer.u8(0).u32(*time).text(description).text(character);
            writer.u32(coins.cast_unsigned()).u64(price);
            writer.u64(gold(-i64::from(*coins)));
        }
        StoreTrade::InParts {
            standing,
            left,
            sold,
        } => {
            let all: u32 = sold.iter().map(|&(_, coins)| coins).sum();
            writer.u8(1).text(character);
            writer
                .u32(all.saturating_add(*left))
                .u32(all)
                .u32(*standing);
            writer.u64(price).u64(gold(all.into()));
            writer.u16(many(sold.len()));
            for &(time, coins) in sold.iter().take(u16::MAX.into()) {
                // ASSUMED(15.40): the words of each part.
                writer.u32(time).text(&format!("{coins} Tibia Coins sold"));
                // In gold.
                writer.u8(1).u64(gold(coins.into()));
            }
        }
    }
}

/// Cosmetic Tokens, which some products can be paid with.
pub fn cosmetic_tokens(writer: &mut Writer, amount: u32) {
    let most = i32::MAX.cast_unsigned();
    writer.u8(0xEE).u8(0x59).u32(amount.min(most));
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::ClientMessage;

    fn written(write: impl FnOnce(&mut Writer)) -> Vec<u8> {
        let mut writer = Writer::default();
        write(&mut writer);
        writer.into_bytes()
    }

    fn asked(bytes: &[u8]) -> Option<StoreRequest> {
        match ClientMessage::parse(bytes) {
            Ok(ClientMessage::Store(request)) => Some(request),
            _ => None,
        }
    }

    #[test]
    fn everything_asked_in_the_store_is_understood() {
        assert_eq!(asked(&[0xFA]), Some(StoreRequest::Open));
        let page = StoreRequest::Show {
            target: StoreTarget::Page {
                name: "Pa".into(),
                group: "G".into(),
            },
            sorting: 2,
        };
        let bytes = [0xFB, 2, 2, 0, b'P', b'a', 1, 0, b'G', 2, 1];
        assert_eq!(asked(&bytes), Some(page));
        let offer = StoreRequest::Show {
            target: StoreTarget::Offer(7),
            sorting: 0,
        };
        assert_eq!(asked(&[0xFB, 4, 7, 0, 0, 0, 0, 3]), Some(offer));
        let hire = StoreRequest::Buy {
            offer: 9,
            with_tokens: false,
            answer: StoreAnswer::Hireling {
                name: "Al".into(),
                is_male: true,
            },
        };
        let bytes = [0xFC, 9, 0, 0, 0, 0, 3, 2, 0, b'A', b'l', 1];
        assert_eq!(asked(&bytes), Some(hire));
        let plain = StoreRequest::Buy {
            offer: 9,
            with_tokens: true,
            answer: StoreAnswer::None,
        };
        assert_eq!(asked(&[0xFC, 9, 0, 0, 0, 1, 0]), Some(plain));
        let history = StoreRequest::History { page: 1, lines: 20 };
        assert_eq!(asked(&[0xFE, 1, 0, 0, 0, 20]), Some(history));
        assert_eq!(asked(&[0xE9, 2, 1]), Some(StoreRequest::Watched));
        // Cut short.
        assert_eq!(asked(&[0xFC, 9, 0]), None);
    }

    #[test]
    fn a_page_has_its_products_and_reasons() {
        let shelf = StoreShelf {
            title: "P",
            marked: 5,
            sorting: 1,
            groups: vec!["G"],
            group: "",
            refusals: vec!["No".into()],
            products: vec![StoreProduct {
                name: "A",
                amounts: vec![
                    StoreAmount {
                        offer: 5,
                        count: 2,
                        price: 30,
                        refusal: Some(0),
                        mark: 1,
                        ..StoreAmount::default()
                    },
                    StoreAmount {
                        offer: 6,
                        count: 4,
                        price: 40,
                        sale: Some((9, 50)),
                        takes_tokens: true,
                        ..StoreAmount::default()
                    },
                ],
                look: StoreLook::Mount(0x102),
                group: "G",
                popularity: 3,
                new_until: 8,
                asks: false,
                contents: vec![("B", StoreLook::Item(0x203))],
            }],
            end: StoreEnd::Search { has_more: false },
        };
        let expected = [
            0xFC, 1, 0, b'P', 5, 0, 0, 0, 1, 1, 1, 0, b'G', 0, 0, // the page
            1, 0, 2, 0, b'N', b'o', // reasons
            1, 0, 1, 0, b'A', 2, // products
            5, 0, 0, 0, 2, 0, 30, 0, 0, 0, 1, 1, 1, 0, 0, 1, 0, // refused and new
            6, 0, 0, 0, 4, 0, 40, 0, 0, 0, 1, 0, 2, 9, 0, 0, 0, 50, 0, 0, 0, 1, // on sale
            1, 2, 1, 1, 1, 0, b'G', 3, 0, 8, 0, 0, 0, 0, // looks
            1, 0, 1, 0, b'B', 3, 3, 2, // what is inside
            0,
        ];
        assert_eq!(written(|writer| store_shelf(writer, &shelf)), expected);
    }

    #[test]
    fn pages_coins_and_the_history_are_told() {
        let page = StoreSection {
            name: "A",
            icon: "i",
            inside: "B",
            mark: 1,
        };
        let expected = [0xFB, 1, 0, 1, 0, b'A', 1, 1, 1, 0, b'i', 1, 0, b'B'];
        assert_eq!(written(|writer| store_sections(writer, &[page])), expected);
        let coins = Coins {
            regular: 1,
            transferable: 2,
            reserved: 3,
        };
        let expected = [
            0xF2, 0, 0xF2, 1, 0xDF, 1, 3, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0,
        ];
        assert_eq!(written(|writer| store_coins(writer, coins)), expected);
        let line = StoreLine {
            number: 7,
            time: 8,
            amount: -2,
            currency: 1,
            description: "D",
            has_details: true,
            ..StoreLine::default()
        };
        let expected = [
            0xFD, 0, 0, 0, 0, 1, 0, 0, 0, 1, 7, 0, 0, 0, 8, 0, 0, 0, 0, 0xFE, 0xFF, 0xFF, 0xFF, 1,
            1, 0, b'D', 1,
        ];
        assert_eq!(
            written(|writer| store_history(writer, (0, 1), &[line])),
            expected
        );
    }

    #[test]
    fn coins_of_the_market_are_told_in_both_ways() {
        let single = StoreTrade::Single {
            time: 6,
            description: "T",
            coins: -2,
        };
        let expected = [
            0xCB, 4, 0, 0, 0, 0, 6, 0, 0, 0, 1, 0, b'T', 1, 0, b'M', 0xFE, 0xFF, 0xFF, 0xFF, 10, 0,
            0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 0,
        ];
        let bytes = written(|writer| store_trade(writer, 4, ("M", 10), &single));
        assert_eq!(bytes, expected);
        let parts = StoreTrade::InParts {
            standing: 1,
            left: 1,
            sold: vec![(6, 2)],
        };
        let bytes = written(|writer| store_trade(writer, 4, ("M", 10), &parts));
        let start = [
            0xCB, 4, 0, 0, 0, 1, 1, 0, b'M', 3, 0, 0, 0, 2, 0, 0, 0, 1, 0, 0, 0,
        ];
        assert_eq!(bytes[..start.len()], start);
        let end = [1, 20, 0, 0, 0, 0, 0, 0, 0];
        assert_eq!(bytes[bytes.len() - end.len()..], end);
    }

    #[test]
    fn questions_say_what_is_known() {
        let world = StoreQuestion::World([false, true, false, false, true]);
        let expected = [0xE1, 9, 0, 0, 0, 0, 2, 0, 0, 0, 1, 0, 0, 1];
        assert_eq!(
            written(|writer| store_question(writer, 9, &world)),
            expected
        );
        let expected = [0xE1, 9, 0, 0, 0, 0, 3];
        let hireling = StoreQuestion::Hireling;
        assert_eq!(
            written(|writer| store_question(writer, 9, &hireling)),
            expected
        );
    }
}
