// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What is in the chests of the road, as the file of a season tells.

use std::collections::BTreeMap;

use serde::Deserialize;

use crate::catalog::{Service, Ware};

/// Which of the two chests of a level.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Track {
    Free,
    /// Only for who has the premium pass.
    Premium,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Prize {
    pub level: u16,
    pub track: Track,
    pub gift: Gift,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Gift {
    /// Something that the store also gives, and how much of it.
    Ware(Ware, u16),
    /// An exercise weapon for the vocation of who gets it.
    Exercise(Exercise),
    /// Minutes of more experience.
    XpBoost(u16),
}

/// Something in the shop of the season.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShopWare {
    /// In points.
    pub price: u32,
    /// The season it was a prize of, if it comes back from one.
    pub from_season: Option<u16>,
    pub gift: Gift,
}

/// The exercise weapons of one size, by their items.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Exercise {
    pub charges: u16,
    pub sword: u16,
    pub axe: u16,
    pub club: u16,
    pub bow: u16,
    pub wand: u16,
    pub rod: u16,
    pub wraps: u16,
}

pub(super) type Exercises = BTreeMap<Box<str>, Exercise>;

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
pub(super) struct RawPrize {
    level: u16,
    free: Option<RawGift>,
    premium: Option<RawGift>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
pub(super) struct RawWare {
    price: u32,
    from_season: Option<u16>,
    gives: RawGift,
}

#[derive(Deserialize)]
#[serde(rename_all = "snake_case")]
enum RawGift {
    /// By the name of its size, in the main file.
    Exercise(Box<str>),
    PreyWildcards(u16),
    XpBoostMinutes(u16),
    Item(RawItem),
    /// Something for the house, in a kit.
    Decoration(u16),
    Outfit(RawOutfit),
    Mount(u16),
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawItem {
    id: u16,
    count: u16,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawOutfit {
    male: u16,
    female: u16,
    addons: u8,
}

pub(super) fn exercise(exercises: &Exercises, size: &str) -> Result<Exercise, String> {
    let found = exercises.get(size).filter(|it| it.charges > 0);
    let found = found.ok_or_else(|| format!("there are no exercise weapons {size:?}"))?;
    Ok(*found)
}

impl RawGift {
    fn read(self, exercises: &Exercises) -> Result<Gift, String> {
        let gift = match self {
            Self::Exercise(size) => Gift::Exercise(exercise(exercises, &size)?),
            Self::PreyWildcards(count) => Gift::Ware(Ware::Service(Service::PreyCards), count),
            Self::XpBoostMinutes(minutes) => Gift::XpBoost(minutes),
            Self::Item(RawItem { id, count }) => Gift::Ware(Ware::Item(id), count),
            Self::Decoration(id) => Gift::Ware(Ware::Kit([id].into()), 1),
            Self::Outfit(RawOutfit { addons: 4.., .. }) => {
                return Err("addons goes up to 3".into());
            }
            Self::Outfit(RawOutfit {
                male,
                female,
                addons,
            }) => Gift::Ware(
                Ware::Outfit {
                    male,
                    female,
                    addons,
                },
                1,
            ),
            Self::Mount(number) => Gift::Ware(Ware::Mount(number), 1),
        };
        match gift {
            Gift::Ware(_, 0) | Gift::XpBoost(0) => Err("it gives nothing".into()),
            _ => Ok(gift),
        }
    }
}

/// What the shop of a season has, in the order of its file.
pub(super) fn read_shop(
    raw: Vec<RawWare>,
    season: u16,
    exercises: &Exercises,
) -> Result<Vec<ShopWare>, String> {
    let wares = (1..).zip(raw).map(|(place, raw)| {
        let RawWare {
            price,
            from_season,
            gives,
        } = raw;
        let wrong = |reason: String| format!("shop, number {place}: {reason}");
        if price == 0 {
            return Err(wrong("price has to be at least 1".into()));
        }
        if from_season.is_some_and(|from| from == 0 || from >= season) {
            return Err(wrong(
                "from_season is the number of an earlier season".into(),
            ));
        }
        let gift = gives.read(exercises).map_err(wrong)?;
        Ok(ShopWare {
            price,
            from_season,
            gift,
        })
    });
    wares.collect()
}

/// The prizes of a road with so many levels, by level and chest.
pub(super) fn read(
    raw: Vec<RawPrize>,
    levels: u16,
    exercises: &Exercises,
) -> Result<Vec<Prize>, String> {
    let mut prizes: Vec<Prize> = Vec::new();
    for RawPrize {
        level,
        free,
        premium,
    } in raw
    {
        let wrong = |reason: String| format!("prize of level {level}: {reason}");
        if !(1..=levels).contains(&level) {
            return Err(wrong(format!("the road goes from 1 to {levels}")));
        }
        if prizes.iter().any(|it| it.level == level) {
            return Err(wrong("it is there more than once".into()));
        }
        if free.is_none() && premium.is_none() {
            return Err(wrong("it has neither 'free' nor 'premium'".into()));
        }
        for (track, gift) in [(Track::Free, free), (Track::Premium, premium)] {
            if let Some(gift) = gift {
                let gift = gift.read(exercises).map_err(wrong)?;
                prizes.push(Prize { level, track, gift });
            }
        }
    }
    prizes.sort_by_key(|it| (it.level, it.track));
    Ok(prizes)
}
