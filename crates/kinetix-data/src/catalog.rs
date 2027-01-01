// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the store sells, as the files of its folder tell.

use std::ops::Range;

use kinetix_core::{Day, Moment};
use rustc_hash::FxHashMap;
use serde::Deserialize;

/// Offers get their numbers from here on, unless what they sell has a number
/// of its own that the client also asks for.
const FIRST_OFFER: u32 = 0x0020_0000;
/// The wardrobe asks for the offer of an outfit by its look, after this.
pub const OUTFIT_OFFERS: u32 = 0x0010_0000;

/// Something the server does for a player, or for its account.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Service {
    XpBoost,
    PreyCards,
    PreySlot,
    RewardTokens,
    /// The premium battle pass of the season that goes on.
    BattlePass,
    /// Levels of that pass, near the end of the season.
    BattlePassLevel,
    CharmExpansion,
    WeeklyTasks,
    AllBlessings,
    DeathRedemption,
    Temple,
    NameChange,
    SexChange,
    MainCharacter,
    WorldTransfer,
    Hireling,
    HirelingName,
    HirelingSex,
}

/// What somebody who buys a product gets.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Ware {
    /// It is only shown.
    Nothing,
    Item(u16),
    /// An item nobody has two of.
    Unique(u16),
    /// One item with as many charges as the amount says.
    Charged(u16),
    /// Things for the house, each in a kit.
    Kit(Box<[u16]>),
    /// A cask in a kit, with as many uses as the amount says.
    Cask(u16),
    Outfit {
        male: u16,
        female: u16,
        addons: u8,
    },
    /// One addon for who has the outfit already.
    Addon {
        male: u16,
        female: u16,
        addon: u8,
    },
    Mount(u16),
    /// By its number, from 1.
    Blessing(u8),
    /// Days for the whole account.
    Premium(u16),
    /// What every hireling of the player learns to do.
    HirelingJob(Box<str>),
    HirelingDress(Box<str>),
    Service(Service),
    Bundle(Box<[Part]>),
    /// What a script gives, by the name it has there.
    Script(Box<str>),
}

/// One of the products of a bundle.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Part {
    pub name: Box<str>,
    /// Its place among the offers.
    pub offer: usize,
}

/// What stands out about a product.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Mark {
    #[default]
    None,
    /// Until a day, or until the file says something else.
    New(Option<Day>),
    /// It is only there for some time.
    Limited,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Until {
    Day(Day),
    /// From the first to this day of every month.
    Monthly(i8),
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Sale {
    pub price: u32,
    pub until: Until,
}

impl Sale {
    /// Its last second, in Unix time.
    #[must_use]
    pub fn end(self, now: Moment) -> u64 {
        match self.until {
            Until::Day(day) => day.end(),
            Until::Monthly(last) => {
                let Day { year, month, .. } = now.date;
                // Some months are shorter.
                let days = (1..=last).rev();
                let mut days = days.filter_map(|day| Day::new(year, month, day));
                days.next().unwrap_or(now.date).end()
            }
        }
    }
}

/// How much of a product is bought at once.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Offer {
    pub number: u32,
    /// The place of its product.
    pub product: usize,
    pub count: u16,
    pub price: u32,
    pub sale: Option<Sale>,
    /// Whether Cosmetic Tokens also pay for it.
    pub takes_tokens: bool,
}

impl Offer {
    #[must_use]
    pub fn sale_at(&self, now: Moment) -> Option<Sale> {
        self.sale.filter(|sale| now.unix() <= sale.end(now))
    }

