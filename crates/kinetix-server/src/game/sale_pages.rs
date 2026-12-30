// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the window about characters on sale shows. Nobody is told who sells,
//! who else bids, or how much the one who leads would pay.

use std::{cmp::Ordering, collections::BTreeMap};

use kinetix_core::{Range, Sale, SaleFilter, SaleHighlight, SaleOrder, SaleSection, SaleTraits};
use kinetix_data::{bazaar::BazaarRules, items::ItemTypes};
use kinetix_db::{
    BidAnswer, HIGHEST_BID, LEAST_RESERVE, MOST_WATCHED, OpenSales, RESERVE_PERCENT, SalePage,
    Shown, Watched, Withdrawal,
};
use kinetix_game::{Detail, Dossier, level_for_experience};
use kinetix_protocol::WindowAnswer;

use super::sales::Wanted;

/// Sales on a page, as on the website. Each has up to nine lines.
pub const PAGE: u8 = 25;

/// What fits in the window of the details without scrolling much. Pictures
/// take less room than lines.
const fn details_on_page(section: SaleSection) -> u8 {
    match section {
        SaleSection::General | SaleSection::Blessings | SaleSection::Hirelings => u8::MAX,
        SaleSection::Items | SaleSection::StoreItems => 160,
        SaleSection::Outfits | SaleSection::Mounts | SaleSection::Familiars => 32,
        SaleSection::Gems => 20,
        _ => 50,
    }
}

struct Entry {
    sale: Sale,
    traits: SaleTraits,
    level: u32,
    /// The name in small letters.
    name: Box<str>,
}

/// Everyone on sale now.
#[derive(Default)]
pub struct Showcase {
    entries: Vec<Entry>,
    /// The names, in small letters, of all that any of them has.
    items: BTreeMap<u16, Box<str>>,
}

impl Showcase {
    pub fn known(&self) -> Vec<u32> {
        let sales = self.entries.iter();
        sales.map(|entry| entry.sale.auction).collect()
    }

    /// Forgets those that are over and learns of those that began.
    pub fn update(&mut self, open: OpenSales, types: &ItemTypes) {
        let OpenSales { leads, fresh } = open;
        let leads: BTreeMap<_, _> = leads.into_iter().collect();
        let before = self.entries.len();
        self.entries
            .extend(fresh.into_iter().map(|(sale, traits)| Entry {
                level: level_for_experience(sale.experience),
                name: sale.name.to_lowercase().into(),
                sale,
                traits,
            }));
        let grew = self.entries.len() > before;
        let learned = self.entries.len();
        self.entries.retain_mut(|entry| {
            let lead = leads.get(&entry.sale.auction);
            entry.sale.lead = lead.copied().unwrap_or_default();
            lead.is_some()
        });
        if !grew && self.entries.len() == learned {
            return;
        }
        let all = self.entries.iter().flat_map(|entry| &entry.traits.items);
        let known = std::mem::take(&mut self.items);
        for &type_id in all {
            self.items.entry(type_id).or_insert_with(|| {
                let name = known.get(&type_id).cloned();
                name.unwrap_or_else(|| types.name(type_id).to_lowercase().into())
            });
        }
    }
}

impl Entry {
    fn price(&self) -> u32 {
        price(&self.sale)
    }

    fn is_wanted(&self, filter: &SaleFilter) -> bool {
        let SaleTraits {
            skills,
            charm_points,
            boss_points,
            ..
        } = &self.traits;
        let [magic, ..] = *skills;
        let skill = filter.skill.is_none_or(|(skill, range)| {
            let level = skills.get(usize::from(skill)).copied();
            is_within(range, level.unwrap_or(0).into())
        });
        skill
            && filter
                .vocation
                .is_none_or(|it| it == unpromoted(self.sale.vocation))
            && is_within(filter.level, self.level)
            && is_within(filter.price, self.price())
            && is_within(filter.magic, magic.into())
            && is_within(filter.charm_points, *charm_points)
            && is_within(filter.boss_points, *boss_points)
    }

