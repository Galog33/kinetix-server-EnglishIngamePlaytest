// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window about characters on sale, which only OTClient has. How its texts
//! are written is told in `window.rs`. Putting one on sale is done in a window
//! of the official client, in `bazaar.rs`.

use kinetix_core::{Range, SaleEnding, SaleFilter, SaleOrder, SaleSection};

use crate::{
    window::{Fields, WindowAnswer, window_answer},
    wire::Writer,
};

/// The number under which these texts travel.
pub(crate) const SALES: u8 = 234;

/// What the window asks for.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum SaleRequest {
    /// Who is on sale now.
    List {
        page: u32,
        filter: SaleFilter,
    },
    /// Sales that ended not long ago. What someone has is not looked for.
    History {
        page: u32,
        ending: Option<SaleEnding>,
        filter: SaleFilter,
    },
    /// What the account sells, bid for and watches.
    Mine(u32),
    Bids(u32),
    Watched(u32),
    /// One of them, as it is now.
    Auction(u32),
    /// What the character of one of them has, a page of a section at a time.
    Details {
        auction: u32,
        section: SaleSection,
        page: u32,
        search: Box<str>,
    },
    /// The numbers of all that are watched.
    Stars,
    Bid {
        auction: u32,
        limit: u32,
    },
    Withdraw(u32),
    Watch {
        auction: u32,
        watches: bool,
    },
}

impl SaleRequest {
    /// Nothing, if it is not written as the window does.
    pub(crate) fn read(text: &str) -> Option<Self> {
        let (verb, mut fields) = Fields::of(text)?;
        let fields = &mut fields;
        let request = match verb {
            "list" => Self::List {
                page: fields.number()?,
                filter: read_filter(fields)?,
            },
            "history" => Self::History {
                page: fields.number()?,
                ending: read_ending(fields)?,
                filter: read_filter(fields).filter(|filter| !filter.by_item)?,
            },
            "mine" => Self::Mine(fields.number()?),
            "bids" => Self::Bids(fields.number()?),
            "watched" => Self::Watched(fields.number()?),
            "auction" => Self::Auction(fields.number()?),
            "details" => Self::Details {
                auction: fields.number()?,
                section: SaleSection::named(fields.word()?)?,
                page: fields.number()?,
                search: fields.text()?,
            },
            "stars" => Self::Stars,
            "bid" => Self::Bid {
                auction: fields.number()?,
                limit: fields.number()?,
            },
            "withdraw" => Self::Withdraw(fields.number()?),
            "watch" => Self::Watch {
                auction: fields.number()?,
                watches: fields.flag()?,
            },
            _ => return None,
        };
        fields.end().then_some(request)
    }

    /// The word the window asked with, by which it knows the answer.
    #[must_use]
    pub const fn verb(&self) -> &'static str {
        match self {
            Self::List { .. } => "list",
            Self::History { .. } => "history",
            Self::Mine(_) => "mine",
            Self::Bids(_) => "bids",
            Self::Watched(_) => "watched",
            Self::Auction(_) => "auction",
            Self::Details { .. } => "details",
            Self::Stars => "stars",
            Self::Bid { .. } => "bid",
            Self::Withdraw(_) => "withdraw",
            Self::Watch { .. } => "watch",
        }
    }
}

/// Any of them is nothing.
fn read_ending(fields: &mut Fields<'_>) -> Option<Option<SaleEnding>> {
    Some(match fields.word()? {
        "any" => None,
        "sold" => Some(SaleEnding::Sold),
        "unsold" => Some(SaleEnding::Unsold),
        "processing" => Some(SaleEnding::Processing),
        "cancelled" => Some(SaleEnding::Cancelled),
        _ => return None,
    })
}

fn read_filter(fields: &mut Fields<'_>) -> Option<SaleFilter> {
    /// In the place of a vocation or a skill, for any.
    const ANY: u8 = 255;
    const SKILLS: u8 = 8;
    fn range(fields: &mut Fields<'_>) -> Option<Range> {
        Some([fields.number()?, fields.number()?])
    }
    Some(SaleFilter {
        order: match fields.word()? {
            "end" => SaleOrder::End,
            "start" => SaleOrder::Start,
            "price" => SaleOrder::Price,
            "level" => SaleOrder::Level,
            "name" => SaleOrder::Name,
            _ => return None,
        },
        is_descending: fields.flag()?,
        vocation: Some(fields.number()?).filter(|&vocation| vocation != ANY),
        level: range(fields)?,
        price: range(fields)?,
        skill: match (fields.number()?, range(fields)?) {
            (ANY, _) => None,
            (skill, range) if skill < SKILLS => Some((skill, range)),
            _ => return None,
        },
        magic: range(fields)?,
        charm_points: range(fields)?,
        boss_points: range(fields)?,
        by_item: fields.flag()?,
        search: fields.text()?,
    })
}

