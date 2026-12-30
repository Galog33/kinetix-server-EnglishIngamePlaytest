// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

use crate::Outfit;

/// A character on sale, or who was, as everyone may see it.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Sale {
    pub auction: u32,
    pub name: Box<str>,
    pub experience: u64,
    pub vocation: u8,
    pub sex: u8,
    pub outfit: Outfit,
    /// As the website numbers it: 0 waits to begin, 1 runs, 2 waits for the
    /// winner to pay, 3 is over, 4 was given up and 5 annulled.
    pub state: u8,
    pub seller: u32,
    pub start_bid: u32,
    pub lead: SaleLead,
    /// Unix times. The last one is zero if nobody has to pay.
    pub start_at: u64,
    pub end_at: u64,
    pub payment_due_at: u64,
    /// What it is announced with, in order.
    pub highlights: Vec<SaleHighlight>,
}

/// Who wins and for how much. Zeros if nobody bid.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct SaleLead {
    pub account: u32,
    pub price: u32,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum SaleHighlight {
    Item { type_id: u16, tier: u8, amount: u32 },
    StoreItem { type_id: u16, amount: u32 },
    Text { category: u8, text: Box<str> },
}

/// What can be looked for in who is on sale, besides what is shown.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct SaleTraits {
    /// Magic, fist, club, sword, axe, distance, shielding and fishing.
    pub skills: [u16; 8],
    pub charm_points: u32,
    pub boss_points: u32,
    /// The types of all it has, in order and without repeating.
    pub items: Box<[u16]>,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum SaleOrder {
    #[default]
    End,
    Start,
    Price,
    Level,
    Name,
}

/// What became of a sale that is over.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SaleEnding {
    Sold,
    /// Nobody bid.
    Unsold,
    /// The winner has to pay yet, or it is about to be closed.
    Processing,
    /// Given up or annulled.
    Cancelled,
}

/// From the first to the last, both included. A zero is no limit.
pub type Range = [u32; 2];

/// Which of the characters on sale are listed, and how.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct SaleFilter {
    pub order: SaleOrder,
    pub is_descending: bool,
    /// Without its promotion.
    pub vocation: Option<u8>,
    pub level: Range,
    pub price: Range,
    /// Its number in `SaleTraits::skills`.
    pub skill: Option<(u8, Range)>,
    pub magic: Range,
    pub charm_points: Range,
    pub boss_points: Range,
    /// Whether the text is of an item, and not of the character.
    pub by_item: bool,
    pub search: Box<str>,
}

/// What the details of a character on sale are divided into.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SaleSection {
    General,
    Items,
    StoreItems,
    Outfits,
    Mounts,
    Familiars,
    Blessings,
    Imbuements,
    Charms,
    Bestiary,
    Animus,
    Bosstiary,
    Gems,
    Proficiency,
    Map,
    Quests,
    Titles,
    Achievements,
    Hirelings,
}

impl SaleSection {
    /// In the order they are declared, which is where each one is kept.
    pub const ALL: [Self; 19] = [
        Self::General,
        Self::Items,
        Self::StoreItems,
        Self::Outfits,
        Self::Mounts,
        Self::Familiars,
        Self::Blessings,
        Self::Imbuements,
        Self::Charms,
        Self::Bestiary,
        Self::Animus,
        Self::Bosstiary,
        Self::Gems,
        Self::Proficiency,
        Self::Map,
        Self::Quests,
        Self::Titles,
        Self::Achievements,
        Self::Hirelings,
    ];

    /// How the window calls it.
    #[must_use]
    pub const fn word(self) -> &'static str {
        match self {
            Self::General => "general",
            Self::Items => "items",
            Self::StoreItems => "store-items",
            Self::Outfits => "outfits",
            Self::Mounts => "mounts",
            Self::Familiars => "familiars",
            Self::Blessings => "blessings",
            Self::Imbuements => "imbuements",
            Self::Charms => "charms",
            Self::Bestiary => "bestiary",
            Self::Animus => "animus",
            Self::Bosstiary => "bosstiary",
            Self::Gems => "gems",
            Self::Proficiency => "proficiency",
            Self::Map => "map",
            Self::Quests => "quests",
            Self::Titles => "titles",
            Self::Achievements => "achievements",
            Self::Hirelings => "hirelings",
        }
    }

    #[must_use]
    pub fn named(word: &str) -> Option<Self> {
        Self::ALL.into_iter().find(|section| section.word() == word)
    }
}
