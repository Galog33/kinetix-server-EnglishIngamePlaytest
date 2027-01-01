// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The store window: what each player is shown of the catalog, what it asks
//! for and what it is told.
//!
//! The account is charged first, which takes a while, and only then the
//! product is given. What could not be given is not kept, and its coins go
//! back by themselves.

use std::{
    borrow::Cow,
    collections::{HashMap, HashSet},
    sync::Arc,
};

use kinetix_core::{CoinDetails, CoinTrade, Moment, Price, Sibling, StoreEntry};
use kinetix_data::catalog::{Catalog, Mark, Offer, Page, Product, Service, Ware};
use kinetix_game::{
    Choice, Creature, CreatureId, House, Order, Player, Reply, Skull, Vocation, Wanted, World,
    hireling_name_problem, level_for_experience, tidy_name,
};
use kinetix_protocol::{
    self as protocol, Dialog, DialogAnswer, Message, StoreAmount, StoreAnswer, StoreBanner,
    StoreEnd, StoreLine, StoreLook, StoreProduct, StoreQuestion, StoreRequest, StoreSection,
    StoreShelf, StoreSibling, StoreTarget, StoreTrade, StoreTrouble,
};

use super::{Game, session::Session, unix_time};

/// Milliseconds between two purchases or gifts of a player, or two looks at its
/// history.
const PACE: u64 = 250;
/// Pages a player may see in a second. The client asks for two as it opens.
const PAGES: u8 = 8;
/// Number of the window that asks for a hireling, by those of the staff.
const HIRELINGS: u32 = 0xFFFF_FF03;
/// One that only tells something.
const NOTICE: u32 = 0xFFFF_FF04;
const SELECT: u8 = 1;
const REGULAR_LINES: u8 = 26;
const MOST_LINES: u8 = 50;
const COSMETIC_TOKENS: u8 = 3;
/// For how long something is said to be new when the catalog does not say.
const NEW_FOR: u64 = 30 * 86_400;
/// The looks of hirelings, for men and women.
const HIRELING_LOOKS: (u16, u16) = (1108, 1107);

const BUSY: &str = "You are making many purchases simultaneously in a few moments.";
const WRONG: &str = "Something went wrong. Your purchase has been cancelled.";
const UNAVAILABLE: &str = "This offer is unavailable [1]";
const FROZEN: &str = "Your account is frozen while our team looks into it. Please see your \
                      account page on the website.";
const TOO_FEW_TO_GIVE: &str = "You don't have this amount of coins.";
const CHOOSE: &str = "Your must select a hireling.";
const RESTS: &str = "Your hireling must be inside his/her lamp.";

type Text = Cow<'static, str>;

/// Something being paid.
#[derive(Debug)]
struct Pending {
    offer: Offer,
    price: u32,
    choice: Choice,
    /// What the player is told once it has it.
    told: String,
}

/// What a player is doing in the store.
#[derive(Debug, Default)]
struct Visit {
    /// When it may ask for something again.
    free_at: u64,
    /// The pages it saw since this time.
    pages: (u64, u8),
    /// The offers of the page it sees and their prices.
    shown: Vec<(u32, u32)>,
    page: Option<StoreTarget>,
    pending: Option<Pending>,
    /// Coins on their way to somebody.
    gift: Option<(String, u32)>,
    /// The page of the history it asked for and how many lines fit in it.
    reading: (u32, u8),
    /// The offer that asks for another main character, and who it can be.
    siblings: (u32, Vec<String>),
    /// The offer that asks for a hireling, and the lamps it can be.
    hirelings: (u32, Vec<u64>),
}

impl Visit {
    fn may_go_on(&mut self, now: u64, is_page: bool) -> bool {
        if !is_page {
            let is_free = now >= self.free_at;
            if is_free {
                self.free_at = now + PACE;
            }
            return is_free;
        }
        if now >= self.pages.0 + 1000 {
            self.pages = (now, 0);
        }
        self.pages.1 = self.pages.1.saturating_add(1);
        self.pages.1 <= PAGES
    }
}

#[derive(Debug, Default)]
pub struct Visits(HashMap<CreatureId, Visit>);

impl Visits {
    pub fn forget(&mut self, id: CreatureId) {
        self.0.remove(&id);
    }

    /// Lets everyone ask at once again.
    #[cfg(test)]
    pub fn rest(&mut self) {
        self.0.values_mut().for_each(|visit| {
            visit.free_at = 0;
            visit.pages = (0, 0);
        });
    }

    fn of(&mut self, id: CreatureId) -> &mut Visit {
        self.0.entry(id).or_default()
    }
}

fn now() -> Moment {
    Moment::of(unix_time())
}

fn seconds(time: u64) -> u32 {
    u32::try_from(time).unwrap_or(u32::MAX)
}