    /// Whether it has something of these types, which are in order.
    fn has_any(&self, types: &[u16]) -> bool {
        let own = &self.traits.items;
        // Each of the fewer is looked for among the more.
        let (few, many) = if own.len() < types.len() {
            (&**own, types)
        } else {
            (types, &**own)
        };
        few.iter().any(|it| many.binary_search(it).is_ok())
    }

    fn compare(&self, other: &Self, order: SaleOrder) -> Ordering {
        let (one, two) = (&self.sale, &other.sale);
        match order {
            SaleOrder::End => one.end_at.cmp(&two.end_at),
            SaleOrder::Start => one.start_at.cmp(&two.start_at),
            SaleOrder::Price => self.price().cmp(&other.price()),
            SaleOrder::Level => self.level.cmp(&other.level),
            SaleOrder::Name => self.name.cmp(&other.name),
        }
        .then(one.auction.cmp(&two.auction))
    }
}

const fn is_within([least, most]: Range, value: u32) -> bool {
    value >= least && (most == 0 || value <= most)
}

/// What it costs now, or at least if nobody bid.
fn price(sale: &Sale) -> u32 {
    match sale.lead.price {
        0 => sale.start_bid,
        price => price,
    }
}

/// As the database numbers them.
const fn unpromoted(vocation: u8) -> u8 {
    match vocation {
        5..=8 => vocation - 4,
        10 => 9,
        _ => vocation,
    }
}

/// What the owner of the server decided, which the window tells before anyone
/// tries.
pub fn rules(rules: Option<&BazaarRules>) -> WindowAnswer {
    let mut answer = WindowAnswer::new("rules");
    let Some(rules) = rules.filter(|rules| rules.window) else {
        answer.line("enabled").field(0);
        return answer;
    };
    answer.line("enabled").field(1);
    answer.line("bids").flag(rules.bids);
    // In percent, and at least so many coins.
    answer
        .line("reserve")
        .field(RESERVE_PERCENT)
        .field(LEAST_RESERVE);
    answer.line("highest-bid").field(HIGHEST_BID);
    answer.line("payment-days").field(rules.payment_days);
    answer.line("most-watched").field(MOST_WATCHED);
    answer
}

pub fn list(
    showcase: &Showcase,
    viewer: u32,
    (page, filter): (u32, &SaleFilter),
    now: u64,
) -> WindowAnswer {
    let search = filter.search.trim().to_lowercase();
    let types: Vec<u16> = if filter.by_item && !search.is_empty() {
        let found = showcase.items.iter();
        let found = found.filter(|(_, name)| name.contains(&search));
        found.map(|(type_id, _)| *type_id).collect()
    } else {
        Vec::new()
    };
    let is_found = |entry: &&Entry| {
        search.is_empty()
            || if filter.by_item {
                entry.has_any(&types)
            } else {
                entry.name.contains(&search)
            }
    };
    let mut found: Vec<_> = showcase
        .entries
        .iter()
        // One may have ended since it was read.
        .filter(|entry| entry.sale.end_at > now && entry.is_wanted(filter))
        .filter(is_found)
        .collect();
    found.sort_unstable_by(|one, two| {
        let order = one.compare(two, filter.order);
        if filter.is_descending {
            order.reverse()
        } else {
            order
        }
    });
    let total = u32::try_from(found.len()).unwrap_or(u32::MAX);
    let mut answer = WindowAnswer::new("list");
    let page = head(&mut answer, (page, total), PAGE, now);
    let first = usize::try_from(page).unwrap_or(usize::MAX);
    let first = first.saturating_mul(usize::from(PAGE));
    for entry in found.into_iter().skip(first).take(PAGE.into()) {
        // What it bid is only known to the database.
        write_sale(&mut answer, viewer, &entry.sale, [0, 0]);
    }
    answer
}

pub fn shelf(verb: &str, viewer: u32, (page, found): (u32, SalePage), now: u64) -> WindowAnswer {
    let (shown, total) = found;
    let mut answer = WindowAnswer::new(verb);
    head(&mut answer, (page, total), PAGE, now);
    for Shown { sale, limit, kept } in &shown {
        write_sale(&mut answer, viewer, sale, [*limit, *kept]);
    }
    answer
}

