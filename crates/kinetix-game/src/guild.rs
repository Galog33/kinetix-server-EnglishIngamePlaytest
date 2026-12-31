// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Guilds: their members talk, fight and share a bank.

mod deeds;
mod events;
mod founding;
mod newcomers;
mod offers;
mod problem;
mod promotion;
mod roster;
mod standing;
mod war;

use std::collections::{BTreeMap, BTreeSet, HashMap};

use kinetix_core::{
    Data, GuildBook, GuildChange, GuildMember, GuildNews, GuildNewsKind, GuildRank, GuildRecord,
    GuildWar, WarOffer,
};

pub use founding::{LONGEST_DESCRIPTION, LONGEST_NAME};
pub use newcomers::LONGEST_APPLICATION;
pub use offers::LONGEST_COMMENT;
pub use problem::GuildProblem;

use crate::{
    Channel, ChannelNews, Creature, CreatureId, GameEvent, MessageKind, Refusal, STAFF, TUTOR,
    World,
};

/// Where the world keeps the last number a guild got.
const LAST_GUILD: &str = "guilds.last";
/// Longest message of a guild, in characters.
const LONGEST_MOTTO: usize = 255;

/// Every guild and the wars between them.
#[derive(Debug, Default)]
pub(crate) struct Guilds {
    all: BTreeMap<u32, GuildRecord>,
    /// The guild of each character that has one.
    homes: HashMap<u32, u32>,
    /// Numbers for the next new ones.
    next_guild: u32,
    next_rank: u32,
    next_war: u32,
    next_event: u32,
    wars: BTreeMap<u32, GuildWar>,
    /// Wars that did not begin yet.
    offers: BTreeMap<u32, WarOffer>,
    /// The guilds of wars that were refused, and when.
    truces: Vec<([u32; 2], u64)>,
    /// The day of the server when deadlines were looked at.
    reviewed_on: Option<u32>,
    /// Whose bank has to be saved.
    banks: BTreeSet<u32>,
    /// Events that began until then were told of.
    told_until: u64,
    changes: Vec<GuildChange>,
    /// Who has no guild and was invited to the channel of one.
    guests: HashMap<CreatureId, u32>,
    /// Who was hurt by an enemy in each war, and when.
    sore: HashMap<(CreatureId, u32), u64>,
    /// Guilds, and characters without one, whose window shows something old.
    stirred: BTreeSet<u32>,
    stirred_people: BTreeSet<u32>,
}

/// A text of a player as it is kept: no longer than it may be, and without
/// what would break the line but the end of one.
fn clean(text: &str, longest: usize) -> String {
    let letters = text.trim().chars();
    let letters = letters.filter(|&letter| letter == '\n' || !letter.is_control());
    let text: String = letters.take(longest).collect();
    text.trim().to_owned()
}

/// The mark beside the name of who is in a guild, numbered as the client does.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
#[repr(u8)]
pub enum Emblem {
    #[default]
    None = 0,
    /// Of the same guild, which is at war.
    Ally = 1,
    Enemy = 2,
    /// At war, but with others.
    Neutral = 3,
    Member = 4,
    Other = 5,
}