impl Game {
    pub(super) fn act_in_store(&mut self, id: CreatureId, request: StoreRequest) {
        let is_paced = !matches!(
            request,
            StoreRequest::Examine(_)
                | StoreRequest::Describe(_)
                | StoreRequest::NameHireling { .. }
                | StoreRequest::Watched
        );
        if is_paced {
            let now = self.now();
            let visit = self.visits.of(id);
            let is_page = matches!(request, StoreRequest::Open | StoreRequest::Show { .. });
            if !visit.may_go_on(now, is_page) {
                return match request {
                    // Their windows wait for an answer.
                    StoreRequest::Buy { .. } => self.refuse_in_store(id, BUSY),
                    StoreRequest::Give { .. } => {
                        self.tell_trouble(id, StoreTrouble::Transfer, BUSY);
                    }
                    _ => {
                        let mut clients = self.clients.get();
                        clients.message(id, Message::Failure, "You are exhausted.");
                    }
                };
            }
        }
        match request {
            StoreRequest::Open => self.open_store(id),
            StoreRequest::Show { target, sorting } => self.show_shelf(id, target, sorting),
            StoreRequest::Buy {
                offer,
                with_tokens,
                answer,
            } => self.buy(id, offer, with_tokens, answer),
            StoreRequest::Describe(number) => {
                let catalog = Arc::clone(&self.world.borrow().catalog);
                let product = catalog.offer(number).and_then(|it| catalog.product_of(it));
                if let Some(product) = product {
                    self.write(id, |writer| {
                        protocol::store_description(writer, number, &product.description);
                    });
                }
            }
            StoreRequest::History { page, lines } => {
                let lines = if lines == 0 { REGULAR_LINES } else { lines };
                let lines = lines.min(MOST_LINES);
                let order = Order::Read { page, lines };
                if self.world.borrow_mut().order(id, order) {
                    self.visits.of(id).reading = (page, lines);
                }
            }
            StoreRequest::Examine(line) => {
                // Its window waits for an answer.
                if !self.world.borrow_mut().order(id, Order::Examine { line }) {
                    self.tell_no_details(id);
                }
            }
            StoreRequest::Give { to, coins } => self.give_coins(id, to, coins),
            StoreRequest::NameHireling {
                name,
                offer,
                hireling,
            } => self.rename_hireling(id, &name, offer, hireling),
            StoreRequest::Watched => {}
        }
    }

