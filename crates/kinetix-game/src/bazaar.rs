// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Putting a character on sale: what has to be so before, what it may be
//! announced with and whether what its player chose is possible. The bids are
//! taken by the website, and the database closes the sales.
//!
//! The conditions, their words and their order come from the window of the
//! official client; the prices and the days, from the official rules.

use std::collections::{BTreeMap, HashSet};

use kinetix_core::Data;
use kinetix_data::bazaar::BazaarRules;

use crate::{
    Ailment, Creature, CreatureId, Offer, Player, Skull, World, honors::Amounts, money::worth,
};

const DAY: u64 = 86_400;
/// Items shown in front.
const MOST_ITEMS: usize = 4;
/// Items of the store and arguments, together.
const MOST_ARGUMENTS: usize = 5;
/// What the website lets anyone bid.
const HIGHEST_BID: u32 = 999_999_999;
/// Where scripts keep who is married.
const WEDDINGS: &str = "wedding.";

/// What the databases told about who wants to sell.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct SellerFacts {
    pub has_open_auction: bool,
    pub transferable_coins: u32,
    pub is_leaving_for_good: bool,
    pub applied_to_guild: bool,
    pub awaits_purchase: bool,
}

/// Something to be said of a character on sale.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Argument {
    /// The kind in the high byte and its place among them in the low one.
    pub id: u16,
    pub text: String,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Arguments {
    pub category: u8,
    pub name: &'static str,
    pub all: Vec<Argument>,
}

/// How a player wants to sell its character.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Proposal {
    pub start_bid: u32,
    pub end_at: u64,
    /// Type and tier.
    pub items: Vec<(u16, u8)>,
    pub store_items: Vec<u16>,
    pub arguments: Vec<u16>,
}

/// A proposal that is possible, with what it is announced with.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Announcement {
    /// Type, tier and amount.
    pub items: Amounts,
    pub store_items: Amounts,
    pub arguments: Vec<Argument>,
}

/// When a sale created now begins, and between when it may end, in Unix time.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SaleTimes {
    pub start: u64,
    pub ends: [u64; 2],
}

impl World {
    #[must_use]
    pub fn sale_times(&self, rules: &BazaarRules) -> SaleTimes {
        let start = self.last_server_save() + DAY;
        let days = [rules.minimum_days, rules.maximum_days];
        SaleTimes {
            start,
            ends: days.map(|days| start + u64::from(days) * DAY),
        }
    }

    /// Everything that has to be so for a character to be sold, and whether
    /// it is.
    #[must_use]
    pub fn sale_conditions(
        &self,
        id: CreatureId,
        rules: &BazaarRules,
        facts: SellerFacts,
    ) -> Vec<(String, bool)> {
        let Some(creature) = self.creature(id) else {
            return Vec::new();
        };
        let Some(player) = creature.player() else {
            return Vec::new();
        };
        let own = player.character;
        let is_owner = |house: &crate::House| house.owner().is_some_and(|it| it.character == own);
        let offers = |house: &crate::House| {
            let offer = house.record().offer.as_ref();
            offer.is_some_and(|offer| offer.by.character == own)
        };
        let mut bids = self.houses().filter(|it| it.owner().is_none());
        let mut transfers = self
            .houses()
            .filter(|it| it.owner().is_some() && it.record().offer.is_some());
        let is_free = self.may_leave(id).is_ok() && !self.has_condition(id, Ailment::InFight);
        // The server has no such thing for those that are always so.
        [
            ("Your character may only hold allowed items.".into(), true),
            (
                "You may not have any open character trade auctions.".into(),
                !facts.has_open_auction,
            ),
            (
                "Your account may not have an orange, red or black conduct level.".into(),
                true,
            ),
            (
                "You need to have enough transferable Tibia Coins to create this auction.".into(),
                facts.transferable_coins >= rules.fee,
            ),
            (
                format!(
                    "The character needs to be at least level {}.",
                    rules.minimum_level
                ),
                player.level >= rules.minimum_level,
            ),
            (
                "The character may not own any houses.".into(),
                !self.houses().any(is_owner),
            ),
            (
                "The character may not bid for a house.".into(),
                !bids.any(offers),
            ),
            (
                "The character may not be involved in a house transfer.".into(),
                !transfers.any(|house| is_owner(house) || offers(house)),
            ),
            (
                "The character may not be a member of a guild.".into(),
                self.guild_of(id).is_none(),
            ),
            (
                "The character may not have applied to a guild.".into(),
                !facts.applied_to_guild,
            ),
            (
                "The character may not have any running offers in the Market.".into(),
                self.offers_of(own).next().is_none(),
            ),
            (
                "The character may not be scheduled for deletion.".into(),
                !facts.is_leaving_for_good,
            ),
            (
                "The character may not be a Tournament character.".into(),
                true,
            ),
            (
                "The character may not be marked with a skull.".into(),
                player.skull == Skull::None,
            ),
            (
                "There may not be a pending Character World Transfer for the character.".into(),
                true,
            ),
            (
                "The character may not have a pending Store transaction.".into(),
                !self.is_paying(id),
            ),
            (
                "Your purchases in the Store need to be all in sync.".into(),
                !facts.awaits_purchase,
            ),
            (
                "The character must be in a protection zone.".into(),
                self.is_safe_zone(creature.position()),
            ),
            (
                "Your character may not have a logout block.".into(),
                is_free,
            ),
            (
                "There may not be an open namelock for the character.".into(),
                true,
            ),
        ]
        .into()
    }

