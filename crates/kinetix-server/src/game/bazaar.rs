// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window that puts a character on sale, and the clock that closes the
//! sales.
//!
//! What was chosen is looked at again when it is confirmed. The character
//! leaves the world in that same moment, saved, and only then it is put on
//! sale: nothing it has can change hands in between.

use std::collections::HashMap;

use kinetix_data::bazaar::BazaarRules;
use kinetix_db::{Closed, Highlight, Listed, Listing, LoadError, Outlook};
use kinetix_game::{Creature, CreatureId, Proposal, Realm, SellerFacts, World};
use kinetix_protocol::{self as protocol, ArgumentGroup, BazaarRequest, BazaarView, RawSetup};
use tokio::task::{JoinError, JoinSet};
use tracing::{debug, error, info, warn};

use super::{Game, market::ware, session::Session, unix_time, view::client_vocation};

/// Milliseconds between two looks at what a player chose, each of which asks
/// the database.
const PACE: u64 = 500;
/// How often the sales are looked at, in milliseconds.
const EVERY: u64 = 60_000;
/// Kinds of items shown. More would not fit in a message.
const MOST_SHOWN: usize = 5_000;

const UNAVAILABLE: &str = "The Character Auction is not available at the moment.";
const TOO_FAST: &str = "You are exhausted.";

/// What an answer of the database is for.
#[derive(Debug)]
pub enum Purpose {
    Conditions,
    Check(Proposal),
    Confirm(Proposal),
}

pub type Asked = (CreatureId, Purpose, Result<Outlook, LoadError>);

/// A character that left to be sold. Its client waits.
pub struct Farewell {
    account: u32,
    character: u32,
    session: Option<Session>,
    listed: Result<Listed, LoadError>,
}

#[derive(Debug, Default)]
struct Visit {
    /// When it may ask again for the conditions, for its goods and for a look
    /// at what it chose.
    conditions_at: u64,
    goods_at: u64,
    choice_at: u64,
    /// Its conditions are on their way.
    awaits_conditions: bool,
    /// It asked for its goods, which come after them.
    wants_goods: bool,
}

#[derive(Default)]
pub struct Bazaar {
    visits: HashMap<CreatureId, Visit>,
    asked: JoinSet<Asked>,
    leaving: JoinSet<Box<Farewell>>,
    closing: JoinSet<Result<Closed, LoadError>>,
    close_at: u64,
    /// Why a character is not on sale after all, to be told when it is back.
    failed: HashMap<u32, &'static str>,
}

/// Something of the bazaar came to an end.
pub enum News {
    Asked(Result<Asked, JoinError>),
    Left(Result<Box<Farewell>, JoinError>),
    Closed(Result<Result<Closed, LoadError>, JoinError>),
}

impl Bazaar {
    pub fn forget(&mut self, id: CreatureId) {
        self.visits.remove(&id);
    }

    /// Lets everyone ask at once again.
    #[cfg(test)]
    pub fn rest(&mut self) {
        let visits = self.visits.values_mut();
        visits.for_each(|visit| {
            visit.conditions_at = 0;
            visit.goods_at = 0;
            visit.choice_at = 0;
        });
    }

    /// Waits for the next news. Never ends while there is nothing to wait for.
    pub async fn next(&mut self) -> News {
        tokio::select! {
            Some(asked) = self.asked.join_next() => News::Asked(asked),
            Some(left) = self.leaving.join_next() => News::Left(left),
            Some(closed) = self.closing.join_next() => News::Closed(closed),
            else => std::future::pending().await,
        }
    }
}

fn facts(outlook: &Outlook) -> SellerFacts {
    SellerFacts {
        has_open_auction: outlook.has_open_auction,
        transferable_coins: outlook.coins.transferable,
        is_leaving_for_good: outlook.is_leaving_for_good,
        awaits_purchase: outlook.awaits_purchase,
    }
}