impl World {
    /// Tells the world which guilds there are. Call it before anyone comes.
    pub fn load_guilds(&mut self, book: GuildBook) {
        let homes = book.guilds.iter().flat_map(|guild| {
            let characters = guild.members.keys();
            characters.map(|&character| (character, guild.id))
        });
        self.guilds.homes = homes.collect();
        let after = |known: Option<u32>, next: u32| known.unwrap_or(0).saturating_add(1).max(next);
        let ranks = book.guilds.iter().flat_map(|guild| &guild.ranks);
        self.guilds.next_rank = after(ranks.map(|rank| rank.id).max(), book.next_rank);
        let guilds = book.guilds.iter().map(|guild| guild.id);
        // Also of those that are over: something may still tell of them.
        let used = match self.data.get(LAST_GUILD) {
            Some(Data::Whole(last)) => u32::try_from(*last).ok(),
            _ => None,
        };
        self.guilds.next_guild = after(guilds.chain(used).max(), book.next_guild);
        let wars = book.wars.iter().map(|war| war.id);
        let wars = wars.chain(book.offers.iter().map(|offer| offer.id));
        self.guilds.next_war = after(wars.max(), book.next_war);
        let events = book.guilds.iter().flat_map(|guild| &guild.events);
        self.guilds.next_event = after(events.map(|event| event.id).max(), book.next_event);
        let guilds = book.guilds.into_iter().map(|mut guild| {
            guild
                .events
                .sort_by_key(|event| (event.starts_at, event.id));
            (guild.id, guild)
        });
        self.guilds.all = guilds.collect();
        self.guilds.wars = book.wars.into_iter().map(|war| (war.id, war)).collect();
        let offers = book.offers.into_iter().map(|offer| (offer.id, offer));
        self.guilds.offers = offers.collect();
        self.guilds.truces = book.truces;
        for id in self.players().map(|(id, _)| id).collect::<Vec<_>>() {
            self.find_own_guild(id);
        }
    }

    /// Every guild, by its number.
    pub fn guilds(&self) -> impl Iterator<Item = &GuildRecord> {
        self.guilds.all.values()
    }

    /// Who leads each guild.
    #[must_use]
    pub fn guild_leaders(&self) -> HashMap<u32, kinetix_core::Tenant> {
        let leaders = self.guilds().filter_map(|guild| {
            let (character, member) = guild.members_of(kinetix_core::LEADER).next()?;
            let leader = kinetix_core::Tenant {
                character,
                account: member.who.account,
                name: member.who.name.clone(),
            };
            Some((guild.id, leader))
        });
        leaders.collect()
    }

    /// The name of a guild, empty if it is over.
    fn guild_called(&self, guild: u32) -> Box<str> {
        self.guild(guild)
            .map_or_else(Box::default, |guild| guild.name.clone())
    }

    /// Keeps what happened in a guild for its members to read.
    fn note_news(
        &mut self,
        guild: u32,
        kind: GuildNewsKind,
        who: &str,
        whom: &str,
        gold: u64,
        detail: &str,
    ) {
        if self.guild(guild).is_none() {
            return;
        }
        self.guilds.stirred.insert(guild);
        let news = GuildNews {
            at: self.unix_time(),
            kind,
            who: who.into(),
            whom: whom.into(),
            gold,
            detail: detail.into(),
        };
        let news = Box::new(news);
        self.guilds.changes.push(GuildChange::News { guild, news });
    }

    /// The windows of a character about guilds show something old.
    fn stir_character(&mut self, character: u32) {
        self.guilds.stirred_people.insert(character);
    }

    /// The guilds and characters that something changed for since the last
    /// call.
    pub fn take_guild_stir(&mut self) -> (BTreeSet<u32>, BTreeSet<u32>) {
        let guilds = std::mem::take(&mut self.guilds.stirred);
        (guilds, std::mem::take(&mut self.guilds.stirred_people))
    }

    #[must_use]
    pub fn guild(&self, guild: u32) -> Option<&GuildRecord> {
        self.guilds.all.get(&guild)
    }

    #[must_use]
    pub fn guild_named(&self, name: &str) -> Option<&GuildRecord> {
        let mut guilds = self.guilds.all.values();
        guilds.find(|guild| guild.name.eq_ignore_ascii_case(name.trim()))
    }

    /// The number of the guild of a player.
    #[must_use]
    pub fn guild_number(&self, id: CreatureId) -> Option<u32> {
        self.creature(id)?.player()?.guild
    }

    /// The place of a player in its guild.
    #[must_use]
    pub fn guild_seat(&self, id: CreatureId) -> Option<&GuildMember> {
        let character = self.creature(id)?.player()?.character;
        self.guild_of(id)?.members.get(&character)
    }

    /// The guild of a player.
    #[must_use]
    pub fn guild_of(&self, id: CreatureId) -> Option<&GuildRecord> {
        self.guild(self.guild_number(id)?)
    }