/// The page itself, how many there are, how many entries, and what time it
/// is. A page that is not there any more is the last one.
fn head(answer: &mut WindowAnswer, (page, total): (u32, u32), size: u8, now: u64) -> u32 {
    let pages = total.div_ceil(size.into()).max(1);
    let page = page.min(pages - 1);
    answer.field(page).field(pages).field(total).field(now);
    page
}

/// What whoever looks has to do with a sale.
fn role(viewer: u32, sale: &Sale, limit: u32) -> u8 {
    const NONE: u8 = 0;
    const SELLS: u8 = 1;
    const LEADS: u8 = 2;
    const OUTBID: u8 = 3;
    if sale.seller == viewer {
        SELLS
    } else if sale.lead.account == viewer {
        LEADS
    } else if limit > 0 {
        OUTBID
    } else {
        NONE
    }
}

fn write_sale(answer: &mut WindowAnswer, viewer: u32, sale: &Sale, [limit, kept]: [u32; 2]) {
    let role = role(viewer, sale, limit);
    answer
        .line("auction")
        .field(sale.auction)
        .field(&sale.name)
        .field(level_for_experience(sale.experience))
        .field(sale.vocation)
        .field(sale.sex)
        .field(sale.outfit.look);
    for color in sale.outfit.colors {
        answer.field(color);
    }
    answer
        .field(sale.outfit.addons)
        .field(sale.state)
        .field(price(sale))
        .flag(sale.lead.price > 0)
        .field(sale.start_at)
        .field(sale.end_at)
        // Nobody else has to know that the winner did not pay yet.
        .field(if matches!(role, 1 | 2) {
            sale.payment_due_at
        } else {
            0
        })
        .field(role)
        .field(limit)
        .field(kept);
    for highlight in &sale.highlights {
        match highlight {
            SaleHighlight::Item {
                type_id,
                tier,
                amount,
            } => answer.line("item").field(type_id).field(tier).field(amount),
            SaleHighlight::StoreItem { type_id, amount } => {
                answer.line("store").field(type_id).field(amount)
            }
            SaleHighlight::Text { category, text } => {
                answer.line("text").field(category).field(text)
            }
        };
    }
}

pub fn details(wanted: &Wanted, dossier: &Dossier, types: &ItemTypes, now: u64) -> WindowAnswer {
    let Wanted {
        auction,
        section,
        page,
        search,
    } = wanted;
    let search = search.trim().to_lowercase();
    let found = dossier
        .section(*section)
        .iter()
        .filter(|detail| search.is_empty() || detail.name(types).to_lowercase().contains(&search));
    let found: Vec<_> = found.collect();
    let total = u32::try_from(found.len()).unwrap_or(u32::MAX);
    let size = details_on_page(*section);
    let mut answer = WindowAnswer::new("details");
    answer.field(auction).field(section.word());
    let page = head(&mut answer, (*page, total), size, now);
    let first = usize::try_from(page).unwrap_or(usize::MAX);
    let first = first.saturating_mul(size.into());
    for detail in found.into_iter().skip(first).take(size.into()) {
        write_detail(&mut answer, detail);
    }
    answer
}

