// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What guilds announce, for their members or for everyone.
//!
//! ASSUMED(15.40): the manual only says that the leader and the vice leaders
//! "can announce guild exclusive or public events". What an event tells, its
//! limits and when it is forgotten are ours.

use kinetix_core::{EventPlan, GuildChange, GuildEvent, GuildNewsKind, GuildRecord};

use super::{GuildProblem, clean};
use crate::{CreatureId, World};

const DAY: u64 = 24 * 60 * 60;
/// How long an event is still shown after it began: nobody says how long it
/// lasts.
const SHOWN_FOR: u64 = DAY;
/// In characters.
const LONGEST_EVENT_TITLE: usize = 50;
const LONGEST_EVENT: usize = 500;

impl World {
    /// Events that anyone may come to, by when they begin.
    #[must_use]
    pub fn public_events(&self) -> Vec<(&GuildRecord, &GuildEvent)> {
        let events = self.guilds().flat_map(|guild| {
            let events = guild.events.iter().filter(|event| event.is_public);
            events.map(move |event| (guild, event))
        });
        let mut events: Vec<_> = events.collect();
        events.sort_by_key(|(_, event)| (event.starts_at, event.id));
        events
    }

    /// Whether guilds announce events in this world.
    #[must_use]
    pub fn has_guild_events(&self) -> bool {
        self.open_rules().is_ok_and(|rules| rules.events)
    }

    /// The guild a player announces events for, and how many days before.
    fn announced_by(&self, id: CreatureId) -> Result<(u32, u8, u16), GuildProblem> {
        let rules = self.open_rules()?;
        if !rules.events {
            return Err(GuildProblem::Disabled);
        }
        let guild = self.answered_by(id)?;
        Ok((guild, rules.event.maximum, rules.event.days_ahead))
    }

    fn may_begin(&self, at: u64, days_ahead: u16) -> Result<(), GuildProblem> {
        let now = self.unix_time();
        let is_soon = at > now && at <= now + u64::from(days_ahead) * DAY;
        is_soon.then_some(()).ok_or(GuildProblem::EventTime)
    }

    pub(super) fn announce_event(
        &mut self,
        id: CreatureId,
        plan: &EventPlan,
    ) -> Result<(), GuildProblem> {
        let (guild, maximum, days_ahead) = self.announced_by(id)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        if record.events.len() >= maximum.into() {
            return Err(GuildProblem::TooMany);
        }
        let title = event_title(&plan.title)?;
        self.may_begin(plan.starts_at, days_ahead)?;
        let number = self.guilds.next_event;
        self.guilds.next_event = number.checked_add(1).ok_or(GuildProblem::NotAllowed)?;
        let by = self.own_name(id);
        let event = GuildEvent {
            id: number,
            title: title.clone(),
            text: clean(&plan.text, LONGEST_EVENT).into(),
            starts_at: plan.starts_at,
            is_public: plan.is_public,
            by: by.clone(),
        };
        self.keep_event(guild, event);
        self.note_news(guild, GuildNewsKind::EventAnnounced, &by, "", 0, &title);
        let text = format!("{by} has announced an event of the guild: {title}.");
        self.tell_guild(guild, &text);
        Ok(())
    }

    /// Any of those who may announce events may change them, whoever did it.
    pub(super) fn change_event(
        &mut self,
        id: CreatureId,
        number: u32,
        plan: &EventPlan,
    ) -> Result<(), GuildProblem> {
        let (guild, _, days_ahead) = self.announced_by(id)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        let known = record.events.iter().find(|event| event.id == number);
        let known = known.ok_or(GuildProblem::NotAllowed)?.clone();
        let title = event_title(&plan.title)?;
        // What is said about it may still change once it began.
        if plan.starts_at != known.starts_at {
            self.may_begin(plan.starts_at, days_ahead)?;
        }
        let event = GuildEvent {
            title: title.clone(),
            text: clean(&plan.text, LONGEST_EVENT).into(),
            starts_at: plan.starts_at,
            is_public: plan.is_public,
            ..known.clone()
        };
        if event == known {
            return Ok(());
        }
        self.keep_event(guild, event);
        let by = self.own_name(id);
        self.note_news(guild, GuildNewsKind::EventChanged, &by, "", 0, &title);
        Ok(())
    }

    pub(super) fn cancel_event(&mut self, id: CreatureId, number: u32) -> Result<(), GuildProblem> {
        let (guild, ..) = self.announced_by(id)?;
        let record = self.guilds.all.get_mut(&guild);
        let record = record.ok_or(GuildProblem::NoGuild)?;
        let place = record.events.iter().position(|event| event.id == number);
        let event = record.events.remove(place.ok_or(GuildProblem::NotAllowed)?);
        let has_begun = event.starts_at <= self.unix_time();
        let gone = GuildChange::EventGone {
            guild,
            event: number,
        };
        self.guilds.changes.push(gone);
        let (by, title) = (self.own_name(id), event.title);
        self.note_news(guild, GuildNewsKind::EventCancelled, &by, "", 0, &title);
        if !has_begun {
            let text = format!("{by} has cancelled the event of the guild: {title}.");
            self.tell_guild(guild, &text);
        }
        Ok(())
    }

    /// Puts an event in its place, instead of what it was before.
    fn keep_event(&mut self, guild: u32, event: GuildEvent) {
        let Some(record) = self.guilds.all.get_mut(&guild) else {
            return;
        };
        record.events.retain(|other| other.id != event.id);
        record.events.push(event.clone());
        record
            .events
            .sort_by_key(|event| (event.starts_at, event.id));
        let event = Box::new(event);
        self.guilds
            .changes
            .push(GuildChange::Event { guild, event });
    }

    /// Tells the members of what begins, and forgets what began a day ago.
    /// Nobody hears of what began while the server was closed.
    pub(crate) fn review_events(&mut self) {
        let now = self.unix_time();
        let told = std::mem::replace(&mut self.guilds.told_until, now);
        let mut begun = Vec::new();
        for record in self.guilds.all.values_mut() {
            // By when they begin: most guilds have nothing to look at.
            let first = record.events.first();
            if first.is_none_or(|event| event.starts_at > now) {
                continue;
            }
            let guild = record.id;
            let is_old = |event: &mut GuildEvent| event.starts_at + SHOWN_FOR <= now;
            for event in record.events.extract_if(.., is_old) {
                let gone = GuildChange::EventGone {
                    guild,
                    event: event.id,
                };
                self.guilds.changes.push(gone);
                self.guilds.stirred.insert(guild);
            }
            let new = record.events.iter();
            let new = new.filter(|event| told != 0 && (told + 1..=now).contains(&event.starts_at));
            begun.extend(new.map(|event| (guild, event.title.clone())));
        }
        if self.has_guild_events() {
            for (guild, title) in begun {
                let text = format!("The event of the guild begins now: {title}.");
                self.tell_guild(guild, &text);
            }
        }
    }
}

fn event_title(title: &str) -> Result<Box<str>, GuildProblem> {
    let title = title.trim();
    if title.is_empty()
        || title.chars().count() > LONGEST_EVENT_TITLE
        || title.contains(char::is_control)
    {
        return Err(GuildProblem::EventTitle);
    }
    Ok(title.into())
}