    /// The items of a character, and those from the store, by type and tier.
    #[must_use]
    pub fn sale_items(&self, id: CreatureId) -> [Amounts; 2] {
        let own = self.riches(id);
        let mut all = BTreeMap::<_, u32>::new();
        for (type_id, tier, amount) in [own.carried, own.stash, own.depot, own.inbox]
            .into_iter()
            .flatten()
        {
            let sum = all.entry((type_id, tier)).or_default();
            *sum = sum.saturating_add(amount);
        }
        let all = all.into_iter();
        let all = all.map(|((type_id, tier), amount)| (type_id, tier, amount));
        [all.collect(), own.store]
    }

    /// What may be said of a character. Each argument keeps its number while
    /// the window is open, even if the character changes meanwhile.
    // The words of skills, gold, achievements, blessings and charms are of the
    // official client. ASSUMED(15.40): those of magic and of the others, and
    // which others there are.
    #[must_use]
    pub fn sale_arguments(&self, id: CreatureId) -> Vec<Arguments> {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return Vec::new();
        };
        let some = |amount: u64, unit: &str| (amount > 0).then(|| format!("{amount} {unit}"));
        let outfits = self.outfits_of(id).into_iter();
        let outfits = outfits.filter(|(_, _, offer)| *offer == Offer::Owned);
        let mounts = self.mounts_of(id).into_iter();
        let mounts = mounts.filter(|(_, offer)| *offer == Offer::Owned);
        let charms = player.hunts.charm_points(&self.charm_rules);
        let twist = if player.blessings[0] > 0 { "yes" } else { "no" };
        let blessings = format!(
            "Blessings active: {}/7, Twist of Fate active: {twist}",
            player.protections()
        );
        let bestiary = (charms.earned > 0).then(|| {
            format!(
                "Total Charm Points {}, Unused Charm Points: {}",
                charms.earned, charms.left
            )
        });
        let gold = some(
            self.gold_everywhere(id),
            "Gold total in bank, inventory and depot",
        );
        [
            (0, "Skills", skills_of(player)),
            (1, "Gold", vec![gold]),
            (2, "Achievements", self.deeds_of(id)),
            (3, "Blessings", vec![Some(blessings)]),
            (
                5,
                "Store Assets",
                vec![
                    some(outfits.count() as u64, "outfits"),
                    some(mounts.count() as u64, "mounts"),
                ],
            ),
            (7, "Bestiary", vec![bestiary]),
            (
                9,
                "Prey and Hunting Tasks",
                vec![
                    some(player.preys.cards.into(), "prey wildcards"),
                    some(player.task_points(), "hunting task points"),
                ],
            ),
            (
                12,
                "Exaltation Forge",
                vec![some(player.forge.dust.into(), "dust")],
            ),
            (
                13,
                "Bosstiary",
                vec![some(self.boss_points(id).into(), "boss points")],
            ),
        ]
        .into_iter()
        .map(|(category, name, texts)| Arguments {
            category,
            name,
            // The number has a byte for each one of a kind.
            all: (0..=u8::MAX)
                .zip(texts)
                .filter_map(|(place, text)| {
                    let id = u16::from_be_bytes([category, place]);
                    Some(Argument { id, text: text? })
                })
                .collect(),
        })
        .filter(|group| !group.all.is_empty())
        .collect()
    }

    fn gold_everywhere(&self, id: CreatureId) -> u64 {
        let own = self.riches(id);
        let coins = own.carried.iter().chain(&own.depot).chain(&own.inbox);
        let sum = coins.map(|&(type_id, _, amount)| u64::from(amount) * worth(type_id));
        sum.fold(self.bank(id), u64::saturating_add)
    }

    /// The oldest ones first: a new one does not change the number of others.
    fn deeds_of(&self, id: CreatureId) -> Vec<Option<String>> {
        let mut deeds = self.achievements_of(id);
        deeds.sort_by_key(|(achievement, at)| (*at, achievement.id));
        let points = self.achievement_points(id);
        let points = (points > 0).then(|| format!("{points} Achievement Points"));
        let deeds = deeds.into_iter().map(|(achievement, _)| {
            Some(format!("Achievement \"{}\" accomplished", achievement.name))
        });
        [points].into_iter().chain(deeds).collect()
    }

    /// Looks at a proposal of a player whose character may be sold.
    ///
    /// # Errors
    /// Tells everything that is wrong with it.
    pub fn weigh_proposal(
        &self,
        id: CreatureId,
        rules: &BazaarRules,
        proposal: &Proposal,
    ) -> Result<Announcement, Vec<String>> {
        let mut problems = Vec::new();
        let mut unless = |is_right: bool, problem: &str| {
            if !is_right {
                problems.push(problem.to_owned());
            }
        };
        let lowest = u32::from(rules.minimum_bid);
        let too_low = format!("The starting price must be at least {lowest} Tibia Coins.");
        unless(proposal.start_bid >= lowest, &too_low);
        unless(
            proposal.start_bid <= HIGHEST_BID,
            "The starting price is too high.",
        );
        let [first, last] = self.sale_times(rules).ends;
        unless(
            (first..=last).contains(&proposal.end_at),
            "The end of the auction is outside the allowed period.",
        );
        unless(
            proposal.items.len() <= MOST_ITEMS,
            "You can highlight at most 4 items.",
        );
        unless(
            proposal.store_items.len() + proposal.arguments.len() <= MOST_ARGUMENTS,
            "You can select at most 5 sales arguments.",
        );
        let is_twice = has_twice(&proposal.items)
            || has_twice(&proposal.store_items)
            || has_twice(&proposal.arguments);
        unless(!is_twice, "You selected something more than once.");

        let [items, store] = self.sale_items(id);
        let items: Option<Amounts> = proposal
            .items
            .iter()
            .map(|&(type_id, tier)| {
                let mut all = items.iter();
                all.find(|own| (own.0, own.1) == (type_id, tier)).copied()
            })
            .collect();
        let store_items: Option<Amounts> = proposal
            .store_items
            .iter()
            .map(|&type_id| store.iter().find(|own| own.0 == type_id).copied())
            .collect();
        unless(
            items.is_some() && store_items.is_some(),
            "Your character no longer owns one of the selected items.",
        );
        let known = self.sale_arguments(id);
        let arguments: Option<Vec<_>> = proposal
            .arguments
            .iter()
            .map(|&number| {
                let mut all = known.iter().flat_map(|group| &group.all);
                all.find(|argument| argument.id == number).cloned()
            })
            .collect();
        unless(
            arguments.is_some(),
            "One of the selected sales arguments is no longer available.",
        );
        match (items, store_items, arguments) {
            (Some(items), Some(store_items), Some(arguments)) if problems.is_empty() => {
                Ok(Announcement {
                    items,
                    store_items,
                    arguments,
                })
            }
            _ => Err(problems),
        }
    }

    /// Ends the marriage of a character who was sold, on both sides.
    pub fn divorce(&mut self, character: u32) {
        let own = format!("{WEDDINGS}{character}");
        let is_of = |name: &str| {
            let Some(Data::Map(wedding)) = self.data.get(name) else {
                return false;
            };
            let spouse = wedding.get("spouse").and_then(Data::whole);
            spouse == Some(character.into())
        };
        let names = self.data.names(WEDDINGS);
        let ended = names.filter(|name| *name == own || is_of(name));
        let ended: Vec<_> = ended.map(str::to_owned).collect();
        for name in ended {
            self.data.set(&name, None);
        }
    }
}

fn has_twice<T: Eq + std::hash::Hash>(all: &[T]) -> bool {
    let mut seen = HashSet::new();
    !all.iter().all(|one| seen.insert(one))
}

/// Only what was trained says anything.
fn skills_of(player: &Player) -> Vec<Option<String>> {
    const NAMES: [&str; 7] = [
        "Fist Fighting",
        "Club Fighting",
        "Sword Fighting",
        "Axe Fighting",
        "Distance Fighting",
        "Shielding",
        "Fishing",
    ];
    const UNTRAINED: u16 = 10;
    let told = |level: u16, name| format!("{level} {name} (Loyalty bonus not included)");
    let magic = player.magic.level;
    let magic = (magic > 0).then(|| told(magic, "Magic Level"));
    let skills = player.skills.iter().zip(NAMES);
    let skills =
        skills.map(|(skill, name)| (skill.level > UNTRAINED).then(|| told(skill.level, name)));
    [magic].into_iter().chain(skills).collect()
}