    fn write(&self, id: CreatureId, write: impl FnOnce(&mut protocol::Writer)) {
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(write);
        }
    }

    fn tell_trouble(&self, id: CreatureId, about: StoreTrouble, text: &str) {
        self.write(id, |writer| protocol::store_refusal(writer, about, text));
    }

    fn refuse_in_store(&self, id: CreatureId, text: &str) {
        self.tell_trouble(id, StoreTrouble::Network, text);
    }

    fn tell_no_details(&self, id: CreatureId) {
        const NONE: &str = "No transaction details available for this transaction.";
        self.tell_trouble(id, StoreTrouble::History, NONE);
    }

    /// Tells something outside of the store.
    fn show_notice(&self, id: CreatureId, title: &str, text: &str) {
        let dialog = Dialog {
            number: NOTICE,
            title,
            text,
            buttons: &[(SELECT, "Ok")],
            choices: &[],
        };
        self.write(id, |writer| protocol::dialog(writer, &dialog));
    }

    /// What shows on the button of the store, for who has just come.
    pub(super) fn greet_in_store(&mut self, id: CreatureId) {
        let mut world = self.world.borrow_mut();
        // The website may have added some coins.
        world.order(id, Order::Look);
        let (now, catalog) = (now(), &world.catalog);
        let sold = |offer: &&Offer| offer.sale_at(now).is_some();
        let new = |offer: &&Offer| {
            let product = catalog.product_of(offer);
            product.is_some_and(|product| new_until(product.mark, now) > 0)
        };
        let sold = catalog.offers.iter().find(sold);
        let new = catalog.offers.iter().find(new);
        self.write(id, |writer| {
            protocol::store_button(writer, sold.is_some(), new.is_some());
            if let Some(offer) = sold.or(new) {
                protocol::store_featured(writer, offer.number);
            }
        });
    }

    fn open_store(&mut self, id: CreatureId) {
        {
            let mut world = self.world.borrow_mut();
            world.order(id, Order::Look);
            if let Some(session) = self.clients.get().by_player.get_mut(&id) {
                write_entrance(session, &world, id);
            }
        }
        let catalog = Arc::clone(&self.world.borrow().catalog);
        if let Some(page) = catalog.pages.first() {
            let target = StoreTarget::Page {
                name: page.name.to_string(),
                group: String::new(),
            };
            self.show_shelf(id, target, 0);
        }
    }

    fn show_shelf(&mut self, id: CreatureId, target: StoreTarget, sorting: u8) {
        let catalog = Arc::clone(&self.world.borrow().catalog);
        let Some(choice) = choose(&catalog, &target) else {
            if let StoreTarget::Search(text) = target {
                let text = format!("No results found for \"{text}\".");
                self.tell_trouble(id, StoreTrouble::Information, &text);
            }
            return;
        };
        // Scripts look at the world, so they are asked before it is held.
        let mut scripted = HashMap::new();
        for product in &choice.products {
            if let Ware::Script(script) = &product.ware {
                let problem = self.scripts.store_refusal(id, script, self.now());
                if let Some(problem) = problem {
                    scripted.insert(&**script, problem);
                }
            }
        }
        let world = self.world.borrow();
        let refuse = |script: &str| scripted.get(script).cloned();
        let shelf = shelve(&world, id, &catalog, &choice, sorting, &refuse);
        let amounts = shelf.products.iter().flat_map(|product| &product.amounts);
        let shown = amounts.map(|amount| (amount.offer, amount.price)).collect();
        self.write(id, |writer| protocol::store_shelf(writer, &shelf));
        let visit = self.visits.of(id);
        visit.shown = shown;
        visit.page = Some(target);
    }

    /// Why a player cannot buy an offer, from the world or from a script.
    fn store_problem(&self, id: CreatureId, offer: &Offer) -> Option<Text> {
        let (problem, script) = {
            let world = self.world.borrow();
            let product = world.catalog.product_of(offer);
            let script = product.and_then(|product| match &product.ware {
                Ware::Script(script) => Some(script.clone()),
                _ => None,
            });
            let problem = world.store_refusal(id, offer);
            (
                problem.or_else(|| world.delivery_problem(id, offer)),
                script,
            )
        };
        problem.or_else(|| {
            let problem = self.scripts.store_refusal(id, &script?, self.now());
            problem.map(Cow::Owned)
        })
    }

    /// The same, and whether there are coins for it.
    fn coins_problem(&self, id: CreatureId, offer: &Offer, price: u32) -> Option<Text> {
        self.store_problem(id, offer).or_else(|| {
            let world = self.world.borrow();
            let product = world.catalog.product_of(offer);
            let only_transferable = product.is_some_and(|product| product.only_transferable);
            let price = Price {
                coins: price,
                only_transferable,
            };
            let text = match only_transferable {
                true => {
                    "You don't have enough transferable coins. Your purchase has been cancelled."
                }
                false => "You don't have enough coins. Your purchase has been cancelled.",
            };
            let can_pay = world.coins(id).pay(price).is_some();
            (!can_pay).then_some(text.into())
        })
    }

    fn buy(&mut self, id: CreatureId, number: u32, with_tokens: bool, answer: StoreAnswer) {
        const SALE_ENDED: &str = "The sale of this product has ended. Your purchase has been \
                                  cancelled.";
        const CHANGED: &str = "The price of this product has changed. Your purchase has been \
                               cancelled.";
        let catalog = Arc::clone(&self.world.borrow().catalog);
        let offer = catalog.offer(number);
        let Some((offer, product)) = offer.and_then(|it| Some((it, catalog.product_of(it)?)))
        else {
            return self.tell_trouble(id, StoreTrouble::Information, UNAVAILABLE);
        };
        if self.world.borrow().is_paying(id) {
            return self.refuse_in_store(id, BUSY);
        }
        let price = self.world.borrow().store_price(id, offer, now());
        // Nobody pays more than what it was shown.
        let visit = self.visits.of(id);
        let mut shown = visit.shown.iter();
        let seen = shown.find(|(it, _)| *it == number);
        if seen.is_some_and(|&(_, seen)| price > seen) {
            let page = visit.page.clone();
            let text = if offer.sale.is_some() {
                SALE_ENDED
            } else {
                CHANGED
            };
            self.refuse_in_store(id, text);
            if let Some(page) = page {
                self.show_shelf(id, page, 0);
            }
            return;
        }
        if with_tokens {
            return self.buy_with_tokens(id, offer, product, price);
        }
        // Nobody chooses a name outside of a safe place, nor is asked for one.
        if let Some(problem) = self.coins_problem(id, offer, price) {
            return self.refuse_in_store(id, &problem);
        }
        let service = match &product.ware {
            Ware::Service(service) => Some(*service),
            _ => None,
        };
        let asked = match service {
            Some(Service::NameChange) => self.change_name(id, offer, price, answer),
            Some(Service::Hireling) => self.hire(id, offer, price, answer),
            Some(Service::HirelingName) => self.ask_for_name(id, offer),
            Some(Service::HirelingSex) => {
                self.ask_for_hireling(id, offer);
                Ok(())
            }
            Some(Service::MainCharacter) => self.change_main(id, offer, price, answer),
            Some(Service::WorldTransfer) => self.leave_world(id, offer, &answer),
            _ => {
                let told = format!("You have purchased {} for {price} coins.", product.name);
                let goods = match product.ware {
                    Ware::Premium(days) => Wanted::Premium { days },
                    _ => Wanted::InGame,
                };
                let pending = Pending {
                    offer: *offer,
                    price,
                    choice: Choice::None,
                    told,
                };
                self.charge(id, pending, "", goods)
            }
        };
        if let Err(problem) = asked {
            self.refuse_in_store(id, &problem);
        }
    }

    fn buy_with_tokens(&self, id: CreatureId, offer: &Offer, product: &Product, price: u32) {
        const NEVER: &str = "This product cannot be bought with Cosmetic Tokens.";
        if asks(&product.ware) || matches!(product.ware, Ware::Script(_) | Ware::Premium(_)) {
            return self.refuse_in_store(id, NEVER);
        }
        let mut world = self.world.borrow_mut();
        if let Err(problem) = world.buy_with_tokens(id, offer, price) {
            drop(world);
            return self.refuse_in_store(id, &problem);
        }
        world.count_sales(&product.name, 1);
        let spent = i32::try_from(price).unwrap_or(i32::MAX);
        world.order(
            id,
            Order::Note(StoreEntry {
                time: unix_time(),
                currency: COSMETIC_TOKENS,
                amount: -spent,
                description: product.name.to_string(),
                ..StoreEntry::default()
            }),
        );
        let left = world.creature(id).and_then(Creature::player);
        let left = left.map_or(0, Player::cosmetic_tokens);
        drop(world);
        let name = &product.name;
        let told = format!("You have purchased {name} for {price} Cosmetic Tokens.");
        self.write(id, |writer| {
            protocol::cosmetic_tokens(writer, left);
            protocol::store_bought(writer, &told);
        });
    }

    /// Asks the account to pay. `detail` goes after the name in the history.
    fn charge(
        &mut self,
        id: CreatureId,
        pending: Pending,
        detail: &str,
        goods: Wanted,
    ) -> Result<(), Text> {
        let mut world = self.world.borrow_mut();
        let product = world
            .catalog
            .product_of(&pending.offer)
            .ok_or(UNAVAILABLE)?;
        let order = Order::Buy {
            product: product.name.to_string(),
            description: match detail {
                "" => product.name.to_string(),
                detail => format!("{} ({detail})", product.name),
            },
            price: Price {
                coins: pending.price,
                only_transferable: product.only_transferable,
            },
            goods,
        };
        if !world.order(id, order) {
            return Err(BUSY.into());
        }
        self.visits.of(id).pending = Some(pending);
        Ok(())
    }

    fn change_name(
        &mut self,
        id: CreatureId,
        offer: &Offer,
        price: u32,
        answer: StoreAnswer,
    ) -> Result<(), Text> {
        let StoreAnswer::Name(name) = answer else {
            self.write(id, |writer| {
                protocol::store_question(writer, offer.number, &StoreQuestion::Name);
            });
            return Ok(());
        };
        if let Some(problem) = self.world.borrow().name_problem(name.trim_end()) {
            return Err(problem);
        }
        let name = tidy_name(&name);
        let pending = Pending {
            offer: *offer,
            price,
            choice: Choice::None,
            // ASSUMED(15.40): the words are not known.
            told: format!("Your character will be called {name} the next time you log in."),
        };
        self.charge(id, pending, "", Wanted::Name(name))
    }

    fn hire(
        &mut self,
        id: CreatureId,
        offer: &Offer,
        price: u32,
        answer: StoreAnswer,
    ) -> Result<(), Text> {
        let StoreAnswer::Hireling { name, is_male } = answer else {
            self.write(id, |writer| {
                protocol::store_question(writer, offer.number, &StoreQuestion::Hireling);
            });
            return Ok(());
        };
        let catalog = Arc::clone(&self.world.borrow().catalog);
        if let Some(problem) = hireling_name_problem(&name, &catalog.forbidden_names) {
            return Err(problem);
        }
        let name = tidy_name(&name);
        let pending = Pending {
            offer: *offer,
            price,
            told: format!("You have successfully bought {name}"),
            choice: Choice::Hire {
                name: name.clone(),
                is_male,
            },
        };
        self.charge(id, pending, &name, Wanted::InGame)
    }

    /// Asks for the new name of a hireling, and for which one if there are
    /// several.
    fn ask_for_name(&mut self, id: CreatureId, offer: &Offer) -> Result<(), Text> {
        let own = self.world.borrow().hirelings(id);
        let [only] = own.as_slice() else {
            self.ask_for_hireling(id, offer);
            return Ok(());
        };
        if only.is_working {
            return Err(RESTS.into());
        }
        self.visits.of(id).hirelings = (offer.number, vec![only.number]);
        self.write(id, |writer| {
            protocol::ask_hireling_name(writer, offer.number, 0);
        });
        Ok(())
    }

    fn ask_for_hireling(&mut self, id: CreatureId, offer: &Offer) {
        let own = self.world.borrow().hirelings(id);
        let lines = (0..u8::MAX).zip(&own);
        let lines = lines.map(|(index, own)| {
            let name = &own.hireling.name;
            (index, format!("#{} - {name}", index + 1))
        });
        let lines: Vec<_> = lines.collect();
        self.visits.of(id).hirelings = (offer.number, own.iter().map(|it| it.number).collect());
        let dialog = Dialog {
            number: HIRELINGS,
            title: "Choose a Hireling",
            text: "Select a hireling below",
            buttons: &[(SELECT, "Select"), (2, "Cancel")],
            choices: &lines,
        };
        self.write(id, |writer| {
            // The window of the store covers the other one.
            protocol::store_bought(writer, "Close the store window to select the hireling.");
            protocol::dialog(writer, &dialog);
        });
    }

    /// Answers the windows that the store opens. False if it is not of them.
    pub(super) fn act_at_counter(&mut self, id: CreatureId, answer: DialogAnswer) -> bool {
        if answer.number == NOTICE {
            return true;
        }
        if answer.number != HIRELINGS {
            return false;
        }
        if answer.button == SELECT
            && let Err(problem) = self.choose_hireling(id, answer.choice)
        {
            self.show_notice(id, "Error", &problem);
        }
        true
    }

    fn choose_hireling(&mut self, id: CreatureId, choice: u8) -> Result<(), Text> {
        let (number, lamps) = &self.visits.of(id).hirelings;
        let (number, lamp) = (*number, lamps.get(usize::from(choice)).copied());
        let lamp = lamp.ok_or(CHOOSE)?;
        let own = self.world.borrow().hirelings(id);
        let own = own.into_iter().find(|it| it.number == lamp).ok_or(CHOOSE)?;
        if own.is_working {
            return Err(RESTS.into());
        }
        let catalog = Arc::clone(&self.world.borrow().catalog);
        let offer = catalog.offer(number).ok_or(UNAVAILABLE)?;
        let ware = catalog.product_of(offer).map(|product| &product.ware);
        if ware == Some(&Ware::Service(Service::HirelingName)) {
            self.write(id, |writer| {
                protocol::ask_hireling_name(writer, number, choice.into());
            });
            return Ok(());
        }
        let price = self.world.borrow().store_price(id, offer, now());
        if let Some(problem) = self.coins_problem(id, offer, price) {
            return Err(problem);
        }
        let name = &own.hireling.name;
        let pending = Pending {
            offer: *offer,
            price,
            choice: Choice::Reshape(lamp),
            told: String::new(),
        };
        self.charge(id, pending, name, Wanted::InGame)
    }

    fn rename_hireling(&mut self, id: CreatureId, name: &str, number: u32, hireling: u32) {
        let asked = (|| {
            let catalog = Arc::clone(&self.world.borrow().catalog);
            let offer = catalog.offer(number).ok_or(UNAVAILABLE)?;
            let ware = catalog.product_of(offer).map(|product| &product.ware);
            if ware != Some(&Ware::Service(Service::HirelingName)) {
                return Err(UNAVAILABLE.into());
            }
            let (_, lamps) = &self.visits.of(id).hirelings;
            let lamp = usize::try_from(hireling).ok();
            let lamp = lamp.and_then(|it| lamps.get(it)).copied().ok_or(CHOOSE)?;
            let own = self.world.borrow().hirelings(id);
            let own = own.into_iter().find(|it| it.number == lamp).ok_or(CHOOSE)?;
            if own.is_working {
                return Err(RESTS.into());
            }
            if let Some(problem) = hireling_name_problem(name, &catalog.forbidden_names) {
                return Err(problem);
            }
            let price = self.world.borrow().store_price(id, offer, now());
            if let Some(problem) = self.coins_problem(id, offer, price) {
                return Err(problem);
            }
            let (old, name) = (&own.hireling.name, tidy_name(name));
            let pending = Pending {
                offer: *offer,
                price,
                told: format!("Your hireling {old} is now called {name}."),
                choice: Choice::Rename(lamp, name.clone()),
            };
            self.charge(id, pending, &name, Wanted::InGame)
        })();
        if let Err(problem) = asked {
            // Only this one closes the window that says it is being paid.
            self.tell_trouble(id, StoreTrouble::Purchase, &problem);
        }
    }

    fn change_main(
        &mut self,
        id: CreatureId,
        offer: &Offer,
        price: u32,
        answer: StoreAnswer,
    ) -> Result<(), Text> {
        // ASSUMED(15.40): the words of both are not known.
        const NOT_THIS: &str = "You cannot choose this character as your main character.";
        let StoreAnswer::Character(name) = answer else {
            if !self.world.borrow_mut().order(id, Order::Siblings) {
                return Err(BUSY.into());
            }
            self.visits.of(id).siblings = (offer.number, Vec::new());
            return Ok(());
        };
        let known = std::mem::take(&mut self.visits.of(id).siblings.1);
        if !known.contains(&name) {
            return Err(NOT_THIS.into());
        }
        let pending = Pending {
            offer: *offer,
            price,
            choice: Choice::None,
            told: format!("{name} is now your main character."),
        };
        self.charge(id, pending, &name, Wanted::Main(name.clone()))
    }

    fn show_siblings(&mut self, id: CreatureId, siblings: Option<&[Sibling]>) {
        let Some(siblings) = siblings else {
            const NEVER: &str = "The main character cannot be changed on this server.";
            return self.refuse_in_store(id, NEVER);
        };
        let visit = self.visits.of(id);
        let offer = visit.siblings.0;
        visit.siblings.1 = siblings.iter().map(|it| it.name.clone()).collect();
        let world = self.world.borrow();
        let vocations = siblings
            .iter()
            .map(|it| tidy_name(Vocation::name_of(it.vocation)));
        let vocations: Vec<_> = vocations.collect();
        let shown = siblings.iter().zip(&vocations);
        let shown = shown.map(|(sibling, vocation)| StoreSibling {
            name: &sibling.name,
            world: &world.name,
            vocation,
            level: u16::try_from(level_for_experience(sibling.experience)).unwrap_or(u16::MAX),
        });
        let question = StoreQuestion::Character(shown.collect());
        self.write(id, |writer| {
            protocol::store_question(writer, offer, &question)
        });
    }

    /// There is no other world to go to yet: the window tells so, along with
    /// what the character would have to settle, and nothing can be paid.
    fn leave_world(&self, id: CreatureId, offer: &Offer, answer: &StoreAnswer) -> Result<(), Text> {
        const LEADER: u8 = 3;
        if matches!(answer, StoreAnswer::World(_)) {
            return Err("This game world is not available.".into()); // ASSUMED(15.40)
        }
        let world = self.world.borrow();
        let player = world.creature(id).and_then(Creature::player);
        let player = player.ok_or(UNAVAILABLE)?;
        let hindrances = [
            player.skull == Skull::Red,
            player.skull == Skull::Black,
            world
                .guild_rank(id)
                .is_some_and(|rank| rank.level == LEADER),
            world
                .houses()
                .filter_map(House::owner)
                .any(|owner| owner.character == player.character),
            world.offers_coins(player.character),
        ];
        let question = StoreQuestion::World(hindrances);
        self.write(id, |writer| {
            protocol::store_question(writer, offer.number, &question);
        });
        Ok(())
    }

    fn give_coins(&mut self, id: CreatureId, to: String, coins: u32) {
        let mut world = self.world.borrow_mut();
        let own = world.creature(id).map(|it| it.name.to_string());
        let own = own.unwrap_or_default();
        let problem = if coins == 0 || world.coins(id).transferable < coins {
            TOO_FEW_TO_GIVE
        } else if to.trim().eq_ignore_ascii_case(&own) {
            "You can't transfer coins to yourself."
        } else if world.order(
            id,
            Order::Give {
                to: to.clone(),
                coins,
            },
        ) {
            self.visits.of(id).gift = Some((to, coins));
            return;
        } else {
            BUSY
        };
        self.tell_trouble(id, StoreTrouble::Transfer, problem);
    }

    /// Tells a player what became of what it asked for, and gives what it paid.
    pub(super) fn answer_in_store(&mut self, id: CreatureId, reply: &Reply) {
        match reply {
            Reply::Coins => return self.show_coins(id),
            Reply::Page { entries, total } => return self.show_history(id, entries, *total),
            Reply::Details { line, details } => {
                return match details {
                    Some(details) => self.show_details(id, *line, details),
                    None => self.tell_no_details(id),
                };
            }
            Reply::Siblings(siblings) => return self.show_siblings(id, siblings.as_deref()),
            _ => {}
        }
        let visit = self.visits.of(id);
        if let Some((to, coins)) = visit.gift.take() {
            let problem = match reply {
                Reply::Given => {
                    self.show_coins(id);
                    let told = format!("You have transfered {coins} coins to {to} successfully");
                    return self.write(id, |writer| protocol::store_bought(writer, &told));
                }
                Reply::TooFew => TOO_FEW_TO_GIVE,
                Reply::Frozen => FROZEN,
                Reply::Nobody => "We couldn't find that player.",
                Reply::Oneself => "You cannot transfer coin to a character in the same account.",
                _ => WRONG,
            };
            return self.tell_trouble(id, StoreTrouble::Transfer, problem);
        }
        let Some(pending) = visit.pending.take() else {
            return;
        };
        let problem: Text = match reply {
            Reply::Paid => match self.give_paid(id, &pending) {
                Ok(()) => return self.tell_bought(id, &pending),
                Err(problem) => problem,
            },
            Reply::TooFew => {
                "You don't have enough coins. Your purchase has been cancelled.".into()
            }
            Reply::Frozen => FROZEN.into(),
            Reply::NameTaken => "This name is already used, please try again!".into(),
            _ => WRONG.into(),
        };
        self.show_coins(id);
        let about = match pending.choice {
            Choice::Rename(..) => StoreTrouble::Purchase,
            _ => StoreTrouble::Network,
        };
        self.tell_trouble(id, about, &problem);
    }

    fn give_paid(&self, id: CreatureId, pending: &Pending) -> Result<(), Text> {
        let catalog = Arc::clone(&self.world.borrow().catalog);
        let offer = &pending.offer;
        let product = catalog.product_of(offer).ok_or(WRONG)?;
        if let Ware::Script(script) = &product.ware {
            self.scripts
                .deliver(id, script, offer.count, self.now())
                .map_err(|problem| match problem.is_empty() {
                    true => WRONG.into(),
                    false => Cow::Owned(problem),
                })?;
        } else {
            let mut world = self.world.borrow_mut();
            world.deliver_offer(id, offer, &pending.choice)?;
        }
        let mut world = self.world.borrow_mut();
        if world.keep_purchase(id) {
            world.count_sales(&product.name, 1);
        }
        Ok(())
    }

    fn tell_bought(&self, id: CreatureId, pending: &Pending) {
        self.show_coins(id);
        if !pending.told.is_empty() {
            self.write(id, |writer| protocol::store_bought(writer, &pending.told));
        }
    }

    fn show_coins(&self, id: CreatureId) {
        let coins = self.world.borrow().coins(id);
        self.write(id, |writer| protocol::store_coins(writer, coins));
    }

    fn show_history(&mut self, id: CreatureId, entries: &[StoreEntry], total: u32) {
        let (page, lines) = self.visits.of(id).reading;
        if entries.is_empty() {
            const NONE: &str = "You don't have any entries yet.";
            return self.tell_trouble(id, StoreTrouble::History, NONE);
        }
        let trades = [CoinTrade::words(1), CoinTrade::words(-1)];
        let shown = entries.iter().map(|entry| StoreLine {
            number: entry.id,
            time: seconds(entry.time),
            mode: entry.mode,
            amount: entry.amount,
            currency: entry.currency,
            description: &entry.description,
            has_details: trades.contains(&&*entry.description),
        });
        let shown: Vec<_> = shown.collect();
        let pages = total.div_ceil(lines.max(1).into());
        self.write(id, |writer| {
            protocol::store_history(writer, (page, pages), &shown);
        });
    }

    fn show_details(&self, id: CreatureId, line: u32, details: &CoinDetails) {
        let trade = match (details.offer, details.trades.as_slice()) {
            (Some((left, standing)), trades) => {
                let sold = trades.iter();
                let sold = sold.map(|&(time, coins)| (time, coins.unsigned_abs()));
                StoreTrade::InParts {
                    standing,
                    left,
                    sold: sold.collect(),
                }
            }
            (None, &[(time, coins), ..]) => StoreTrade::Single {
                time,
                description: CoinTrade::words(coins),
                coins,
            },
            (None, []) => return self.tell_no_details(id),
        };
        let from = (&*details.character, details.price);
        self.write(id, |writer| {
            protocol::store_trade(writer, line, from, &trade);
        });
    }

    /// What of the catalog no script gives.
    pub(super) fn unscripted_products(&self) -> Vec<String> {
        let catalog = Arc::clone(&self.world.borrow().catalog);
        let products = catalog.products.iter();
        let unknown = products.filter_map(|product| match &product.ware {
            Ware::Script(script) if !self.scripts.sells(script) => {
                Some(format!("{:?}: no script sells {script:?}", product.name))
            }
            _ => None,
        });
        unknown.collect()
    }
}