    #[must_use]
    pub fn guild_rank(&self, id: CreatureId) -> Option<&GuildRank> {
        self.guild_of(id)?.rank(self.guild_seat(id)?.rank)
    }

    /// The name a player sees on a channel.
    #[must_use]
    pub fn channel_name(&self, id: CreatureId, channel: Channel) -> &str {
        let guild = self.guild_heard(id).and_then(|guild| self.guild(guild));
        match guild {
            Some(guild) if channel == Channel::Guild => &guild.name,
            _ => match channel {
                Channel::Own(number) => self
                    .own_channel(number)
                    .map_or(channel.name(), |own| &own.name),
                Channel::Team(number) => {
                    let name = self.team_channel_name(number);
                    name.unwrap_or(channel.name())
                }
                _ => channel.name(),
            },
        }
    }

    /// Whether a player may be in a channel.
    #[must_use]
    pub fn may_join(&self, id: CreatureId, channel: Channel) -> bool {
        match channel {
            Channel::Guild => self.guild_heard(id).is_some(),
            Channel::Party => self.party_of(id).is_some(),
            Channel::Own(number) => self.is_welcome(id, number),
            Channel::Team(number) => self.is_on_team(id, number),
            // The first is for who has a vocation (manual), and the other for
            // who has none. ASSUMED(15.40): tutors and the staff, of the wiki.
            Channel::Advertising => {
                self.offers_as(id, |vocation, rank| vocation > 0 || rank >= TUTOR)
            }
            Channel::BeginnersAdvertising => {
                self.offers_as(id, |vocation, rank| vocation == 0 || rank >= STAFF)
            }
            _ => true,
        }
    }

    fn offers_as(&self, id: CreatureId, may: impl Fn(u8, u8) -> bool) -> bool {
        let player = self.creature(id).and_then(Creature::player);
        player.is_some_and(|player| may(player.vocation, player.rank))
    }

    /// Whether what one says in a channel is for the other.
    #[must_use]
    pub fn share_channel(&self, one: CreatureId, other: CreatureId, channel: Channel) -> bool {
        match channel {
            Channel::Advertising | Channel::BeginnersAdvertising => {
                self.may_join(one, channel) && self.may_join(other, channel)
            }
            _ if one == other => true,
            Channel::Guild => {
                let guild = self.guild_heard(one);
                guild.is_some() && guild == self.guild_heard(other)
            }
            Channel::Party => self.are_companions(one, other),
            _ => true,
        }
    }

    /// The guild whose channel a player may be in: its own, or the one that
    /// invited it.
    fn guild_heard(&self, id: CreatureId) -> Option<u32> {
        let own = self.guild_number(id);
        own.or_else(|| self.guilds.guests.get(&id).copied())
    }

    /// Lets someone who is not of the guild into its channel, until it leaves
    /// the game.
    ///
    /// ASSUMED(15.40): the manual only says that leaders may do it. Vice leaders
    /// too, and only for who has no guild: all have the same number.
    pub(crate) fn invite_to_guild_channel(&mut self, id: CreatureId, other: CreatureId) {
        let (Some(guild), Some((_, who))) = (self.guild_number(id), self.guest(other)) else {
            return;
        };
        if !self.is_officer(id) || self.guild_heard(other) == Some(guild) {
            return;
        }
        if self.guild_number(other).is_some() {
            return self.refuse(id, crate::Refusal::NotPossible);
        }
        self.leave_guild_channel(other);
        self.guilds.guests.insert(other, guild);
        let name = self.guild(guild).map_or("", |guild| &guild.name);
        let text = format!("You have been invited to the channel of {name}.");
        self.tell(other, MessageKind::PartyNews, &text);
        let text = format!("{who} has been invited.");
        self.tell(id, MessageKind::PartyNews, &text);
        self.emit(GameEvent::ChannelNews {
            by: id,
            channel: Channel::Guild,
            who,
            news: ChannelNews::Invited,
        });
    }