/// ASSUMED(15.40): the numbers of the worlds in the rankings; the client only
/// picks an icon and a text with it.
const fn world_type(realm: Realm) -> u8 {
    match realm {
        Realm::Open => 0,
        Realm::Optional => 1,
        Realm::Hardcore => 2,
        Realm::RetroOpen => 3,
        Realm::RetroHardcore => 4,
    }
}

fn seconds(time: u64) -> u32 {
    u32::try_from(time).unwrap_or(u32::MAX)
}

fn fee_of(rules: &BazaarRules) -> u16 {
    u16::try_from(rules.fee).unwrap_or(u16::MAX)
}

impl Game {
    pub(super) fn act_in_bazaar(&mut self, id: CreatureId, request: BazaarRequest) {
        let now = self.now();
        let purpose = match &request {
            BazaarRequest::AskGoods => {
                let visit = self.bazaar.visits.entry(id).or_default();
                if visit.awaits_conditions {
                    visit.wants_goods = true;
                } else if now >= visit.goods_at {
                    visit.goods_at = now + PACE;
                    self.show_goods(id);
                }
                return;
            }
            BazaarRequest::AskConditions => {
                let visit = self.bazaar.visits.entry(id).or_default();
                if visit.awaits_conditions || now < visit.conditions_at {
                    return;
                }
                visit.conditions_at = now + PACE;
                visit.awaits_conditions = true;
                Purpose::Conditions
            }
            BazaarRequest::Check(raw) | BazaarRequest::Confirm(raw) => {
                let visit = self.bazaar.visits.entry(id).or_default();
                if now < visit.choice_at {
                    return self.tell_problems(id, &[TOO_FAST.into()]);
                }
                visit.choice_at = now + PACE;
                let Some(proposal) = self.understand(raw) else {
                    return self.tell_problems(id, &[UNAVAILABLE.into()]);
                };
                match request {
                    BazaarRequest::Confirm(_) => Purpose::Confirm(proposal),
                    _ => Purpose::Check(proposal),
                }
            }
        };
        let world = self.world.borrow();
        let player = world.creature(id).and_then(Creature::player);
        let Some((account, character)) = player.map(|it| (it.account, it.character)) else {
            return;
        };
        // What it bought is only known to be delivered once it is saved.
        let saves = player.is_some_and(kinetix_game::Player::has_unsaved_purchase);
        drop(world);
        if saves {
            self.save(id, false);
        }
        let outlook = self.storage.sale_outlook(account, character);
        self.bazaar
            .asked
            .spawn(async move { (id, purpose, outlook.await) });
    }

    fn understand(&self, raw: &RawSetup) -> Option<Proposal> {
        let world = self.world.borrow();
        let read = raw.read(|type_id| ware(&world, type_id, 0).tier.is_some());
        match read {
            Ok(setup) => Some(Proposal {
                start_bid: setup.start_bid,
                end_at: setup.end_at.into(),
                items: setup.items,
                store_items: setup.store_items,
                arguments: setup.arguments,
            }),
            Err(problem) => {
                debug!("a sale was not understood: {problem}");
                None
            }
        }
    }