/// The list of pages, and what the player has to spend.
fn write_entrance(session: &mut Session, world: &World, id: CreatureId) {
    let pages = world.catalog.pages.iter().map(|page| StoreSection {
        name: &page.name,
        icon: &page.icon,
        inside: page.inside.as_deref().unwrap_or(""),
        mark: page.is_new.into(),
    });
    let pages: Vec<_> = pages.collect();
    let player = world.creature(id).and_then(Creature::player);
    let tokens = player.map_or(0, Player::cosmetic_tokens);
    session.write(|writer| {
        protocol::store_sections(writer, &pages);
        protocol::store_coins(writer, world.coins(id));
        protocol::cosmetic_tokens(writer, tokens);
    });
}

fn name_change(catalog: &Catalog) -> Option<&Offer> {
    catalog.selling(|ware| *ware == Ware::Service(Service::NameChange))
}

/// Opens the store where a name is changed.
pub fn write_name_change(session: &mut Session, world: &World, id: CreatureId) {
    write_entrance(session, world, id);
    let catalog = &*world.catalog;
    let target = name_change(catalog).map(|offer| StoreTarget::Offer(offer.number));
    let choice = target.as_ref().and_then(|target| choose(catalog, target));
    if let Some(choice) = choice {
        let shelf = shelve(world, id, catalog, &choice, 0, &|_| None);
        session.write(|writer| protocol::store_shelf(writer, &shelf));
    }
}

