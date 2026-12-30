// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window about characters on sale, which only OTClient has. Who is on
//! sale is remembered here, so that looking through it does not ask the
//! database. All else does, one thing at a time for each player.

use std::rc::Rc;

use kinetix_core::{Range, SaleFilter, SaleSection};
use kinetix_db::{
    Bid, BidAnswer, Character, LoadError, OpenSales, Past, Placed, SalePage, Shelf, Watched,
    Withdrawal,
};
use kinetix_game::{Creature, CreatureId, Dossier, Order, experience_for_level};
use kinetix_protocol::{SaleRequest, WindowAnswer, sale_answer};
use tokio::task::{JoinError, JoinSet};
use tracing::{error, warn};

use super::{
    Game,
    allowance::Allowance,
    character::creature_from,
    sale_news::Contests,
    sale_pages::{self as pages, Showcase},
    session::Session,
    unix_time,
};

/// How long what is remembered is good for, in milliseconds. It is only read
/// again if someone asks for it.
const FRESH: u64 = 5_000;

/// Characters whose details are remembered, and for how long after they were
/// read, in milliseconds. They do not change while on sale.
const MOST_DOSSIERS: usize = 24;
const DOSSIER_KEPT: u64 = 10 * 60_000;

/// How much a client asks about sales.
#[derive(Debug, Default)]
pub struct SaleWindow {
    pub allowance: Allowance,
    /// Whether it waits for something of the database.
    is_waiting: bool,
}

/// What the database answered a player.
pub enum Found {
    /// Which of those shelves, and the page asked for.
    Page(Shelf, u32, Option<SalePage>),
    /// Which part of the details was asked for.
    Character(Wanted, Option<Box<Character>>),
    Stars(Option<Vec<u32>>),
    Bid(u32, BidAnswer),
    Withdrawn(u32, Withdrawal),
    Watched(u32, bool, Watched),
}

/// A page of a section of what the character of an auction has.
#[derive(Clone, Debug)]
pub struct Wanted {
    pub auction: u32,
    pub section: SaleSection,
    pub page: u32,
    pub search: Box<str>,
}

pub struct Answered {
    id: CreatureId,
    account: u32,
    verb: &'static str,
    found: Result<Found, LoadError>,
}

/// Who asked for a list, for which page of it.
type Waiting = (CreatureId, u32, SaleFilter);

#[derive(Default)]
pub struct Sales {
    showcase: Showcase,
    /// Until when it is good, and whether something changed since it was read.
    fresh_until: u64,
    is_outdated: bool,
    reading: JoinSet<Result<Option<OpenSales>, LoadError>>,
    waiting: Vec<Waiting>,
    asked: JoinSet<Answered>,
    pub(super) contests: Contests,
    /// By auction, with when each was read, the last one looked at at the end.
    dossiers: Vec<(u32, u64, Rc<Dossier>)>,
}

/// Something of the sales came from the database.
pub enum News {
    Read(Result<Result<Option<OpenSales>, LoadError>, JoinError>),
    Answered(Result<Answered, JoinError>),
}

impl Sales {
    /// Waits for the next news. Never ends while there is nothing to wait for.
    pub async fn next(&mut self) -> News {
        tokio::select! {
            Some(read) = self.reading.join_next() => News::Read(read),
            Some(answered) = self.asked.join_next() => News::Answered(answered),
            else => std::future::pending().await,
        }
    }

    pub(super) fn dossier(&mut self, auction: u32, now: u64) -> Option<Rc<Dossier>> {
        self.dossiers
            .retain(|(_, read_at, _)| now < read_at + DOSSIER_KEPT);
        let mut known = self.dossiers.iter();
        let found = known.position(|(known, ..)| *known == auction)?;
        let entry = self.dossiers.remove(found);
        let dossier = Rc::clone(&entry.2);
        self.dossiers.push(entry);
        Some(dossier)
    }