    pub(crate) fn exclude_from_guild_channel(&mut self, id: CreatureId, other: CreatureId) {
        let guild = self.guild_number(id);
        let guest = self.guilds.guests.get(&other).copied();
        let Some((_, who)) = self.guest(other).filter(|_| guest.is_some()) else {
            return;
        };
        if !self.is_officer(id) || guest != guild {
            return;
        }
        self.leave_guild_channel(other);
        let text = format!("{who} has been excluded.");
        self.tell(id, MessageKind::PartyNews, &text);
        self.emit(GameEvent::ChannelNews {
            by: id,
            channel: Channel::Guild,
            who,
            news: ChannelNews::Excluded,
        });
    }

    fn leave_guild_channel(&mut self, id: CreatureId) {
        if self.guilds.guests.remove(&id).is_some() {
            self.emit(GameEvent::ChannelTaken {
                id: Some(id),
                number: Channel::Guild.number(),
            });
        }
    }

    pub(crate) fn forget_guest(&mut self, id: CreatureId) {
        self.guilds.guests.remove(&id);
    }

    /// Opens a channel for a player.
    pub fn offer_channel(&mut self, id: CreatureId, channel: Channel) {
        if self.may_join(id, channel) {
            self.emit(GameEvent::ChannelOffered { id, channel });
        }
    }