    fn tell_problems(&self, id: CreatureId, problems: &[String]) {
        let fee = self.world.borrow().bazaar.as_ref().map_or(0, fee_of);
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| protocol::bazaar_checked(writer, fee, problems));
        }
    }

    pub(super) fn hear_of_bazaar(&mut self, news: News) {
        match news {
            News::Asked(Ok(asked)) => self.answer_in_bazaar(asked),
            News::Left(Ok(farewell)) => self.finish_farewell(*farewell),
            News::Closed(Ok(Ok(closed))) => self.note_sales(closed),
            News::Closed(Ok(Err(problem))) => {
                warn!("the sales of characters could not be looked at: {problem}");
            }
            News::Asked(Err(problem)) | News::Left(Err(problem)) | News::Closed(Err(problem)) => {
                error!("something of the bazaar was lost: {problem}");
            }
        }
    }

    fn answer_in_bazaar(&mut self, (id, purpose, outlook): Asked) {
        if self.world.borrow().creature(id).is_none() {
            return;
        }
        let outlook = outlook.unwrap_or_else(|problem| {
            warn!("what a sale needs could not be read: {problem}");
            Outlook::default()
        });
        let rules = self.world.borrow().bazaar.filter(|_| outlook.is_offered);
        let proposal = match purpose {
            Purpose::Conditions => {
                self.show_conditions(id, rules.as_ref(), &outlook);
                let visit = self.bazaar.visits.entry(id).or_default();
                visit.awaits_conditions = false;
                if std::mem::take(&mut visit.wants_goods) {
                    self.show_goods(id);
                }
                return;
            }
            Purpose::Check(ref proposal) | Purpose::Confirm(ref proposal) => proposal,
        };
        let Some(rules) = rules else {
            return self.tell_problems(id, &[UNAVAILABLE.into()]);
        };
        let world = self.world.borrow();
        let conditions = world.sale_conditions(id, &rules, facts(&outlook));
        let mut problems: Vec<_> = conditions
            .into_iter()
            .filter(|(_, is_met)| !is_met)
            .map(|(text, _)| format!("Condition not fulfilled: {text}"))
            .collect();
        let announced = world.weigh_proposal(id, &rules, proposal);
        let listing = match announced {
            Ok(announced) => listing(&world, id, (&rules, proposal), announced),
            Err(more) => {
                problems.extend(more);
                None
            }
        };
        drop(world);
        match (purpose, listing) {
            (Purpose::Confirm(_), Some(listing)) if problems.is_empty() => {
                self.leave_to_be_sold(id, listing);
            }
            _ => self.tell_problems(id, &problems),
        }
    }

    fn show_conditions(&self, id: CreatureId, rules: Option<&BazaarRules>, outlook: &Outlook) {
        let world = self.world.borrow();
        let Some(creature) = world.creature(id) else {
            return;
        };
        let Some(player) = creature.player() else {
            return;
        };
        let (ends, minimum_bid, conditions) = match rules {
            Some(rules) => (
                world.sale_times(rules).ends.map(seconds),
                rules.minimum_bid,
                world.sale_conditions(id, rules, facts(outlook)),
            ),
            None => ([0; 2], 0, vec![(UNAVAILABLE.to_owned(), false)]),
        };
        let view = BazaarView {
            name: &creature.name,
            level: u16::try_from(player.level).unwrap_or(u16::MAX),
            vocation: client_vocation(player.vocation),
            outfit: creature.outfit,
            world_type: world_type(world.realm),
            ends,
            minimum_bid,
            conditions: &conditions,
        };
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| protocol::bazaar(writer, &view));
        }
    }

    /// Everything a character may be announced with.
    fn show_goods(&self, id: CreatureId) {
        let world = self.world.borrow();
        let mut clients = self.clients.get();
        let Some(session) = clients.by_player.get_mut(&id) else {
            return;
        };
        for (of_store, all) in [false, true].into_iter().zip(world.sale_items(id)) {
            let all = all.into_iter().take(MOST_SHOWN);
            let items = all.map(|(type_id, tier, amount)| (ware(&world, type_id, tier), amount));
            let items: Vec<_> = items.collect();
            session.write(|writer| protocol::bazaar_items(writer, of_store, &items));
        }
        let known = world.sale_arguments(id);
        let groups = known.iter().map(|group| ArgumentGroup {
            category: group.category,
            name: group.name,
            arguments: group.all.iter().map(|it| (it.id, &*it.text)).collect(),
        });
        let groups: Vec<_> = groups.collect();
        session.write(|writer| protocol::bazaar_arguments(writer, &groups));
    }

    fn leave_to_be_sold(&mut self, id: CreatureId, listing: Listing) {
        let (account, character) = (listing.account, listing.character);
        // Also saves it. What is asked next waits for that.
        let session = self.remove(id);
        let listed = self.storage.list(listing);
        self.bazaar.leaving.spawn(async move {
            Box::new(Farewell {
                account,
                character,
                session,
                listed: listed.await,
            })
        });
    }

    fn finish_farewell(&mut self, farewell: Farewell) {
        let Farewell {
            account,
            character,
            session,
            listed,
        } = farewell;
        let failure = match listed {
            Ok(Listed::Done) => {
                info!("character {character} of account {account} is on sale");
                None
            }
            Ok(Listed::TooFewCoins) => {
                Some("Your character is not on sale: there were not enough Tibia Coins.")
            }
            Ok(Listed::AnotherOpen) => {
                Some("Your character is not on sale: your account has another open auction.")
            }
            Ok(Listed::Frozen) => Some(
                "Your character is not on sale: your account is frozen while our team looks \
                 into it.",
            ),
            Ok(Listed::Refused) => Some("Your character is not on sale. Please try again."),
            Err(problem) => {
                warn!("character {character} could not be put on sale: {problem}");
                Some("Your character is not on sale. Please try again later.")
            }
        };
        if let Some(failure) = failure {
            self.bazaar.failed.insert(character, failure);
        }
        match session {
            Some(session) if failure.is_none() => session.end_to_be_sold(),
            Some(session) => session.end(),
            None => {}
        }
    }

    /// Tells who just came why its character is not on sale.
    pub(super) fn explain_failed_sale(&mut self, id: CreatureId, character: u32) {
        if let Some(why) = self.bazaar.failed.remove(&character) {
            self.notify(id, why);
        }
    }

    /// Looks now and then at the sales whose time has come.
    pub(super) fn close_sales(&mut self, now: u64) {
        if now < self.bazaar.close_at || !self.bazaar.closing.is_empty() {
            return;
        }
        self.bazaar.close_at = now + EVERY;
        let closing = self.storage.close_sales(unix_time());
        self.bazaar.closing.spawn(closing);
    }

    fn note_sales(&mut self, closed: Closed) {
        self.world.borrow_mut().set_sold_lately(closed.lately);
        for &character in &closed.sold {
            let mut world = self.world.borrow_mut();
            world.divorce(character);
            world.forget_sold_character(character);
        }
        for &account in &closed.accounts {
            self.look_again(account);
        }
        self.hear_who_leads(closed.contests);
        self.tell_of_sales(&closed.notices);
    }

    /// Lets who is leaving to be sold hear of it before the server closes.
    pub(super) async fn finish_bazaar(&mut self) {
        while let Some(left) = self.bazaar.leaving.join_next().await {
            self.hear_of_bazaar(News::Left(left));
        }
        while let Some(closed) = self.bazaar.closing.join_next().await {
            self.hear_of_bazaar(News::Closed(closed));
        }
    }
}

fn listing(
    world: &World,
    id: CreatureId,
    (rules, proposal): (&BazaarRules, &Proposal),
    announced: kinetix_game::Announcement,
) -> Option<Listing> {
    let player = world.creature(id)?.player()?;
    let items = announced.items.into_iter();
    let items = items.map(|(type_id, tier, amount)| Highlight::Item {
        type_id,
        tier,
        amount,
    });
    let store = announced.store_items.into_iter();
    let store = store.map(|(type_id, _, amount)| Highlight::StoreItem { type_id, amount });
    let texts = announced.arguments.into_iter();
    let texts = texts.map(|argument| Highlight::Text {
        id: argument.id,
        text: argument.text,
    });
    Some(Listing {
        account: player.account,
        character: player.character,
        fee: rules.fee,
        commission_percent: rules.commission_percent,
        start_bid: proposal.start_bid,
        start_at: world.sale_times(rules).start,
        end_at: proposal.end_at,
        highlights: items.chain(store).chain(texts).collect(),
    })
}