    #[must_use]
    pub fn price_at(&self, now: Moment) -> u32 {
        self.sale_at(now).map_or(self.price, |sale| sale.price)
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Product {
    pub name: Box<str>,
    pub description: Box<str>,
    /// Shown for what has no look of its own.
    pub picture: Box<str>,
    /// What it can be filtered by.
    pub group: Box<str>,
    pub mark: Mark,
    /// Whether it is on the first page.
    pub is_featured: bool,
    /// Why nobody can buy it now.
    pub closed: Option<Box<str>>,
    pub ware: Ware,
    /// Whether an item can leave the store inbox.
    pub is_movable: bool,
    pub only_transferable: bool,
    /// What it is called while the pouch of the store takes loot, or while it
    /// does not if it is called that way now.
    pub other_pouch: Option<Naming>,
    pub offers: Range<usize>,
}

#[derive(Clone, Debug, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct Naming {
    pub name: Box<str>,
    pub description: Box<str>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Page {
    pub name: Box<str>,
    pub icon: Box<str>,
    /// The one it is under.
    pub inside: Option<Box<str>>,
    pub is_new: bool,
    /// What buttons of other windows open it.
    pub shortcut: Option<Shortcut>,
    pub products: Range<usize>,
}

/// Pages the client knows by numbers of its own.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Shortcut {
    Premium = 0,
    Boosts = 1,
    Blessings = 2,
    Potions = 3,
    Runes = 4,
    Outfits = 5,
    Mounts = 6,
    Services = 7,
}

/// A picture on the first page and the offer it opens.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Banner {
    pub image: Box<str>,
    pub offer: u32,
}

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Catalog {
    pub pages: Vec<Page>,
    pub products: Vec<Product>,
    pub offers: Vec<Offer>,
    pub banners: Vec<Banner>,
    /// For how long each picture stays.
    pub banner_seconds: u8,
    /// What the experience boost costs each time it is bought in a day.
    pub boost_prices: Vec<u32>,
    /// Words nobody may have in a new name.
    pub forbidden_names: Vec<Box<str>>,
    /// The place of each offer, by its number.
    numbers: FxHashMap<u32, usize>,
}

impl Catalog {
    #[must_use]
    pub fn offer(&self, number: u32) -> Option<&Offer> {
        self.offers.get(self.place_of(number)?)
    }

    #[must_use]
    pub fn place_of(&self, number: u32) -> Option<usize> {
        self.numbers.get(&number).copied()
    }

    #[must_use]
    pub fn product_of(&self, offer: &Offer) -> Option<&Product> {
        self.products.get(offer.product)
    }

    #[must_use]
    pub fn offers_of(&self, product: &Product) -> &[Offer] {
        self.offers.get(product.offers.clone()).unwrap_or_default()
    }

    /// The products of a page or, if it has none, of the first one under it.
    #[must_use]
    pub fn shown_by<'a>(&'a self, page: &'a Page) -> &'a Page {
        let inside = |other: &&Page| other.inside.as_deref() == Some(&page.name);
        match page.products.is_empty() {
            true => self.pages.iter().find(inside).unwrap_or(page),
            false => page,
        }
    }

    #[must_use]
    pub fn page_named(&self, name: &str) -> Option<&Page> {
        let page = self
            .pages
            .iter()
            .find(|page| page.name.eq_ignore_ascii_case(name));
        page.map(|page| self.shown_by(page))
    }

    #[must_use]
    pub fn page_of(&self, offer: &Offer) -> Option<&Page> {
        let mut pages = self.pages.iter();
        pages.find(|page| page.products.contains(&offer.product))
    }

    #[must_use]
    pub fn known_page(&self, number: u8) -> Option<&Page> {
        let is_it = |page: &&Page| page.shortcut.is_some_and(|it| it as u8 == number);
        self.pages.iter().find(is_it)
    }

    /// The first offer that sells something the client knows by a number.
    #[must_use]
    pub fn known_offer(&self, number: u8) -> Option<&Offer> {
        let ware = match number {
            0 => Ware::Service(Service::PreySlot),
            1 => Ware::Service(Service::PreyCards),
            2 => Ware::Service(Service::RewardTokens),
            3 => Ware::Service(Service::CharmExpansion),
            4..=8 => Ware::Blessing(number - 2),
            9 => Ware::Blessing(8),
            10 => Ware::Blessing(7),
            11 => Ware::Service(Service::DeathRedemption),
            12 => Ware::Blessing(1),
            13 => Ware::Service(Service::WeeklyTasks),
            _ => return None,
        };
        self.selling(|it| *it == ware)
    }

