// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window in which guilds are run: it answers what is asked for and tells
//! those who have it open that something changed.

use kinetix_core::{GuildNews, GuildPerson, PastWar};
use kinetix_data::guilds::GuildRules;
use kinetix_db::{Known, LoadError};
use kinetix_game::{Creature, CreatureId, GuildProblem};
use kinetix_protocol::{GuildAnswer, GuildRequest, guild_answer};
use tokio::task::{JoinError, JoinSet};
use tracing::{error, warn};

use super::{Game, friends::MOST_SOUGHT, guild_pages as pages, mail::Sought, session::Session};

/// Requests a client may make at once, and how long it takes until it may make
/// one more, in milliseconds. Opening the window takes a few.
const MOST_AT_ONCE: u64 = 15;
const ONE_EVERY: u64 = 150;

/// What a client was told about guilds, and how much it asks.
#[derive(Debug, Default)]
pub struct GuildWindow {
    is_open: bool,
    /// When all it asked for so far is paid for.
    busy_until: u64,
    /// The last numbers of what waits for an answer of the player.
    told: [usize; 3],
    /// Whether it waits for something of the database.
    is_reading: bool,
}

impl GuildWindow {
    fn may_ask(&mut self, now: u64) -> bool {
        let after = self.busy_until.max(now) + ONE_EVERY;
        let may = after <= now + MOST_AT_ONCE * ONE_EVERY;
        if may {
            self.busy_until = after;
        }
        may
    }

    /// Lets it ask as if it had not for a while.
    #[cfg(test)]
    pub fn rest(&mut self) {
        self.busy_until = 0;
    }
}

/// What the database remembers of a guild.
pub enum Memories {
    News(Vec<GuildNews>),
    Wars(Vec<PastWar>),
}

/// Who asked, about which guild, for which page, and what was found.
pub struct Remembered {
    id: CreatureId,
    guild: u32,
    page: u32,
    verb: &'static str,
    found: Result<(Memories, u32), LoadError>,
}

pub type Memoirs = JoinSet<Remembered>;

fn problem(verb: &str, key: &str) -> GuildAnswer {
    let mut answer = GuildAnswer::new("problem");
    answer.field(verb).field(key);
    answer
}

/// The guild or who should be in it is not there any more.
const GONE: &str = "gone";
/// The client asks too much, or the database does not answer.
const BUSY: &str = "busy";
const LATER: &str = "later";

impl Game {
    /// Whoever has just come learns whether guilds are run here at all, and
    /// what waits for it.
    pub(super) fn greet_guild_window(&self, id: CreatureId, session: &mut Session) {
        let world = self.world.borrow();
        let rules = pages::rules(world.guild_rules.as_ref());
        session.write(|writer| guild_answer(writer, &rules));
        if world.guild_rules.is_some_and(|rules| rules.enabled) {
            let waiting = pages::waiting(&world, id);
            session.guild_window.told = waiting;
            session.write(|writer| guild_answer(writer, &pages::notice(waiting)));
        }
    }