fn write_detail(answer: &mut WindowAnswer, detail: &Detail) {
    match detail {
        Detail::Fact(name, value, of) => answer.line("fact").field(name).field(value).field(of),
        Detail::Skill {
            number,
            level,
            progress,
        } => answer
            .line("skill")
            .field(number)
            .field(level)
            .field(progress),
        Detail::Item {
            type_id,
            tier,
            amount,
        } => answer.line("item").field(type_id).field(tier).field(amount),
        Detail::Garment { name, look, addons } => {
            answer.line("look").field(look).field(addons).field(name)
        }
        Detail::Blessing { name, amount } => answer.line("blessing").field(amount).field(name),
        Detail::Imbuement { name, icon } => answer.line("imbuement").field(icon).field(name),
        Detail::Charm { charm, tier, cost } => answer
            .line("charm")
            .field(*charm as u8)
            .field(tier)
            .field(cost)
            .flag(charm.is_major())
            .field(charm.name()),
        Detail::Beast {
            race,
            name,
            stage,
            kills,
        } => answer
            .line("beast")
            .field(race)
            .field(stage)
            .field(kills)
            .field(name),
        Detail::Boss {
            race,
            name,
            rank,
            stage,
            kills,
        } => answer
            .line("boss")
            .field(race)
            .field(*rank as u8)
            .field(stage)
            .field(kills)
            .field(name),
        Detail::Animus { race, name } => answer.line("animus").field(race).field(name),
        Detail::Gem {
            quality,
            vessel,
            mods,
        } => {
            answer
                .line("gem")
                .field(*quality as u8)
                .flag(vessel.is_some());
            for (number, grade) in mods {
                answer.field(number).field(grade);
            }
            answer
        }
        Detail::Weapon {
            type_id,
            level,
            levels,
            experience,
            is_mastered,
            perks,
        } => answer
            .line("weapon")
            .field(type_id)
            .field(level)
            .field(levels)
            .field(experience)
            .flag(*is_mastered)
            .field(perks),
        Detail::Area { name, share } => answer.line("area").field(share).field(name),
        Detail::Quest { name, is_done } => answer.line("quest").flag(*is_done).field(name),
        Detail::Title { name, description } => answer.line("title").field(name).field(description),
        Detail::Achievement {
            name,
            description,
            grade,
            points,
        } => answer
            .line("achievement")
            .field(grade)
            .field(points)
            .field(name)
            .field(description),
        Detail::Job(job) => answer.line("job").field(job.key()),
        Detail::Dress(name, count) => answer.line("dress").field(count).field(name),
        Detail::Hireling {
            name,
            is_male,
            outfit,
        } => {
            answer.line("hireling").flag(*is_male).field(outfit.look);
            for color in outfit.colors {
                answer.field(color);
            }
            answer.field(name)
        }
    };
}

pub fn stars(auctions: &[u32]) -> WindowAnswer {
    let mut answer = WindowAnswer::new("stars");
    for auction in auctions {
        answer.field(auction);
    }
    answer
}

fn refused(verb: &str, key: &str, number: u32) -> WindowAnswer {
    let mut answer = WindowAnswer::new("problem");
    answer.field(verb).field(key).field(number);
    answer
}

pub fn bid(verb: &str, auction: u32, answer: BidAnswer) -> WindowAnswer {
    let (key, number) = match answer {
        BidAnswer::Placed(placed) => {
            let mut answer = WindowAnswer::new("placed");
            answer
                .field(auction)
                .flag(placed.leads)
                .field(placed.price)
                .field(placed.reserved);
            return answer;
        }
        BidAnswer::Unknown => ("unknown", 0),
        BidAnswer::Closed => ("closed", 0),
        BidAnswer::Own => ("own", 0),
        BidAnswer::Frozen => ("frozen", 0),
        BidAnswer::TooLow { lowest } => ("too-low", lowest),
        BidAnswer::TooHigh => ("too-high", HIGHEST_BID),
        BidAnswer::TooFewCoins { needed } => ("too-few-coins", needed),
    };
    refused(verb, key, number)
}

pub fn withdrawn(verb: &str, auction: u32, answer: Withdrawal) -> WindowAnswer {
    let key = match answer {
        Withdrawal::Done { returned } => {
            let mut answer = WindowAnswer::new("withdrawn");
            answer.field(auction).field(returned);
            return answer;
        }
        Withdrawal::Unknown => "unknown",
        Withdrawal::TooLate => "too-late",
        Withdrawal::Frozen => "frozen",
    };
    refused(verb, key, 0)
}

pub fn watched(verb: &str, (auction, watches): (u32, bool), answer: Watched) -> WindowAnswer {
    let (key, number) = match answer {
        Watched::Done => {
            let mut answer = WindowAnswer::new("star");
            answer.field(auction).flag(watches);
            return answer;
        }
        Watched::Unknown => ("unknown", 0),
        Watched::TooMany => ("too-many", MOST_WATCHED.into()),
        Watched::Unavailable => ("unavailable", 0),
    };
    refused(verb, key, number)
}