    /// The first offer that sells something.
    pub fn selling(&self, wanted: impl Fn(&Ware) -> bool) -> Option<&Offer> {
        let mut products = self.products.iter();
        let product = products.find(|product| wanted(&product.ware))?;
        self.offers_of(product).first()
    }

    /// The offer of an outfit for either sex, whole if it is there.
    #[must_use]
    pub fn dressing(&self, look: u16) -> Option<&Offer> {
        let whole = |ware: &Ware| matches!(ware, Ware::Outfit { male, female, .. } if look == *male || look == *female);
        let part = |ware: &Ware| matches!(ware, Ware::Addon { male, female, .. } if look == *male || look == *female);
        self.selling(whole).or_else(|| self.selling(part))
    }

    /// Changes what the pouch is called, each time that what it takes changes.
    pub fn swap_pouch_names(&mut self) {
        for product in &mut self.products {
            if let Some(other) = &mut product.other_pouch {
                std::mem::swap(&mut product.name, &mut other.name);
                std::mem::swap(&mut product.description, &mut other.description);
            }
        }
    }

    /// Reads the main file and the pages it names, which `file` gives.
    ///
    /// # Errors
    /// Tells the file and what is wrong with it.
    pub fn read(
        main: &str,
        mut file: impl FnMut(&str) -> Result<String, String>,
    ) -> Result<Self, String> {
        const MAIN: &str = "store.toml";
        let front: RawFront = toml::from_str(main).map_err(|error| format!("{MAIN}: {error}"))?;
        let mut catalog = Self {
            banner_seconds: front.home.seconds,
            boost_prices: front.xp_boost_prices,
            forbidden_names: front.forbidden_names,
            ..Self::default()
        };
        if catalog.boost_prices.is_empty() {
            return Err(format!(
                "{MAIN}: 'xp_boost_prices' needs at least one price"
            ));
        }
        let mut bundles = Vec::new();
        for entry in front.pages {
            match entry {
                RawEntry::File(name) => catalog.add_page(&name, None, &mut file, &mut bundles)?,
                RawEntry::Group { name, icon, pages } => {
                    let start = catalog.products.len();
                    catalog.pages.push(Page {
                        name: name.clone(),
                        icon,
                        inside: None,
                        is_new: false,
                        shortcut: None,
                        products: start..start,
                    });
                    for page in pages {
                        catalog.add_page(&page, Some(name.clone()), &mut file, &mut bundles)?;
                    }
                }
            }
        }
        for (product, name, parts) in bundles {
            let parts = catalog
                .parts_of(parts)
                .map_err(|reason| format!("{name}: {reason}"))?;
            if let Some(product) = catalog.products.get_mut(product) {
                product.ware = Ware::Bundle(parts);
            }
        }
        for banner in front.home.banners {
            let offer = catalog.named(&banner.offer, None);
            let offer = offer.ok_or_else(|| {
                format!(
                    "{MAIN}: a banner opens {:?}, which is not sold",
                    banner.offer
                )
            })?;
            let number = catalog.offers.get(offer).map_or(0, |offer| offer.number);
            catalog.banners.push(Banner {
                image: banner.image,
                offer: number,
            });
        }
        Ok(catalog)
    }