    /// The members of a guild who are in the world.
    pub fn guild_members(&self, guild: u32) -> impl Iterator<Item = CreatureId> + '_ {
        self.players()
            .filter(move |(_, creature)| {
                let player = creature.player();
                player.is_some_and(|player| player.guild == Some(guild))
            })
            .map(|(id, _)| id)
    }

    /// Whether two players are in the same guild.
    #[must_use]
    pub fn are_mates(&self, one: CreatureId, other: CreatureId) -> bool {
        let guild = self.guild_number(one);
        guild.is_some() && guild == self.guild_number(other)
    }

    /// The emblem one player sees beside the name of another.
    /// ASSUMED(15.40): when each one is shown is as in Canary.
    #[must_use]
    pub fn emblem_seen(&self, viewer: CreatureId, id: CreatureId) -> Emblem {
        let Some(guild) = self.guild_number(id) else {
            return Emblem::None;
        };
        let mates = self.are_mates(viewer, id);
        let fights = self.current_wars().any(|war| war.guilds.contains(&guild));
        match (fights, mates) {
            (false, true) => Emblem::Member,
            (false, false) => Emblem::Other,
            (true, true) => Emblem::Ally,
            (true, false) if self.are_at_war(viewer, id) => Emblem::Enemy,
            (true, false) => Emblem::Neutral,
        }
    }

    /// Changes the message of the guild of a player.
    ///
    /// # Errors
    /// Fails for those who do not answer for a guild.
    pub fn write_motto(&mut self, id: CreatureId, text: &str) -> Result<(), Refusal> {
        if !self.is_officer(id) {
            return Err(Refusal::NotPossible);
        }
        let guild = self.guild_number(id).ok_or(Refusal::NotPossible)?;
        self.set_motto(guild, text);
        Ok(())
    }

    pub fn set_motto(&mut self, guild: u32, text: &str) {
        let Some(known) = self.guilds.all.get_mut(&guild) else {
            return;
        };
        let text: Box<str> = clean(text, LONGEST_MOTTO).into();
        known.motto.clone_from(&text);
        self.guilds.changes.push(GuildChange::Motto { guild, text });
        self.guilds.stirred.insert(guild);
        self.emit(GameEvent::MottoChanged { guild });
    }

    /// Puts gold from the bank of a player in the bank of its guild.
    ///
    /// # Errors
    /// Fails without a guild or that much gold.
    pub fn give_to_guild(&mut self, id: CreatureId, amount: u64) -> Result<(), Refusal> {
        let guild = self.guild_of(id).ok_or(Refusal::NotPossible)?;
        let (guild, gold) = (guild.id, guild.bank);
        let gold = gold.checked_add(amount).ok_or(Refusal::NotPossible)?;
        self.withdraw_from_bank(id, amount)?;
        self.set_guild_bank(guild, gold);
        self.note_gold(guild, GuildNewsKind::Deposited, id, amount);
        Ok(())
    }

    /// Puts gold from the bank of a guild in the bank of who answers for it.
    ///
    /// # Errors
    /// Fails for the others, and without that much gold.
    pub fn take_from_guild(&mut self, id: CreatureId, amount: u64) -> Result<(), Refusal> {
        let (guild, left) = self.guild_funds(id, amount)?;
        let bank = self.bank(id).checked_add(amount);
        let bank = bank.ok_or(Refusal::NotPossible)?;
        self.set_guild_bank(guild, left);
        self.set_bank(id, bank);
        self.note_gold(guild, GuildNewsKind::Withdrew, id, amount);
        Ok(())
    }

    fn note_gold(&mut self, guild: u32, kind: GuildNewsKind, by: CreatureId, amount: u64) {
        if amount > 0 {
            let who = self.own_name(by);
            self.note_news(guild, kind, &who, "", amount, "");
        }
    }

    /// The rent of a guildhall was paid.
    pub(crate) fn note_rent(&mut self, guild: u32, house: u32, gold: u64) {
        let name = self.house(house).map(|house| house.plan.name.clone());
        let name = name.as_deref().unwrap_or_default().to_owned();
        self.note_news(guild, GuildNewsKind::RentPaid, "", "", gold, &name);
    }

    /// Moves gold from the bank of the guild of a player to that of another.
    ///
    /// # Errors
    /// Fails for who does not answer for its guild and without that much gold.
    pub fn send_to_guild(&mut self, by: CreatureId, to: u32, amount: u64) -> Result<(), Refusal> {
        let (from, left) = self.guild_funds(by, amount)?;
        let there = self.guild(to).ok_or(Refusal::NotPossible)?.bank;
        let there = there.checked_add(amount).ok_or(Refusal::NotPossible)?;
        if from == to {
            return Err(Refusal::NotPossible);
        }
        self.set_guild_bank(from, left);
        self.set_guild_bank(to, there);
        if amount > 0 {
            let who = self.own_name(by);
            let (giver, taker) = (self.guild_called(from), self.guild_called(to));
            let (sent, got) = (GuildNewsKind::SentToGuild, GuildNewsKind::GotFromGuild);
            self.note_news(from, sent, &who, &taker, amount, "");
            self.note_news(to, got, "", &giver, amount, "");
        }
        Ok(())
    }

    /// The guild an officer may spend from, and what would be left.
    fn guild_funds(&self, id: CreatureId, amount: u64) -> Result<(u32, u64), Refusal> {
        if !self.is_officer(id) {
            return Err(Refusal::NotPossible);
        }
        let guild = self.guild_of(id).ok_or(Refusal::NotPossible)?;
        let left = guild.bank.checked_sub(amount);
        Ok((guild.id, left.ok_or(Refusal::NotEnoughMoney)?))
    }

    pub fn set_guild_bank(&mut self, guild: u32, gold: u64) {
        if let Some(known) = self.guilds.all.get_mut(&guild) {
            known.bank = gold;
            self.guilds.banks.insert(guild);
            self.guilds.stirred.insert(guild);
            self.emit(GameEvent::GuildBankChanged { guild });
        }
    }

    /// Whether something about guilds has to be saved.
    #[must_use]
    pub fn has_guild_changes(&self) -> bool {
        !self.guilds.changes.is_empty() || !self.guilds.banks.is_empty()
    }

    /// What changed since the last call. The banks have to be saved along with
    /// the [traders](Self::take_traders), who put gold in them or took it.
    pub fn take_guild_changes(&mut self) -> Vec<GuildChange> {
        let mut changes = std::mem::take(&mut self.guilds.changes);
        let banks = std::mem::take(&mut self.guilds.banks);
        changes.extend(banks.into_iter().filter_map(|guild| {
            let gold = self.guild(guild)?.bank;
            Some(GuildChange::Bank { guild, gold })
        }));
        changes
    }
}
