// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who belongs to each guild and the order of its ranks. The world has it
//! all, also about who is not here, and the database only follows.

use kinetix_core::{
    GuildChange, GuildMember, GuildNewsKind, GuildRank, GuildRecord, LEADER, VICE_LEADER,
};

use super::{GuildProblem, clean};
use crate::{Creature, CreatureId, GameEvent, MessageKind, World};

/// How many ranks a guild may have, says the manual.
const MOST_RANKS: usize = 20;
/// Longest name of a rank, in characters.
/// ASSUMED(15.40): the manual does not say.
const LONGEST_RANK: usize = 30;
const LONGEST_TITLE: usize = 30;
/// Of a rank for who only belongs to the guild.
pub(super) const MEMBER: u8 = 1;

impl World {
    /// Finds the guild of a player who comes to the world, and takes note of
    /// how it is now.
    pub(crate) fn find_own_guild(&mut self, id: CreatureId) {
        let character = self.character_of(id);
        let guild = character.and_then(|it| self.guilds.homes.get(&it).copied());
        if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
            player.guild = guild;
        }
        self.note_member(id);
    }

    /// Keeps in the guild how one of its members is, for when it is away.
    pub(crate) fn note_member(&mut self, id: CreatureId) {
        let (Some(who), Some(character)) = (self.person(id), self.character_of(id)) else {
            return;
        };
        let guild = self.guild_number(id);
        let guild = guild.and_then(|it| self.guilds.all.get_mut(&it));
        if let Some(member) = guild.and_then(|it| it.members.get_mut(&character)) {
            member.who = who;
        }
    }

    /// The guild of a character, here or not.
    #[must_use]
    pub fn guild_of_character(&self, character: u32) -> Option<&GuildRecord> {
        self.guild(*self.guilds.homes.get(&character)?)
    }

    /// Puts a player in a guild.
    ///
    /// # Errors
    /// Fails as [`admit_to_guild`](Self::admit_to_guild) does.
    pub fn join_guild(
        &mut self,
        id: CreatureId,
        guild: u32,
        rank: u32,
    ) -> Result<(), GuildProblem> {
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let member = GuildMember {
            who: self.person(id).ok_or(GuildProblem::NotAllowed)?,
            rank,
            joined_at: self.unix_time(),
            ..GuildMember::default()
        };
        self.admit_to_guild(guild, character, member)
    }

    /// Puts a character in a guild, here or not. Whether it may come is up to
    /// who calls this.
    ///
    /// # Errors
    /// Fails for who already is in one, for a rank of another guild, and for
    /// a second leader.
    pub fn admit_to_guild(
        &mut self,
        guild: u32,
        character: u32,
        member: GuildMember,
    ) -> Result<(), GuildProblem> {
        let record = self.guild(guild).ok_or(GuildProblem::NoSuchGuild)?;
        let rank = record.rank(member.rank).ok_or(GuildProblem::NotAllowed)?;
        if rank.level == LEADER && !record.members.is_empty() {
            return Err(GuildProblem::NotAllowed);
        }
        if self.guilds.homes.contains_key(&character) {
            return Err(GuildProblem::OtherHasGuild);
        }
        self.forget_candidate(character);
        self.guilds.homes.insert(character, guild);
        if let Some(record) = self.guilds.all.get_mut(&guild) {
            record.members.insert(character, member);
        }
        self.save_member(guild, character);
        if let Some(id) = self.player_of(character) {
            // It may have been listening to another one.
            self.leave_guild_channel(id);
            if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
                player.guild = Some(guild);
            }
            self.emit(GameEvent::GuildJoined { id, guild });
        }
        Ok(())
    }

    /// Takes a character out of its guild, here or not. Whether it may go is
    /// up to who calls this.
    ///
    /// # Errors
    /// Fails without a guild, and for the leader: another has to lead first.
    pub fn dismiss_from_guild(&mut self, character: u32) -> Result<(), GuildProblem> {
        let record = self.guild_of_character(character);
        let record = record.ok_or(GuildProblem::NoGuild)?;
        if record.level_of(character) == Some(LEADER) {
            return Err(GuildProblem::IsLeader);
        }
        self.take_out(record.id, character);
        Ok(())
    }

    /// The same, also for a leader that does not exist any more.
    pub(super) fn take_out(&mut self, guild: u32, character: u32) {
        let Some(record) = self.guilds.all.get_mut(&guild) else {
            return;
        };
        let was_officer = record.level_of(character) >= Some(VICE_LEADER);
        if record.members.remove(&character).is_none() {
            return;
        }
        self.guilds.homes.remove(&character);
        self.guilds.stirred.insert(guild);
        self.stir_character(character);
        let left = GuildChange::Left { guild, character };
        self.guilds.changes.push(left);
        if let Some(id) = self.player_of(character) {
            if let Some(player) = self.creature_mut(id).and_then(Creature::player_mut) {
                player.guild = None;
            }
            self.emit(GameEvent::GuildLeft { id, guild });
        }
        if was_officer {
            self.review_standing(guild);
        }
    }

    pub(super) fn leave_guild(&mut self, id: CreatureId) -> Result<(), GuildProblem> {
        let guild = self.guild_number(id).ok_or(GuildProblem::NoGuild)?;
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        self.at_peace(id)?;
        let name = self.own_name(id);
        self.dismiss_from_guild(character)?;
        self.note_news(guild, GuildNewsKind::Left, &name, "", 0, "");
        Ok(())
    }

    /// The leader and the vice leaders exclude who is below them, here or not.
    pub(super) fn exclude_member(
        &mut self,
        id: CreatureId,
        character: u32,
    ) -> Result<(), GuildProblem> {
        let guild = self.answered_by(id)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        let own = self
            .guild_seat(id)
            .and_then(|seat| record.place_of(seat.rank));
        let member = record.members.get(&character);
        let member = member.ok_or(GuildProblem::NotAllowed)?;
        if own
            .zip(record.place_of(member.rank))
            .is_none_or(|(own, other)| own >= other)
        {
            return Err(GuildProblem::NotAllowed);
        }
        let there = self.player_of(character);
        if there.is_some_and(|there| self.is_fighting(there)) {
            return Err(GuildProblem::OtherFighting);
        }
        let (name, guild_name) = (member.who.name.clone(), record.name.clone());
        self.dismiss_from_guild(character)?;
        let by = self.own_name(id);
        self.note_news(guild, GuildNewsKind::Excluded, &by, &name, 0, "");
        if let Some(there) = there {
            let text = format!("You have been excluded from the guild {guild_name}.");
            self.tell(there, MessageKind::PartyNews, &text);
        }
        Ok(())
    }

    /// Only the leader gives titles, to anyone.
    pub(super) fn give_guild_title(
        &mut self,
        id: CreatureId,
        character: u32,
        title: &str,
    ) -> Result<(), GuildProblem> {
        let guild = self.led_by(id)?;
        let title = clean(title, LONGEST_TITLE).replace('\n', " ");
        let record = self.guilds.all.get_mut(&guild);
        let member = record.and_then(|record| record.members.get_mut(&character));
        let member = member.ok_or(GuildProblem::NotAllowed)?;
        if *member.nick != *title {
            member.nick = title.as_str().into();
            let name = member.who.name.clone();
            self.save_member(guild, character);
            let by = self.own_name(id);
            self.note_news(guild, GuildNewsKind::Titled, &by, &name, 0, &title);
        }
        Ok(())
    }

    /// Whether a player is above a member of its guild, and above a rank it
    /// would give it: nobody raises another to its own place.
    #[must_use]
    pub fn may_give_rank(&self, by: CreatureId, character: u32, rank: u32) -> bool {
        let places = || {
            let record = self.guild_of(by)?;
            let own = record.place_of(self.guild_seat(by)?.rank)?;
            let other = record.place_of(record.members.get(&character)?.rank)?;
            Some((own, other, record.place_of(rank)?))
        };
        places().is_some_and(|(own, other, wanted)| own < other && own < wanted)
    }

    /// Gives a member of the guild of a player another rank.
    ///
    /// # Errors
    /// Fails for who [may not](Self::may_give_rank), and to make a vice leader
    /// of who cannot be one.
    pub fn give_rank(
        &mut self,
        by: CreatureId,
        character: u32,
        rank: u32,
    ) -> Result<(), GuildProblem> {
        if !self.may_give_rank(by, character, rank) {
            return Err(GuildProblem::NotAllowed);
        }
        let record = self.guild_of(by).ok_or(GuildProblem::NoGuild)?;
        let member = record.members.get(&character);
        let member = member.ok_or(GuildProblem::NotAllowed)?;
        if member.rank == rank {
            return Ok(());
        }
        let wanted = record.rank(rank).ok_or(GuildProblem::NotAllowed)?;
        let was = record.level_of(character).unwrap_or(MEMBER);
        if wanted.level >= VICE_LEADER && was < VICE_LEADER {
            let fit = self.may_hold_office(character, &member.who);
            fit.map_err(GuildProblem::of_other)?;
        }
        let kind = match record.place_of(rank) < record.place_of(member.rank) {
            true => GuildNewsKind::Promoted,
            false => GuildNewsKind::Demoted,
        };
        let (guild, level) = (record.id, wanted.level);
        let (name, rank_name) = (member.who.name.clone(), wanted.name.clone());
        let record = self.guilds.all.get_mut(&guild);
        if let Some(member) = record.and_then(|record| record.members.get_mut(&character)) {
            member.rank = rank;
        }
        self.save_member(guild, character);
        let who = self.own_name(by);
        self.note_news(guild, kind, &who, &name, 0, &rank_name);
        if level != was {
            self.review_standing(guild);
        }
        Ok(())
    }

    /// Adds a rank below all others.
    ///
    /// # Errors
    /// Fails for who does not lead the guild, for too many ranks and for a
    /// name that is empty or too long.
    pub fn add_rank(&mut self, by: CreatureId, name: &str) -> Result<u32, GuildProblem> {
        let (guild, mut ranks) = self.ranks_led(by)?;
        if ranks.len() >= MOST_RANKS {
            return Err(GuildProblem::TooManyRanks);
        }
        let name = rank_name(name)?;
        let id = self.guilds.next_rank;
        self.guilds.next_rank = id.checked_add(1).ok_or(GuildProblem::NotAllowed)?;
        ranks.push(GuildRank {
            id,
            name: name.clone(),
            level: MEMBER,
            goal: None,
        });
        self.set_ranks(guild, ranks);
        self.note_rank(by, GuildNewsKind::RankAdded, guild, &name);
        Ok(id)
    }

    /// # Errors
    /// Fails for who does not lead the guild and for a name that is empty or
    /// too long.
    pub fn rename_rank(
        &mut self,
        by: CreatureId,
        rank: u32,
        name: &str,
    ) -> Result<(), GuildProblem> {
        let (guild, mut ranks) = self.ranks_led(by)?;
        let name = rank_name(name)?;
        let known = ranks.iter_mut().find(|it| it.id == rank);
        known.ok_or(GuildProblem::NotAllowed)?.name = name.clone();
        self.set_ranks(guild, ranks);
        self.note_rank(by, GuildNewsKind::RankRenamed, guild, &name);
        Ok(())
    }

    /// Moves a rank to another place, counted from the highest.
    ///
    /// # Errors
    /// Fails for who does not lead the guild, and if a rank for members would
    /// be above the leader or the vice leaders.
    pub fn move_rank(&mut self, by: CreatureId, rank: u32, to: usize) -> Result<(), GuildProblem> {
        let (guild, mut ranks) = self.ranks_led(by)?;
        let from = ranks.iter().position(|it| it.id == rank);
        let from = from.filter(|_| to < ranks.len());
        let moved = ranks.remove(from.ok_or(GuildProblem::NotAllowed)?);
        ranks.insert(to, moved);
        if !ranks.is_sorted_by(|one, next| one.level >= next.level) {
            return Err(GuildProblem::RankOrder);
        }
        self.set_ranks(guild, ranks);
        Ok(())
    }

    /// # Errors
    /// Fails for who does not lead the guild, for a rank someone has, and for
    /// the last one of its level: every guild has a leader, vice leaders and
    /// members.
    pub fn remove_rank(&mut self, by: CreatureId, rank: u32) -> Result<(), GuildProblem> {
        let (guild, mut ranks) = self.ranks_led(by)?;
        let known = ranks.iter().find(|it| it.id == rank);
        let known = known.ok_or(GuildProblem::NotAllowed)?;
        let (level, name) = (known.level, known.name.clone());
        let is_last = ranks.iter().filter(|it| it.level == level).count() == 1;
        let record = self.guild(guild).ok_or(GuildProblem::NotAllowed)?;
        let is_used = record.members.values().any(|member| member.rank == rank);
        if is_last {
            return Err(GuildProblem::LastRank);
        }
        if is_used {
            return Err(GuildProblem::RankInUse);
        }
        ranks.retain(|it| it.id != rank);
        self.set_ranks(guild, ranks);
        self.note_rank(by, GuildNewsKind::RankRemoved, guild, &name);
        Ok(())
    }

    pub(super) fn note_rank(
        &mut self,
        by: CreatureId,
        kind: GuildNewsKind,
        guild: u32,
        name: &str,
    ) {
        let who = self.own_name(by);
        self.note_news(guild, kind, &who, "", 0, name);
    }

    /// The ranks of the guild a player leads.
    pub(super) fn ranks_led(&self, id: CreatureId) -> Result<(u32, Vec<GuildRank>), GuildProblem> {
        let guild = self.guild(self.led_by(id)?);
        let guild = guild.ok_or(GuildProblem::NoGuild)?;
        Ok((guild.id, guild.ranks.clone()))
    }

    pub(super) fn set_ranks(&mut self, guild: u32, ranks: Vec<GuildRank>) {
        if let Some(known) = self.guilds.all.get_mut(&guild)
            && known.ranks != ranks
        {
            known.ranks.clone_from(&ranks);
            let change = GuildChange::Ranks { guild, ranks };
            self.guilds.changes.push(change);
            self.guilds.stirred.insert(guild);
        }
    }

    pub(super) fn save_member(&mut self, guild: u32, character: u32) {
        let record = self.guilds.all.get(&guild);
        if let Some(member) = record.and_then(|record| record.members.get(&character)) {
            self.guilds.changes.push(GuildChange::Member {
                guild,
                character,
                rank: member.rank,
                nick: member.nick.clone(),
                joined_at: member.joined_at,
                is_held: member.is_held,
            });
            self.guilds.stirred.insert(guild);
        }
    }

    /// Whether a player answers for its guild.
    #[must_use]
    pub fn is_officer(&self, id: CreatureId) -> bool {
        self.guild_rank(id)
            .is_some_and(|rank| rank.level >= VICE_LEADER)
    }
}

/// A name for a rank. Two of a guild may have the same, says the manual.
fn rank_name(name: &str) -> Result<Box<str>, GuildProblem> {
    let name = name.trim();
    if name.is_empty() || name.chars().count() > LONGEST_RANK || name.contains(char::is_control) {
        return Err(GuildProblem::RankName);
    }
    Ok(name.into())
}