    fn add_page(
        &mut self,
        name: &str,
        inside: Option<Box<str>>,
        file: &mut impl FnMut(&str) -> Result<String, String>,
        bundles: &mut Vec<(usize, String, Vec<RawPart>)>,
    ) -> Result<(), String> {
        let wrong = |reason: String| format!("{name}: {reason}");
        let page: RawPage = toml::from_str(&file(name).map_err(wrong)?)
            .map_err(|error| wrong(error.to_string()))?;
        if self.pages.iter().any(|it| it.name == page.name) {
            return Err(wrong(format!("there are two pages {:?}", page.name)));
        }
        let start = self.products.len();
        for mut product in page.products {
            let called = product.name.clone();
            let wrong = |reason: String| format!("{name}: {called:?}: {reason}");
            if let Some(parts) = product.bundle.take() {
                if product.sold() != 0 {
                    return Err(wrong("it has more than one thing to give".into()));
                }
                bundles.push((self.products.len(), wrong(String::new()), parts));
                // Known once every page was read.
                product.script = Some("bundle".into());
            }
            product
                .description
                .get_or_insert_with(|| page.description.clone());
            let traits = (page.takes_tokens, page.only_transferable);
            self.add_product(product, traits).map_err(wrong)?;
        }
        self.pages.push(Page {
            name: page.name,
            icon: page.icon,
            inside,
            is_new: page.new,
            shortcut: page.shortcut,
            products: start..self.products.len(),
        });
        Ok(())
    }

    fn add_product(
        &mut self,
        raw: RawProduct,
        (takes_tokens, only_transferable): (bool, bool),
    ) -> Result<(), String> {
        let amounts = raw.amounts()?;
        let ware = raw.ware()?;
        let place = self.products.len();
        let least = amounts.iter().map(|amount| amount.count).min();
        let start = self.offers.len();
        for amount in amounts {
            let place_of_offer = self.offers.len();
            let after = u32::try_from(place_of_offer).unwrap_or(0);
            let number = match ware {
                // The wardrobe asks for it by this number.
                Ware::Mount(number) => number.into(),
                _ => FIRST_OFFER + after,
            };
            if self.numbers.insert(number, place_of_offer).is_some() {
                return Err("another product gives the same mount".into());
            }
            self.offers.push(Offer {
                number,
                product: place,
                count: amount.count,
                price: amount.price,
                sale: amount.sale,
                // Of a product sold in more than one amount, only the least.
                takes_tokens: takes_tokens && Some(amount.count) == least,
            });
        }
        self.products.push(Product {
            name: raw.name,
            description: raw.description.unwrap_or_default(),
            picture: raw.picture,
            group: raw.group,
            mark: match (raw.new, raw.limited) {
                (Some(_), true) => return Err("it is either 'new' or 'limited'".into()),
                (Some(RawNew::Always(true)), _) => Mark::New(None),
                (Some(RawNew::Until(day)), _) => Mark::New(Some(day)),
                (_, true) => Mark::Limited,
                _ => Mark::None,
            },
            is_featured: raw.featured,
            closed: raw.closed,
            ware,
            is_movable: raw.movable,
            only_transferable,
            other_pouch: raw.as_loot_pouch,
            offers: start..self.offers.len(),
        });
        Ok(())
    }

    /// The place of an offer by the name of its product and, if it matters,
    /// by the amount.
    fn named(&self, name: &str, count: Option<u16>) -> Option<usize> {
        let mut offers = self.offers.iter();
        offers.position(|offer| {
            let is_it = |product: &Product| product.name.eq_ignore_ascii_case(name);
            self.product_of(offer).is_some_and(is_it) && count.is_none_or(|it| it == offer.count)
        })
    }