pub fn write_name_question(session: &mut Session, world: &World, _: CreatureId) {
    if let Some(offer) = name_change(&world.catalog) {
        session.write(|writer| {
            protocol::store_question(writer, offer.number, &StoreQuestion::Name);
        });
    }
}

/// Whether the client asks for something before it is paid.
const fn asks(ware: &Ware) -> bool {
    matches!(
        ware,
        Ware::Service(
            Service::NameChange
                | Service::Hireling
                | Service::HirelingName
                | Service::HirelingSex
                | Service::MainCharacter
                | Service::WorldTransfer
        )
    )
}

/// What of the catalog a page shows.
struct Chosen<'a> {
    title: &'a str,
    marked: u32,
    group: &'a str,
    products: Vec<&'a Product>,
    is_home: bool,
    is_search: bool,
}

/// Nothing if there is nothing to be shown.
fn choose<'a>(catalog: &'a Catalog, target: &'a StoreTarget) -> Option<Chosen<'a>> {
    let on_page = |page: &'a Page, marked, group| Chosen {
        title: &page.name,
        marked,
        group,
        products: catalog
            .products
            .get(page.products.clone())
            .unwrap_or_default()
            .iter()
            .collect(),
        is_home: false,
        is_search: false,
    };
    let around = |offer: &'a Offer| {
        let page = catalog.page_of(offer)?;
        Some(on_page(page, offer.number, ""))
    };
    match target {
        StoreTarget::KnownPage(number) => {
            let page = catalog.known_page(*number)?;
            Some(on_page(catalog.shown_by(page), 0, ""))
        }
        StoreTarget::Page { name, group } => {
            Some(on_page(catalog.page_named(name)?, 0, group.as_str()))
        }
        StoreTarget::KnownOffer(number) => around(catalog.known_offer(*number)?),
        StoreTarget::Offer(number) => {
            let look = number.checked_sub(kinetix_data::catalog::OUTFIT_OFFERS);
            let look = look.and_then(|look| u16::try_from(look).ok());
            let dress = look.and_then(|look| catalog.dressing(look));
            around(catalog.offer(*number).or(dress)?)
        }
        StoreTarget::Search(text) => {
            let text = text.trim().to_lowercase();
            let mut found = HashSet::new();
            let products = catalog.products.iter().filter(|product| {
                let name = product.name.to_lowercase();
                !text.is_empty() && name.contains(&text) && found.insert(name)
            });
            let products: Vec<_> = products.collect();
            (!products.is_empty()).then_some(Chosen {
                title: "Search",
                marked: 0,
                group: "",
                products,
                is_home: false,
                is_search: true,
            })
        }
        StoreTarget::Home => {
            let products = catalog.products.iter();
            Some(Chosen {
                title: "Home",
                marked: 0,
                group: "",
                products: products.filter(|product| product.is_featured).collect(),
                is_home: true,
                is_search: false,
            })
        }
    }
}