    fn answer_guild(&self, id: CreatureId, answer: &GuildAnswer) {
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| guild_answer(writer, answer));
        }
    }

    pub(super) fn act_on_guild(&mut self, id: CreatureId, request: GuildRequest) {
        let now = self.now();
        let verb = request.verb();
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            if !session.extended {
                return;
            }
            match request {
                GuildRequest::Open => session.guild_window.is_open = true,
                GuildRequest::Close => return session.guild_window.is_open = false,
                _ => {}
            }
            if !session.guild_window.may_ask(now) {
                return session.write(|writer| guild_answer(writer, &problem(verb, BUSY)));
            }
        }
        let is_open = |rules: GuildRules| rules.enabled;
        if !self.world.borrow().guild_rules.is_some_and(is_open) {
            return self.answer_guild(id, &done(verb, Err(GuildProblem::Disabled)));
        }
        let answer = match request {
            GuildRequest::Events(_) | GuildRequest::PublicEvents(_)
                if !self.world.borrow().has_guild_events() =>
            {
                Some(done(verb, Err(GuildProblem::Disabled)))
            }
            GuildRequest::Deed(deed) => {
                let mut world = self.world.borrow_mut();
                world.note_activity(id);
                Some(done(verb, world.do_guild_deed(id, deed)))
            }
            GuildRequest::Invite(name) => {
                self.world.borrow_mut().note_activity(id);
                self.invite(id, &name)
            }
            GuildRequest::News(page) => {
                let guild = self.world.borrow().guild_number(id);
                match guild {
                    Some(guild) => self.remember(id, (guild, page), verb),
                    None => Some(problem(verb, GONE)),
                }
            }
            GuildRequest::PastWars { guild, page } => {
                let is_there = self.world.borrow().guild(guild).is_some();
                match is_there {
                    true => self.remember(id, (guild, page), verb),
                    false => Some(problem(verb, GONE)),
                }
            }
            request => {
                let found = self.show_guild(id, &request);
                Some(found.unwrap_or_else(|| problem(verb, GONE)))
            }
        };
        if let Some(answer) = answer {
            self.answer_guild(id, &answer);
        }
    }

    /// What is known without asking the database.
    fn show_guild(&self, id: CreatureId, request: &GuildRequest) -> Option<GuildAnswer> {
        let world = self.world.borrow();
        Some(match request {
            GuildRequest::Open | GuildRequest::Own => pages::own(&world, id)?,
            GuildRequest::List {
                page,
                is_open,
                search,
            } => pages::list(&world, id, (*page, *is_open, search)),
            GuildRequest::Page(guild) => pages::page(&world, id, world.guild(*guild)?),
            GuildRequest::Members {
                guild,
                page,
                order,
                search,
            } => pages::members(&world, id, world.guild(*guild)?, (*page, *order, search)),
            GuildRequest::Invitations(page) => {
                pages::invitations(&world, id, world.guild_of(id)?, *page)
            }
            GuildRequest::Applications(page) => {
                pages::applications(&world, id, world.guild_of(id)?, *page)
            }
            GuildRequest::Events(page) => {
                let guild = world.guild_of(id)?;
                let events = guild.events.iter().map(|event| (guild, event));
                pages::events(request.verb(), events.collect(), *page)
            }
            GuildRequest::PublicEvents(page) => {
                pages::events(request.verb(), world.public_events(), *page)
            }
            GuildRequest::Wars(guild) => pages::wars(&world, id, world.guild(*guild)?),
            GuildRequest::Close
            | GuildRequest::News(_)
            | GuildRequest::PastWars { .. }
            | GuildRequest::Invite(_)
            | GuildRequest::Deed(_) => return None,
        })
    }

    fn invite(&mut self, id: CreatureId, name: &str) -> Option<GuildAnswer> {
        const VERB: &str = "invite";
        let mut world = self.world.borrow_mut();
        if let Err(why) = world.may_invite(id) {
            return Some(done(VERB, Err(why)));
        }
        let here = world.player_named(name);
        let who = here.and_then(|other| {
            let character = world.creature(other)?.player()?.character;
            Some((character, world.person(other)?))
        });
        if let Some((character, who)) = who {
            return Some(done(VERB, world.invite_to_guild(id, character, who)));
        }
        drop(world);
        // Every search is a question to the database.
        let waiting = self.seeking.entry(id).or_default();
        if *waiting >= MOST_SOUGHT {
            return Some(problem(VERB, BUSY));
        }
        *waiting += 1;
        let find = self.storage.find(name.trim().to_owned());
        self.seeks
            .spawn(async move { (Sought::Mate(id), find.await) });
        None
    }

    pub(super) fn finish_inviting(
        &mut self,
        id: CreatureId,
        found: Result<Option<Known>, LoadError>,
    ) {
        const VERB: &str = "invite";
        self.sought_one(id);
        let answer = match found {
            Ok(Some(known)) => {
                let who = GuildPerson {
                    name: known.tenant.name,
                    account: known.tenant.account,
                    // It is known once the character comes, which it has to
                    // before it can accept.
                    premium_until: 0,
                    vocation: known.vocation,
                    experience: known.experience,
                    achievement_points: 0,
                };
                let mut world = self.world.borrow_mut();
                // It may have come meanwhile.
                let who = world.person_now(known.tenant.character, &who);
                done(VERB, world.invite_to_guild(id, known.tenant.character, who))
            }
            Ok(None) => done(VERB, Err(GuildProblem::NobodyNamed)),
            Err(why) => {
                warn!("could not look for who is invited to a guild: {why}");
                problem(VERB, LATER)
            }
        };
        self.answer_guild(id, &answer);
    }

    /// Asks the database for what a guild remembers, one page at a time.
    fn remember(
        &mut self,
        id: CreatureId,
        (guild, page): (u32, u32),
        verb: &'static str,
    ) -> Option<GuildAnswer> {
        if let Some(session) = self.clients.get().by_player.get_mut(&id)
            && std::mem::replace(&mut session.guild_window.is_reading, true)
        {
            return Some(problem(verb, BUSY));
        }
        // What happened just now is part of it. What was posted has to wait
        // for its receiver, and shows up the next time.
        if self.finds.is_empty() && self.world.borrow().has_guild_changes() {
            self.save_world();
        }
        let asked = (page, pages::PAGE);
        if verb == "news" {
            let read = self.storage.guild_news(guild, asked);
            self.memoirs.spawn(async move {
                let found = read.await;
                Remembered {
                    id,
                    guild,
                    page,
                    verb,
                    found: found.map(|(news, total)| (Memories::News(news), total)),
                }
            });
        } else {
            let read = self.storage.past_wars(guild, asked);
            self.memoirs.spawn(async move {
                let found = read.await;
                Remembered {
                    id,
                    guild,
                    page,
                    verb,
                    found: found.map(|(wars, total)| (Memories::Wars(wars), total)),
                }
            });
        }
        None
    }

    pub(super) fn finish_remembering(&self, done: Result<Remembered, JoinError>) {
        let Remembered {
            id,
            guild,
            page,
            verb,
            found,
        } = match done {
            Ok(done) => done,
            Err(why) => return error!("reading about a guild crashed: {why}"),
        };
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.guild_window.is_reading = false;
        }
        let answer = match found {
            // Who left meanwhile does not read what happened there.
            Ok((Memories::News(_), _)) if self.world.borrow().guild_number(id) != Some(guild) => {
                problem(verb, GONE)
            }
            Ok((Memories::News(news), total)) => pages::news(&news, (page, total)),
            Ok((Memories::Wars(wars), total)) => pages::past_wars(guild, &wars, (page, total)),
            Err(why) => {
                warn!("could not read about guild {guild}: {why}");
                problem(verb, LATER)
            }
        };
        self.answer_guild(id, &answer);
    }

    /// Tells those with the window open that it shows something old, and those
    /// without that something waits for them.
    pub(super) fn tell_of_guilds(&self) {
        let (guilds, people) = self.world.borrow_mut().take_guild_stir();
        if guilds.is_empty() && people.is_empty() {
            return;
        }
        let world = self.world.borrow();
        if world.guild_rules.is_none_or(|rules| !rules.enabled) {
            return;
        }
        for (&id, session) in &mut self.clients.get().by_player {
            let player = world.creature(id).and_then(Creature::player);
            let Some(player) = player.filter(|_| session.extended) else {
                continue;
            };
            let own = world
                .guild_number(id)
                .is_some_and(|guild| guilds.contains(&guild));
            let is_about = own || people.contains(&player.character);
            if session.guild_window.is_open {
                let mut changed = GuildAnswer::new("changed");
                changed.flag(is_about);
                for guild in guilds.iter().take(usize::from(pages::PAGE)) {
                    changed.field(guild);
                }
                session.write(|writer| guild_answer(writer, &changed));
            }
            if is_about {
                let waiting = pages::waiting(&world, id);
                if std::mem::replace(&mut session.guild_window.told, waiting) != waiting {
                    session.write(|writer| guild_answer(writer, &pages::notice(waiting)));
                }
            }
        }
    }
}

fn done(verb: &str, result: Result<(), GuildProblem>) -> GuildAnswer {
    match result {
        Ok(()) => {
            let mut answer = GuildAnswer::new("done");
            answer.field(verb);
            answer
        }
        Err(why) => problem(verb, why.key()),
    }
}