pub fn sale_answer(writer: &mut Writer, answer: &WindowAnswer) {
    window_answer(writer, SALES, answer);
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ClientMessage, ExtendedRequest};

    fn asked(text: &str) -> Option<SaleRequest> {
        let length = u16::try_from(text.len()).unwrap().to_le_bytes();
        let bytes = [&[0x32, 234], &length[..], text.as_bytes()].concat();
        match ClientMessage::parse(&bytes).unwrap() {
            ClientMessage::Extended(ExtendedRequest::Sale(request)) => Some(*request),
            ClientMessage::Extended(ExtendedRequest::Unknown(234)) => None,
            other => panic!("{other:?}"),
        }
    }

    const LIST: &str =
        "list\t2\tlevel\t1\t4\t100\t200\t0\t5000\t3\t90\t0\t0\t10\t1\t2\t3\t4\t1\tgolden legs";

    const HISTORY: &str =
        "history\t1\tsold\tend\t1\t255\t0\t0\t0\t0\t255\t0\t0\t0\t0\t0\t0\t0\t0\t0\tfox";

    #[test]
    fn everything_the_window_asks_for_is_understood() {
        for text in [
            LIST,
            HISTORY,
            "mine\t1",
            "bids\t0",
            "watched\t0",
            "auction\t7",
            "details\t7\tstore-items\t2\tgolden legs",
            "stars",
            "bid\t7\t4294967295",
            "withdraw\t7",
            "watch\t7\t1",
        ] {
            let request = asked(text).unwrap_or_else(|| panic!("{text}"));
            assert_eq!(text.split('\t').next(), Some(request.verb()));
            // Neither with a field more, nor with one less.
            assert_eq!(asked(&format!("{text}\t")), None, "{text}");
            if let Some((less, _)) = text.rsplit_once('\t') {
                assert_eq!(asked(less), None, "{text}");
            }
        }
    }

    #[test]
    fn a_filter_is_read_in_its_order() {
        let filter = SaleFilter {
            order: SaleOrder::Level,
            is_descending: true,
            vocation: Some(4),
            level: [100, 200],
            price: [0, 5000],
            skill: Some((3, [90, 0])),
            magic: [0, 10],
            charm_points: [1, 2],
            boss_points: [3, 4],
            by_item: true,
            search: "golden legs".into(),
        };
        assert_eq!(asked(LIST), Some(SaleRequest::List { page: 2, filter }));
        let any = "list\t0\tend\t0\t255\t0\t0\t0\t0\t255\t0\t0\t0\t0\t0\t0\t0\t0\t0\t";
        let filter = SaleFilter::default();
        assert_eq!(asked(any), Some(SaleRequest::List { page: 0, filter }));
    }

    #[test]
    fn what_became_of_a_sale_is_asked_for() {
        let filter = SaleFilter {
            is_descending: true,
            search: "fox".into(),
            ..SaleFilter::default()
        };
        for (word, ending) in [
            ("any", None),
            ("sold", Some(SaleEnding::Sold)),
            ("unsold", Some(SaleEnding::Unsold)),
            ("processing", Some(SaleEnding::Processing)),
            ("cancelled", Some(SaleEnding::Cancelled)),
        ] {
            let filter = filter.clone();
            let page = 1;
            let wanted = SaleRequest::History {
                page,
                ending,
                filter,
            };
            assert_eq!(asked(&HISTORY.replace("sold", word)), Some(wanted));
        }
        assert_eq!(asked(&HISTORY.replace("sold", "lost")), None);
        assert_eq!(asked(&HISTORY.replace("\t0\tfox", "\t1\tfox")), None);
    }

    #[test]
    fn what_makes_no_sense_is_refused() {
        for wrong in [
            "",
            "sell\t1",
            "bid\t7\t-1",
            "bid\t7\t4294967296",
            "bid\t7\t57.5",
            "bid\t7\t",
            "watch\t7\t2",
            "details\t7\tsecrets\t0\t",
            "details\t7\titems\t-1\t",
        ] {
            assert_eq!(asked(wrong), None, "{wrong:?}");
        }
        for (from, to) in [("\tlevel\t", "\tage\t"), ("5000\t3\t", "5000\t8\t")] {
            assert_eq!(asked(&LIST.replacen(from, to, 1)), None, "{to:?}");
        }
    }
}