/// Until when a product is new, in Unix time; zero if it is not.
fn new_until(mark: Mark, now: Moment) -> u64 {
    match mark {
        Mark::New(None) => now.unix() + NEW_FOR,
        Mark::New(Some(day)) if now.unix() <= day.end() => day.end(),
        _ => 0,
    }
}

fn look<'a>(
    catalog: &'a Catalog,
    product: &'a Product,
    player: &Player,
    world: &World,
    colors: [u8; 4],
) -> StoreLook<'a> {
    if !product.picture.is_empty() {
        return StoreLook::Picture(&product.picture);
    }
    match &product.ware {
        Ware::Item(it) | Ware::Unique(it) | Ware::Charged(it) | Ware::Cask(it) => {
            StoreLook::Item(*it)
        }
        Ware::Kit(all) => all
            .first()
            .map_or(StoreLook::Picture(""), |&it| StoreLook::Item(it)),
        Ware::Outfit { male, female, .. } | Ware::Addon { male, female, .. } => StoreLook::Outfit {
            look: if player.is_male { *male } else { *female },
            colors,
        },
        Ware::Mount(number) => {
            let mut mounts = world.wardrobe.mounts.iter();
            let mount = mounts.find(|mount| mount.number == *number);
            StoreLook::Mount(mount.map_or(0, |mount| mount.look))
        }
        Ware::Service(Service::Hireling) => StoreLook::Hireling {
            is_male: player.is_male,
            male: HIRELING_LOOKS.0,
            female: HIRELING_LOOKS.1,
            colors,
        },
        // It looks like the first thing in it.
        Ware::Bundle(parts) => {
            let first = parts
                .first()
                .and_then(|part| catalog.offers.get(part.offer));
            let first = first.and_then(|offer| catalog.product_of(offer));
            match first {
                Some(first) if !matches!(first.ware, Ware::Bundle(_)) => {
                    look(catalog, first, player, world, colors)
                }
                _ => StoreLook::Picture(""),
            }
        }
        _ => StoreLook::Picture(""),
    }
}

