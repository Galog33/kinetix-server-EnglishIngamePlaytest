// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How guilds begin and end, and what everyone may see of them.

use std::collections::BTreeMap;

use kinetix_core::{
    Data, GuildChange, GuildMember, GuildNewsKind, GuildRank, GuildRecord, LEADER, VICE_LEADER,
    WarEnd,
};

use super::{GuildProblem, clean, roster::MEMBER};
use crate::{Creature, CreatureId, GameEvent, MessageKind, World, storefront::forbidden};

/// Longest description, says the manual.
pub const LONGEST_DESCRIPTION: usize = 500;
/// Longest name, says the manual.
pub const LONGEST_NAME: usize = 29;
const SHORTEST_NAME: usize = 3;
/// How the emblem of a guild may be: a pattern of two colors, which are those
/// of outfits, with a symbol on it.
const PATTERNS: u8 = 20;
const LAST_COLOR: u8 = 132;
const SYMBOLS: u8 = 64;

/// What a new guild needs from who founds it.
pub(super) struct Plan<'a> {
    pub name: &'a str,
    pub motto: &'a str,
    pub description: &'a str,
    pub emblem: u32,
}

impl World {
    pub(super) fn found_guild(
        &mut self,
        id: CreatureId,
        plan: &Plan<'_>,
    ) -> Result<(), GuildProblem> {
        let rules = self.open_rules()?;
        if self.guild_number(id).is_some() {
            return Err(GuildProblem::HasGuild);
        }
        self.at_peace(id)?;
        let name = self.guild_name(plan.name)?;
        if !is_emblem(plan.emblem) {
            return Err(GuildProblem::NotAllowed);
        }
        let creature = self.creature(id).and_then(Creature::player);
        let player = creature.ok_or(GuildProblem::NotAllowed)?;
        let character = player.character;
        if player.level < rules.minimum_level {
            return Err(GuildProblem::LowLevel);
        }
        let who = self.person(id).ok_or(GuildProblem::NotAllowed)?;
        self.may_hold_office(character, &who)?;
        let number = self.guilds.next_guild.max(1);
        let first_rank = self.guilds.next_rank.max(1);
        let next_guild = number.checked_add(1).ok_or(GuildProblem::NotAllowed)?;
        let next_rank = first_rank.checked_add(3).ok_or(GuildProblem::NotAllowed)?;
        let paid = self.withdraw_from_bank(id, rules.cost);
        paid.map_err(|_| GuildProblem::NotEnoughGold)?;
        self.guilds.next_guild = next_guild;
        let last = Data::Whole(number.into());
        self.data.set(super::LAST_GUILD, Some(last));
        self.guilds.next_rank = next_rank;
        // ASSUMED(15.40): the names of the first ranks are those the manual
        // calls them by.
        let ranks = [
            ("Leader", LEADER),
            ("Vice Leader", VICE_LEADER),
            ("Member", MEMBER),
        ];
        let ranks = (first_rank..)
            .zip(ranks)
            .map(|(id, (name, level))| GuildRank {
                id,
                name: name.into(),
                level,
                goal: None,
            });
        let now = self.unix_time();
        let founder = GuildMember {
            who,
            rank: first_rank,
            joined_at: now,
            ..GuildMember::default()
        };
        let record = GuildRecord {
            id: number,
            name,
            motto: clean(plan.motto, super::LONGEST_MOTTO).into(),
            description: clean(plan.description, LONGEST_DESCRIPTION).into(),
            emblem: plan.emblem,
            takes_applications: true,
            founded_at: now,
            is_active: false,
            ranks: ranks.collect(),
            members: BTreeMap::from([(character, founder)]),
            ..GuildRecord::default()
        };
        let founded = GuildChange::Founded(Box::new(record.clone()));
        self.guilds.changes.push(founded);
        self.guilds.all.insert(number, record);
        self.guilds.homes.insert(character, number);
        self.forget_candidate(character);
        self.leave_guild_channel(id);
        if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
            player.guild = Some(number);
        }
        self.emit(GameEvent::GuildJoined { id, guild: number });
        let founder = self.name_of(character);
        self.note_news(number, GuildNewsKind::Founded, &founder, "", 0, "");
        self.review_standing(number);
        Ok(())
    }

    /// The name for a new guild, as it is kept.
    ///
    /// ASSUMED(15.40): the manual only says that the rules for names and
    /// restrictions about numbers and special characters count here too.
    fn guild_name(&self, name: &str) -> Result<Box<str>, GuildProblem> {
        let name = name.trim();
        if !(SHORTEST_NAME..=LONGEST_NAME).contains(&name.chars().count()) {
            return Err(GuildProblem::NameLength);
        }
        let is_fit = |letter: char| letter.is_ascii_alphabetic() || " '-".contains(letter);
        let begins = name.starts_with(|letter: char| letter.is_ascii_uppercase());
        let ends = name.ends_with(|letter: char| letter.is_ascii_alphabetic());
        let pairs = name.as_bytes().windows(2);
        let mut pairs = pairs.map(|two| two.iter().filter(|it| !it.is_ascii_alphabetic()).count());
        if !name.chars().all(is_fit) || !begins || !ends || pairs.any(|marks| marks > 1) {
            return Err(GuildProblem::NameLetters);
        }
        if forbidden(name, &self.catalog.forbidden_names).is_some() {
            return Err(GuildProblem::NameForbidden);
        }
        if self.guild_named(name).is_some() {
            return Err(GuildProblem::NameTaken);
        }
        Ok(name.into())
    }

    pub(super) fn describe_guild(
        &mut self,
        id: CreatureId,
        text: &str,
    ) -> Result<(), GuildProblem> {
        let guild = self.led_by(id)?;
        let text = clean(text, LONGEST_DESCRIPTION);
        self.change_page(guild, |record| record.description = text.into());
        let who = self.own_name(id);
        self.note_news(guild, GuildNewsKind::PageChanged, &who, "", 0, "");
        Ok(())
    }

    pub(super) fn paint_emblem(&mut self, id: CreatureId, emblem: u32) -> Result<(), GuildProblem> {
        let guild = self.led_by(id)?;
        if !is_emblem(emblem) {
            return Err(GuildProblem::NotAllowed);
        }
        self.change_page(guild, |record| record.emblem = emblem);
        let who = self.own_name(id);
        self.note_news(guild, GuildNewsKind::PageChanged, &who, "", 0, "");
        Ok(())
    }

    /// Those that applied before still get an answer, says the manual.
    pub(super) fn take_applications(
        &mut self,
        id: CreatureId,
        takes: bool,
    ) -> Result<(), GuildProblem> {
        if !self.open_rules()?.applications {
            return Err(GuildProblem::Disabled);
        }
        let guild = self.answered_by(id)?;
        if self.guild(guild).map(|it| it.takes_applications) != Some(takes) {
            self.change_page(guild, |record| record.takes_applications = takes);
            let kind = match takes {
                true => GuildNewsKind::ApplicationsOpened,
                false => GuildNewsKind::ApplicationsClosed,
            };
            let who = self.own_name(id);
            self.note_news(guild, kind, &who, "", 0, "");
        }
        Ok(())
    }

    fn change_page(&mut self, guild: u32, change: impl FnOnce(&mut GuildRecord)) {
        if let Some(record) = self.guilds.all.get_mut(&guild) {
            change(record);
            self.guilds.changes.push(GuildChange::Page {
                guild,
                description: record.description.clone(),
                emblem: record.emblem,
                takes_applications: record.takes_applications,
            });
        }
    }

    pub(super) fn disband_guild(&mut self, id: CreatureId, name: &str) -> Result<(), GuildProblem> {
        let guild = self.led_by(id)?;
        self.at_peace(id)?;
        self.confirm_name(guild, name)?;
        self.end_guild(guild);
        Ok(())
    }

    /// Whoever does something that cannot be undone writes the name of the
    /// guild. The official website asks for the password, which should not
    /// come through here.
    pub(super) fn confirm_name(&self, guild: u32, name: &str) -> Result<(), GuildProblem> {
        let is_right = self
            .guild(guild)
            .is_some_and(|guild| guild.name.eq_ignore_ascii_case(name.trim()));
        is_right.then_some(()).ok_or(GuildProblem::WrongName)
    }

    /// Ends a guild at once. Its guildhall is cleared when the server next
    /// starts, as the manual says; see `follow_leader`.
    pub(super) fn end_guild(&mut self, guild: u32) {
        // The others win the wars it is in.
        let wars = self.guilds.wars.values();
        let wars = wars.filter(|war| war.guilds.contains(&guild));
        for war in wars.map(|war| war.id).collect::<Vec<_>>() {
            self.end_war(war, self.unix_time(), WarEnd::Disbanded, Some(guild));
        }
        let offers = self.guilds.offers.values();
        let offers = offers.filter(|offer| offer.guilds.contains(&guild));
        for offer in offers.map(|offer| offer.id).collect::<Vec<_>>() {
            self.drop_offer(offer, "");
        }
        self.guilds
            .truces
            .retain(|(pair, _)| !pair.contains(&guild));
        let text = match self.guild(guild) {
            Some(record) => format!("The guild {} has been disbanded.", record.name),
            None => return,
        };
        let here: Vec<_> = self.guild_members(guild).collect();
        let guests = self.guilds.guests.iter();
        let guests = guests.filter(|(_, to)| **to == guild);
        for guest in guests.map(|(id, _)| *id).collect::<Vec<_>>() {
            self.leave_guild_channel(guest);
        }
        let Some(record) = self.guilds.all.remove(&guild) else {
            return;
        };
        // ASSUMED(15.40): the manual does not say where its gold goes. The
        // leader could have taken it before.
        if record.bank > 0
            && let Some((leader, _)) = record.members_of(LEADER).next()
        {
            self.pay_character(leader, record.bank);
        }
        for character in record.members.keys() {
            self.guilds.homes.remove(character);
        }
        self.guilds.banks.remove(&guild);
        self.guilds.changes.push(GuildChange::Gone { guild });
        for &id in &here {
            if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
                player.guild = None;
            }
        }
        for id in here {
            self.tell(id, MessageKind::PartyNews, &text);
            self.emit(GameEvent::GuildLeft { id, guild });
        }
        for &character in record.invited.keys().chain(record.applicants.keys()) {
            self.stir_character(character);
        }
    }
}

/// Zero for none; else the pattern, both colors and the symbol, from the
/// highest byte.
fn is_emblem(emblem: u32) -> bool {
    let [pattern, one, other, symbol] = emblem.to_be_bytes();
    emblem == 0
        || ((1..=PATTERNS).contains(&pattern)
            && one <= LAST_COLOR
            && other <= LAST_COLOR
            && symbol < SYMBOLS)
}
