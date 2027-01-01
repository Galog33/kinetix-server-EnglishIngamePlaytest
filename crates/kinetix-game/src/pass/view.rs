// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What a window has to know of the battle pass, beyond what the pass and its
//! rules say.

use std::sync::Arc;

use kinetix_data::{
    catalog::{Service, Ware},
    pass::{Gift, PassRules},
};

use crate::{Creature, CreatureId, World};

const DAY: u64 = 86_400;

/// The season of a character and how long is left of it.
#[derive(Clone, Debug)]
pub struct PassTime {
    pub rules: Arc<PassRules>,
    pub week: u8,
    /// In seconds, until other missions of the day and until the end.
    pub day_left: u64,
    pub season_left: u64,
    /// Until levels are sold, if they ever are.
    pub levels_in: Option<u64>,
}

/// What a chest or the shop has for a character.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum PrizeView<'a> {
    Item {
        type_id: u16,
        count: u16,
        /// Zero for what has none.
        charges: u16,
    },
    Outfit {
        look: u16,
        addons: u8,
        name: &'a str,
    },
    Mount {
        look: u16,
        name: &'a str,
    },
    PreyWildcards(u16),
    XpBoost(u16),
    Unknown,
}

impl World {
    #[must_use]
    pub fn pass_time(&self, id: CreatureId) -> Option<PassTime> {
        let (day, rules) = self.pass_for(id)?;
        let since = self.unix_time().saturating_sub(self.last_server_save());
        let days = u64::from(rules.weeks) * 7;
        let until = |last: u64| (last.saturating_sub(day.into()) * DAY).saturating_sub(since);
        Some(PassTime {
            week: PassRules::week_of(day),
            day_left: DAY.saturating_sub(since),
            season_left: until(days),
            levels_in: rules.first_level_day().map(|first| until(first.into())),
            rules,
        })
    }

    /// How many chests wait for a character, while a season goes on for it.
    #[must_use]
    pub fn waiting_chests(&self, id: CreatureId) -> Option<usize> {
        let (_, rules) = self.pass_for(id)?;
        let pass = &self.creature(id)?.player()?.pass;
        // One of another season was not brought up to now yet.
        let is_now = pass.season == rules.season;
        Some(if is_now {
            pass.open_chests(&rules).len()
        } else {
            0
        })
    }

    /// The first offer of the store with a service, and its name.
    #[must_use]
    pub fn service_offer(&self, service: Service) -> Option<(u32, &str)> {
        let ware = Ware::Service(service);
        let mut products = self.catalog.products.iter();
        let product = products.find(|it| it.ware == ware && it.closed.is_none())?;
        let offer = self.catalog.offers_of(product).first()?;
        Some((offer.number, &product.name))
    }

    /// What something is for a character, and whether it already has that:
    /// then a chest gives an exercise weapon.
    #[must_use]
    pub fn view_gift(&self, id: CreatureId, gift: &Gift) -> (PrizeView<'_>, bool) {
        let (ware, count) = match gift {
            Gift::XpBoost(minutes) => return (PrizeView::XpBoost(*minutes), false),
            Gift::Exercise(size) => self.exercise_for(id, size),
            Gift::Ware(ware, count) => (ware.clone(), *count),
        };
        let view = match &ware {
            Ware::Item(type_id) => PrizeView::Item {
                type_id: *type_id,
                count,
                charges: 0,
            },
            Ware::Kit(types) => PrizeView::Item {
                type_id: types.first().copied().unwrap_or(0),
                count,
                charges: 0,
            },
            Ware::Charged(type_id) => PrizeView::Item {
                type_id: *type_id,
                count: 1,
                charges: count,
            },
            Ware::Service(Service::PreyCards) => PrizeView::PreyWildcards(count),
            Ware::Outfit {
                male,
                female,
                addons,
            } => {
                let player = self.creature(id).and_then(Creature::player);
                let is_male = player.is_some_and(|it| it.is_male);
                let look = if is_male { *male } else { *female };
                let mut outfits = self.wardrobe.outfits.iter();
                let found = outfits.find(|it| it.look == look);
                PrizeView::Outfit {
                    look,
                    addons: *addons,
                    name: found.map_or("", |it| &it.name),
                }
            }
            Ware::Mount(number) => {
                let mut mounts = self.wardrobe.mounts.iter();
                let found = mounts.find(|it| it.number == *number);
                PrizeView::Mount {
                    look: found.map_or(0, |it| it.look),
                    name: found.map_or("", |it| &it.name),
                }
            }
            _ => PrizeView::Unknown,
        };
        (view, self.has_look(id, &ware))
    }
}