/// A page as a player sees it. `refuse` answers for what scripts sell.
fn shelve<'a>(
    world: &World,
    id: CreatureId,
    catalog: &'a Catalog,
    chosen: &Chosen<'a>,
    sorting: u8,
    refuse: &dyn Fn(&str) -> Option<String>,
) -> StoreShelf<'a> {
    let now = now();
    let mut shelf = StoreShelf {
        title: chosen.title,
        marked: chosen.marked,
        sorting,
        groups: Vec::new(),
        group: chosen.group,
        refusals: Vec::new(),
        products: Vec::new(),
        end: StoreEnd::Nothing,
    };
    if chosen.is_search {
        shelf.end = StoreEnd::Search { has_more: false };
    } else if chosen.is_home {
        let banners = catalog.banners.iter().map(|banner| StoreBanner {
            image: &banner.image,
            offer: banner.offer,
        });
        shelf.end = StoreEnd::Banners(banners.collect(), catalog.banner_seconds);
    }
    let Some(creature) = world.creature(id) else {
        return shelf;
    };
    let Some(player) = creature.player() else {
        return shelf;
    };
    let colors = creature.outfit.colors;
    for &product in &chosen.products {
        // Nobody asks for what the owner of the server does not use.
        let is_pass = matches!(
            product.ware,
            Ware::Service(Service::BattlePass | Service::BattlePassLevel)
        );
        if is_pass && !world.passes.enabled {
            continue;
        }
        let group = &*product.group;
        if !group.is_empty() && !chosen.is_home && !shelf.groups.contains(&group) {
            shelf.groups.push(group);
        }
        let until = new_until(product.mark, now);
        let mark = match product.mark {
            Mark::Limited => 3,
            _ => u8::from(until > 0),
        };
        let mut amounts = Vec::new();
        for offer in catalog.offers_of(product) {
            let problem = world
                .store_refusal(id, offer)
                .or_else(|| match &product.ware {
                    Ware::Script(script) => refuse(script).map(Cow::Owned),
                    _ => None,
                });
            let refusal = problem.map(|problem| {
                let known = shelf.refusals.iter().position(|it| *it == problem);
                known.unwrap_or_else(|| {
                    shelf.refusals.push(problem.into_owned());
                    shelf.refusals.len() - 1
                })
            });
            amounts.push(StoreAmount {
                offer: offer.number,
                count: offer.count.max(1),
                price: world.store_price(id, offer, now),
                refusal: refusal.and_then(|index| u16::try_from(index).ok()),
                mark,
                sale: offer
                    .sale_at(now)
                    .map(|sale| (seconds(sale.end(now)), offer.price)),
                takes_tokens: offer.takes_tokens,
            });
        }
        let parts = match &product.ware {
            Ware::Bundle(parts) => &**parts,
            _ => &[],
        };
        let contents = parts.iter().filter_map(|part| {
            let inside = catalog.product_of(catalog.offers.get(part.offer)?)?;
            Some((&*part.name, look(catalog, inside, player, world, colors)))
        });
        shelf.products.push(StoreProduct {
            name: &product.name,
            amounts,
            look: look(catalog, product, player, world, colors),
            group,
            popularity: u16::try_from(world.sales(&product.name)).unwrap_or(u16::MAX),
            new_until: seconds(until),
            asks: asks(&product.ware),
            contents: contents.collect(),
        });
    }
    shelf
}