    pub(super) fn remember(&mut self, auction: u32, now: u64, dossier: &Rc<Dossier>) {
        self.dossiers.retain(|(known, ..)| *known != auction);
        if self.dossiers.len() >= MOST_DOSSIERS {
            self.dossiers.remove(0);
        }
        self.dossiers.push((auction, now, Rc::clone(dossier)));
    }
}

/// The owner of the server does not want it, or the website has none.
const DISABLED: &str = "disabled";
const UNAVAILABLE: &str = "unavailable";
/// The client asks too much, or the database does not answer.
const BUSY: &str = "busy";
const LATER: &str = "later";

fn problem(verb: &str, key: &str) -> WindowAnswer {
    let mut answer = WindowAnswer::new("problem");
    answer.field(verb).field(key);
    answer
}

/// The least experience with these levels, and the first that is too much. The
/// database knows no levels.
fn experience_of([least, most]: Range) -> [u64; 2] {
    let above = match most {
        0 => 0,
        most => experience_for_level(most.saturating_add(1)),
    };
    [experience_for_level(least), above]
}

impl Game {
    /// Whoever has just come learns whether the window is there at all.
    pub(super) fn greet_sale_window(&self, session: &mut Session) {
        let rules = pages::rules(self.world.borrow().bazaar.as_ref());
        session.write(|writer| sale_answer(writer, &rules));
    }