    fn parts_of(&self, parts: Vec<RawPart>) -> Result<Box<[Part]>, String> {
        if parts.is_empty() {
            return Err("a bundle needs something inside".into());
        }
        let parts = parts.into_iter().map(|part| {
            let place = self.named(&part.product, part.count);
            let place = place.ok_or_else(|| format!("{:?} is not sold", part.product))?;
            let offer = self.offers.get(place);
            let found = offer.and_then(|offer| Some((offer, self.product_of(offer)?)));
            let (offer, product) = found.ok_or("nothing is there")?;
            let shown = match product.ware {
                Ware::Item(_) | Ware::Kit(_) | Ware::Service(Service::PreyCards) => offer.count,
                Ware::Outfit { .. } | Ware::Mount(_) | Ware::Charged(_) => 1,
                _ => return Err(format!("{:?} cannot be in a bundle", part.product)),
            };
            let name = part.name.unwrap_or_else(|| match shown {
                1 => product.name.clone(),
                count => format!("{count}x {}", product.name).into(),
            });
            Ok(Part { name, offer: place })
        });
        parts.collect()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawFront {
    xp_boost_prices: Vec<u32>,
    #[serde(default)]
    forbidden_names: Vec<Box<str>>,
    home: RawHome,
    pages: Vec<RawEntry>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawHome {
    #[serde(default)]
    banners: Vec<RawBanner>,
    seconds: u8,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawBanner {
    image: Box<str>,
    offer: Box<str>,
}

#[derive(Deserialize)]
#[serde(
    untagged,
    expecting = "a page is the name of its file, or a group with 'name', 'icon' and 'pages'"
)]
enum RawEntry {
    File(String),
    Group {
        name: Box<str>,
        icon: Box<str>,
        pages: Vec<String>,
    },
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPage {
    name: Box<str>,
    icon: Box<str>,
    #[serde(default)]
    new: bool,
    #[serde(default)]
    takes_tokens: bool,
    #[serde(default)]
    only_transferable: bool,
    shortcut: Option<Shortcut>,
    /// For the products that have none of their own.
    #[serde(default)]
    description: Box<str>,
    #[serde(default, rename = "product")]
    products: Vec<RawProduct>,
}

#[derive(Clone, Deserialize)]
#[serde(deny_unknown_fields)]
struct RawSale {
    price: u32,
    until: Option<Day>,
    /// It comes back every month, from day 1 to this one.
    monthly_until: Option<i8>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawAmount {
    count: u16,
    price: u32,
    sale: Option<RawSale>,
}

#[derive(Deserialize)]
#[serde(untagged, expecting = "'new' is true or the last day it is new")]
enum RawNew {
    Always(bool),
    Until(Day),
}

#[derive(Deserialize)]
#[serde(
    untagged,
    expecting = "'kit' is the number of an item, or a list of them"
)]
enum RawKit {
    One(u16),
    Many(Box<[u16]>),
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawOutfit {
    male: u16,
    female: u16,
    #[serde(default)]
    addons: u8,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawPart {
    product: Box<str>,
    count: Option<u16>,
    name: Option<Box<str>>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawProduct {
    name: Box<str>,
    description: Option<Box<str>>,
    #[serde(default)]
    picture: Box<str>,
    #[serde(default)]
    group: Box<str>,
    new: Option<RawNew>,
    #[serde(default)]
    limited: bool,
    #[serde(default)]
    featured: bool,
    closed: Option<Box<str>>,
    #[serde(default)]
    movable: bool,
    count: Option<u16>,
    price: Option<u32>,
    sale: Option<RawSale>,
    amounts: Option<Vec<RawAmount>>,
    // What it gives, one of these.
    item: Option<u16>,
    unique: Option<u16>,
    charged: Option<u16>,
    kit: Option<RawKit>,
    cask: Option<u16>,
    outfit: Option<RawOutfit>,
    addon: Option<RawOutfit>,
    mount: Option<u16>,
    blessing: Option<u8>,
    premium: Option<u16>,
    hireling_job: Option<Box<str>>,
    hireling_dress: Option<Box<str>>,
    service: Option<Service>,
    script: Option<Box<str>>,
    bundle: Option<Vec<RawPart>>,
    as_loot_pouch: Option<Naming>,
}

struct Amount {
    count: u16,
    price: u32,
    sale: Option<Sale>,
}

fn amount(count: u16, price: u32, sale: Option<&RawSale>) -> Result<Amount, String> {
    if count == 0 {
        return Err("'count' starts at 1".into());
    }
    let sale = sale.map(|sale| {
        let until = match (sale.until, sale.monthly_until) {
            (Some(day), None) => Until::Day(day),
            (None, Some(day @ 1..=31)) => Until::Monthly(day),
            _ => {
                return Err(
                    "a sale ends 'until' a day such as \"2026-12-31\", or is 'monthly_until' a day \
                     from 1 to 31",
                );
            }
        };
        if sale.price >= price {
            return Err("the price of a sale is below the usual one");
        }
        let price = sale.price;
        Ok(Sale { price, until })
    });
    Ok(Amount {
        count,
        price,
        sale: sale.transpose()?,
    })
}

impl RawProduct {
    fn amounts(&self) -> Result<Vec<Amount>, String> {
        let Some(amounts) = &self.amounts else {
            let price = self.price.ok_or("it needs a 'price', or 'amounts'")?;
            let only = amount(self.count.unwrap_or(1), price, self.sale.as_ref())?;
            return Ok(vec![only]);
        };
        if amounts.is_empty() || self.price.is_some() || self.count.is_some() || self.sale.is_some()
        {
            return Err("with 'amounts', the counts, prices and sales are written there".into());
        }
        let amounts = amounts.iter();
        amounts
            .map(|it| amount(it.count, it.price, it.sale.as_ref()))
            .collect()
    }

    /// How many things it says to give.
    fn sold(&self) -> usize {
        [
            self.item.is_some(),
            self.unique.is_some(),
            self.charged.is_some(),
            self.kit.is_some(),
            self.cask.is_some(),
            self.outfit.is_some(),
            self.addon.is_some(),
            self.mount.is_some(),
            self.blessing.is_some(),
            self.premium.is_some(),
            self.hireling_job.is_some(),
            self.hireling_dress.is_some(),
            self.service.is_some(),
            self.script.is_some(),
        ]
        .into_iter()
        .filter(|&it| it)
        .count()
    }

    fn ware(&self) -> Result<Ware, String> {
        match self.sold() {
            0 if self.closed.is_some() => return Ok(Ware::Nothing),
            0 => {
                return Err(
                    "it gives nothing: write what it is, such as 'item', or why it is \
                            'closed'"
                        .into(),
                );
            }
            1 => {}
            _ => return Err("it has more than one thing to give".into()),
        }
        let simple = self
            .item
            .map(Ware::Item)
            .or(self.unique.map(Ware::Unique))
            .or(self.charged.map(Ware::Charged))
            .or(self.cask.map(Ware::Cask))
            .or(self.mount.map(Ware::Mount))
            .or(self.premium.map(Ware::Premium))
            .or(self.service.map(Ware::Service))
            .or(self.hireling_job.clone().map(Ware::HirelingJob))
            .or(self.hireling_dress.clone().map(Ware::HirelingDress))
            .or(self.script.clone().map(Ware::Script));
        if let Some(ware) = simple {
            return Ok(ware);
        }
        if let Some(kit) = &self.kit {
            return match kit {
                RawKit::One(type_id) => Ok(Ware::Kit([*type_id].into())),
                RawKit::Many(types) if !types.is_empty() => Ok(Ware::Kit(types.clone())),
                RawKit::Many(_) => Err("'kit' needs an item".into()),
            };
        }
        match (&self.outfit, &self.addon, self.blessing) {
            (Some(it), ..) if it.addons <= 3 => Ok(Ware::Outfit {
                male: it.male,
                female: it.female,
                addons: it.addons,
            }),
            (Some(_), ..) => Err("'addons' goes from 0 to 3".into()),
            (_, Some(it), _) if matches!(it.addons, 1 | 2) => Ok(Ware::Addon {
                male: it.male,
                female: it.female,
                addon: it.addons,
            }),
            (_, Some(_), _) => Err("'addon' needs 'addons' to be 1 or 2".into()),
            (.., Some(number @ 1..=8)) => Ok(Ware::Blessing(number)),
            _ => Err("'blessing' goes from 1 to 8".into()),
        }
    }
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used, clippy::indexing_slicing)]

    use super::*;

    const MAIN: &str = r#"
        xp_boost_prices = [30, 45]
        pages = ["a.toml", { name = "Group", icon = "g.png", pages = ["b.toml"] }]
        [home]
        seconds = 10
        banners = [{ image = "i.png", offer = "Horse" }]
    "#;
    const POTIONS: &str = r#"
        name = "Potions"
        icon = "p.png"
        takes_tokens = true
        shortcut = "potions"
        [[product]]
        name = "Potion"
        item = 239
        amounts = [
            { count = 300, price = 30, sale = { price = 20, until = "2026-12-31" } },
            { count = 100, price = 12 },
        ]
        [[product]]
        name = "Set"
        price = 50
        bundle = [{ product = "potion", count = 100 }, { product = "Horse", name = "A horse" }]
    "#;
    const MOUNTS: &str = r#"
        name = "Mounts"
        icon = "m.png"
        [[product]]
        name = "Horse"
        mount = 12
        price = 100
        new = "2027-01-31"
        [[product]]
        name = "Ticket"
        price = 5
        closed = "Not now."
    "#;

    fn read(potions: &str) -> Result<Catalog, String> {
        Catalog::read(MAIN, |name| match name {
            "a.toml" => Ok(potions.to_owned()),
            "b.toml" => Ok(MOUNTS.to_owned()),
            _ => Err("it does not exist".into()),
        })
    }

    #[test]
    fn a_catalog_has_pages_products_and_amounts() {
        let catalog = read(POTIONS).unwrap();
        let names: Vec<_> = catalog.pages.iter().map(|page| &*page.name).collect();
        assert_eq!(names, ["Potions", "Group", "Mounts"]);
        assert_eq!(&*catalog.page_named("group").unwrap().name, "Mounts");
        assert_eq!(&*catalog.known_page(3).unwrap().name, "Potions");
        let horse = catalog.offer(12).unwrap();
        assert_eq!(catalog.banners[0].offer, 12);
        assert_eq!(&*catalog.page_of(horse).unwrap().name, "Mounts");
        let tokens: Vec<_> = catalog.offers.iter().map(|it| it.takes_tokens).collect();
        assert_eq!(tokens, [false, true, true, false, false]);
        let Ware::Bundle(parts) = &catalog.products[1].ware else {
            panic!("it is a bundle")
        };
        assert_eq!((&*parts[0].name, parts[0].offer), ("100x Potion", 1));
        assert_eq!((&*parts[1].name, parts[1].offer), ("A horse", 3));
        assert_eq!(catalog.products[3].ware, Ware::Nothing);
    }

    #[test]
    fn a_sale_ends() {
        let catalog = read(POTIONS).unwrap();
        let day = |text| Day::read(text).unwrap();
        let price = |moment| catalog.offers[0].price_at(moment);
        assert_eq!(price(day("2026-12-31").at(23, 59, 59)), 20);
        assert_eq!(price(day("2027-01-01").at(0, 0, 0)), 30);
        let sale = Sale {
            price: 1,
            until: Until::Monthly(31),
        };
        let february = day("2027-02-10").at(9, 0, 0);
        assert_eq!(sale.end(february), day("2027-02-28").end());
    }

    #[test]
    fn what_is_wrong_is_told_with_its_file() {
        let told = |from: &str, to: &str| {
            assert!(POTIONS.contains(from));
            read(&POTIONS.replace(from, to)).unwrap_err()
        };
        for (from, to, expected) in [
            ("price = 20", "price = 40", "below the usual one"),
            ("2026-12-31", "31/12", "is not a day such as"),
            ("item = 239", "itme = 239", "unknown field `itme`"),
            ("item = 239", "", "it gives nothing"),
            ("item = 239", "item = 239\nmount = 3", "more than one thing"),
            ("\"potion\"", "\"Poison\"", "\"Poison\" is not sold"),
            ("\"Potions\"", "\"Mounts\"", "two pages"),
            ("item = 239", "service = \"xp\"", "unknown variant `xp`"),
        ] {
            let error = told(from, to);
            assert!(error.contains(expected), "{error}");
            assert!(error.contains(".toml"), "{error}");
        }
    }
}