    fn answer_sale(&self, id: CreatureId, answer: &WindowAnswer) {
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| sale_answer(writer, answer));
        }
    }

    pub(super) fn act_on_sale(&mut self, id: CreatureId, request: SaleRequest) {
        let verb = request.verb();
        if let Err(key) = self.admit(id, &request) {
            if let Some(key) = key {
                self.answer_sale(id, &problem(verb, key));
            }
            return;
        }
        let account = {
            let mut world = self.world.borrow_mut();
            if matches!(
                request,
                SaleRequest::Bid { .. } | SaleRequest::Withdraw(_) | SaleRequest::Watch { .. }
            ) {
                world.note_activity(id);
            }
            let player = world.creature(id).and_then(Creature::player);
            player.map(|player| player.account)
        };
        let Some(account) = account else {
            return self.stop_waiting(id);
        };
        let (shelf, page) = match request {
            SaleRequest::List { page, filter } => return self.list_sales(id, page, filter),
            SaleRequest::History {
                page,
                ending,
                filter,
            } => {
                let past = Past {
                    ending,
                    experience: experience_of(filter.level),
                    filter,
                };
                (Shelf::History(Box::new(past)), page)
            }
            SaleRequest::Mine(page) => (Shelf::Mine, page),
            SaleRequest::Bids(page) => (Shelf::Bids, page),
            SaleRequest::Watched(page) => (Shelf::Watched, page),
            SaleRequest::Auction(auction) => (Shelf::One(auction), 0),
            SaleRequest::Details {
                auction,
                section,
                page,
                search,
            } => {
                let wanted = Wanted {
                    auction,
                    section,
                    page,
                    search,
                };
                let now = self.now();
                if let Some(dossier) = self.sales.dossier(auction, now) {
                    self.stop_waiting(id);
                    let answer = self.tell_details(&wanted, &dossier);
                    return self.answer_sale(id, &answer);
                }
                let found = self.storage.sale_character(auction);
                return self.ask_sale((id, account, verb), async move {
                    let character = found.await?.map(Box::new);
                    Ok(Found::Character(wanted, character))
                });
            }
            SaleRequest::Stars => {
                // Asked for as the window opens. A bid on the website may have
                // changed the coins that it shows.
                self.world.borrow_mut().order(id, Order::Look);
                let found = self.storage.watched_sales(account);
                return self.ask_sale((id, account, verb), async { found.await.map(Found::Stars) });
            }
            SaleRequest::Bid { auction, limit } => {
                let bid = Bid {
                    account,
                    auction,
                    limit,
                };
                let found = self.storage.bid(bid, unix_time());
                return self.ask_sale((id, account, verb), async move {
                    found.await.map(|answer| Found::Bid(auction, answer))
                });
            }
            SaleRequest::Withdraw(auction) => {
                let found = self.storage.withdraw(account, auction, unix_time());
                return self.ask_sale((id, account, verb), async move {
                    found.await.map(|answer| Found::Withdrawn(auction, answer))
                });
            }
            SaleRequest::Watch { auction, watches } => {
                let found = self.storage.watch_sale((account, auction), watches);
                return self.ask_sale((id, account, verb), async move {
                    let answer = found.await?;
                    Ok(Found::Watched(auction, watches, answer))
                });
            }
        };
        let asked = (page, pages::PAGE);
        let found = self
            .storage
            .sale_shelf((account, shelf.clone()), asked, unix_time());
        self.ask_sale((id, account, verb), async move {
            found.await.map(|found| Found::Page(shelf, page, found))
        });
    }

    /// Whether a request may go on, which then waits for an answer. Otherwise
    /// why not, or nothing for who is not answered at all.
    fn admit(&self, id: CreatureId, request: &SaleRequest) -> Result<(), Option<&'static str>> {
        let now = self.now();
        let rules = self.world.borrow().bazaar;
        let mut clients = self.clients.get();
        let session = clients.by_player.get_mut(&id);
        let session = session.filter(|session| session.extended).ok_or(None)?;
        if !session.sale_window.allowance.take(now) {
            return Err(Some(BUSY));
        }
        let is_bid = matches!(request, SaleRequest::Bid { .. });
        // The client may be one that does not care for what it was told.
        if !rules.is_some_and(|rules| rules.window && (rules.bids || !is_bid)) {
            return Err(Some(DISABLED));
        }
        if std::mem::replace(&mut session.sale_window.is_waiting, true) {
            return Err(Some(BUSY));
        }
        Ok(())
    }

    fn stop_waiting(&self, id: CreatureId) {
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.sale_window.is_waiting = false;
        }
    }

    fn ask_sale(
        &mut self,
        (id, account, verb): (CreatureId, u32, &'static str),
        found: impl Future<Output = Result<Found, LoadError>> + Send + 'static,
    ) {
        self.sales.asked.spawn(async move {
            Answered {
                id,
                account,
                verb,
                found: found.await,
            }
        });
    }

    fn tell_details(&self, wanted: &Wanted, dossier: &Dossier) -> WindowAnswer {
        let world = self.world.borrow();
        pages::details(wanted, dossier, world.item_types(), unix_time())
    }

    /// What a character has, read just now. Nothing if it is not on sale any
    /// more, or if it plays.
    fn look_into(&mut self, auction: u32, mut character: Character) -> Option<Rc<Dossier>> {
        let items = std::mem::take(&mut character.items);
        let creature = creature_from(&character, unix_time());
        let dossier = self.world.borrow_mut().appraise(creature, items)?;
        let dossier = Rc::new(dossier);
        let now = self.now();
        self.sales.remember(auction, now, &dossier);
        Some(dossier)
    }

    fn list_sales(&mut self, id: CreatureId, page: u32, filter: SaleFilter) {
        if self.sales.reading.is_empty()
            && !self.sales.is_outdated
            && self.now() < self.sales.fresh_until
        {
            return self.show_sales(&(id, page, filter));
        }
        self.sales.waiting.push((id, page, filter));
        self.read_sales();
    }

    fn read_sales(&mut self) {
        if !self.sales.reading.is_empty() {
            return;
        }
        self.sales.is_outdated = false;
        let known = self.sales.showcase.known();
        let read = self.storage.open_sales(known, unix_time());
        self.sales.reading.spawn(read);
    }

    fn show_sales(&self, (id, page, filter): &Waiting) {
        self.stop_waiting(*id);
        let account = {
            let world = self.world.borrow();
            let player = world.creature(*id).and_then(Creature::player);
            player.map(|player| player.account)
        };
        if let Some(account) = account {
            let showcase = &self.sales.showcase;
            let answer = pages::list(showcase, account, (*page, filter), unix_time());
            self.answer_sale(*id, &answer);
        }
    }

    pub(super) fn hear_of_sales(&mut self, news: News) {
        match news {
            News::Read(Ok(read)) => self.finish_reading_sales(read),
            News::Answered(Ok(answered)) => self.finish_sale_answer(answered),
            News::Read(Err(why)) => {
                error!("reading who is on sale crashed: {why}");
                self.refuse_lists(LATER);
            }
            News::Answered(Err(why)) => error!("an answer about a sale was lost: {why}"),
        }
    }

    fn finish_reading_sales(&mut self, read: Result<Option<OpenSales>, LoadError>) {
        match read {
            Ok(Some(open)) => {
                let world = self.world.borrow();
                self.sales.showcase.update(open, world.item_types());
                drop(world);
                self.sales.fresh_until = self.now() + FRESH;
                // What changed meanwhile may not be in it.
                if self.sales.is_outdated && !self.sales.waiting.is_empty() {
                    return self.read_sales();
                }
                for waiting in std::mem::take(&mut self.sales.waiting) {
                    self.show_sales(&waiting);
                }
            }
            Ok(None) => self.refuse_lists(UNAVAILABLE),
            Err(why) => {
                warn!("could not read who is on sale: {why}");
                self.refuse_lists(LATER);
            }
        }
    }

    fn refuse_lists(&mut self, key: &str) {
        for (id, ..) in std::mem::take(&mut self.sales.waiting) {
            self.stop_waiting(id);
            self.answer_sale(id, &problem("list", key));
        }
    }

    fn finish_sale_answer(&mut self, answered: Answered) {
        let Answered {
            id,
            account,
            verb,
            found,
        } = answered;
        self.stop_waiting(id);
        let refused = |key| problem(verb, key);
        let answer = match found {
            Ok(Found::Page(shelf, page, Some(found))) => match (shelf, found.0.first()) {
                (Shelf::One(_), None) => refused("unknown"),
                _ => pages::shelf(verb, account, (page, found), unix_time()),
            },
            Ok(Found::Page(_, _, None) | Found::Stars(None)) => refused(UNAVAILABLE),
            Ok(Found::Character(wanted, character)) => {
                let character = character.map(|it| *it);
                let dossier = character.and_then(|it| self.look_into(wanted.auction, it));
                match dossier {
                    Some(dossier) => self.tell_details(&wanted, &dossier),
                    None => refused("closed"),
                }
            }
            Ok(Found::Stars(Some(stars))) => pages::stars(&stars),
            Ok(Found::Bid(auction, answer)) => {
                if let BidAnswer::Placed(placed) = answer {
                    self.note_bid(account, auction, placed);
                }
                pages::bid(verb, auction, answer)
            }
            Ok(Found::Withdrawn(auction, answer)) => {
                if let Withdrawal::Done { .. } = answer {
                    self.sales.is_outdated = true;
                    self.look_again(account);
                }
                pages::withdrawn(verb, auction, answer)
            }
            Ok(Found::Watched(auction, watches, answer)) => {
                pages::watched(verb, (auction, watches), answer)
            }
            Err(why) => {
                warn!("could not answer about a sale: {why}");
                refused(LATER)
            }
        };
        self.answer_sale(id, &answer);
    }

    /// Both who bid and who was outbid have other coins now.
    fn note_bid(&mut self, account: u32, auction: u32, placed: Placed) {
        self.sales.is_outdated = true;
        self.look_again(account);
        if let Some(outbid) = placed.outbid {
            self.look_again(outbid);
        }
        self.tell_of_bid(account, auction, placed);
    }
}
