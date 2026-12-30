// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How characters come to a guild: it invites them, or they apply.

use kinetix_core::{
    GuildApplicant, GuildChange, GuildInvitation, GuildMember, GuildNewsKind, GuildPerson,
};

use super::{GuildProblem, clean};
use crate::{CreatureId, MessageKind, World};

const DAY: u64 = 24 * 60 * 60;
/// Longest message of an application, in characters.
/// ASSUMED(15.40): the manual does not say.
pub const LONGEST_APPLICATION: usize = 255;
/// How many a guild may have waiting, and how many a character may, of each
/// kind. Ours: nothing that players add may grow without end.
const MOST_WAITING: usize = 500;
const MOST_APPLICATIONS: usize = 10;

impl World {
    /// Whether a player may invite anyone now.
    ///
    /// # Errors
    /// Tells why not.
    pub fn may_invite(&self, id: CreatureId) -> Result<(), GuildProblem> {
        self.open_rules()?;
        let guild = self.answered_by(id)?;
        if self.is_closed_by_war(guild) {
            return Err(GuildProblem::AtWar);
        }
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        if record.invited.len() >= MOST_WAITING {
            return Err(GuildProblem::TooMany);
        }
        Ok(())
    }

    /// Invites a character, here or not, to the guild of a player.
    ///
    /// # Errors
    /// Fails for who [may not](Self::may_invite), and for who has a guild or
    /// was invited already.
    pub fn invite_to_guild(
        &mut self,
        id: CreatureId,
        character: u32,
        who: GuildPerson,
    ) -> Result<(), GuildProblem> {
        self.may_invite(id)?;
        let guild = self.answered_by(id)?;
        if self.guilds.homes.contains_key(&character) {
            return Err(GuildProblem::OtherHasGuild);
        }
        let at = self.unix_time();
        let record = self.guilds.all.get_mut(&guild);
        let record = record.ok_or(GuildProblem::NoGuild)?;
        if record.invited.contains_key(&character) {
            return Err(GuildProblem::AlreadyInvited);
        }
        let (name, guild_name) = (who.name.clone(), record.name.clone());
        let invitation = GuildInvitation { who, at };
        record.invited.insert(character, invitation);
        self.guilds.changes.push(GuildChange::Invited {
            guild,
            character,
            at,
        });
        let by = self.own_name(id);
        self.note_news(guild, GuildNewsKind::Invited, &by, &name, 0, "");
        self.stir_character(character);
        if let Some(other) = self.player_of(character) {
            let text = format!("{by} has invited you to join the guild {guild_name}.");
            self.tell(other, MessageKind::PartyNews, &text);
        }
        Ok(())
    }

    /// Everything that has to be known of a player to invite it.
    #[must_use]
    pub fn person(&self, id: CreatureId) -> Option<GuildPerson> {
        let creature = self.creature(id)?;
        let player = creature.player()?;
        // Staff counts as premium without having paid for it.
        let lasts = match player.is_premium(self.unix_time()) {
            true if u64::from(player.premium_until) <= self.unix_time() => u32::MAX,
            _ => player.premium_until,
        };
        Some(GuildPerson {
            name: creature.name.as_ref().into(),
            account: player.account,
            premium_until: lasts.into(),
            vocation: player.vocation,
            experience: player.experience,
            achievement_points: self.achievement_points(id),
        })
    }

    pub(super) fn uninvite(&mut self, id: CreatureId, character: u32) -> Result<(), GuildProblem> {
        let guild = self.answered_by(id)?;
        let name = self.drop_invitation(guild, character);
        let name = name.ok_or(GuildProblem::NotAllowed)?;
        let by = self.own_name(id);
        let kind = GuildNewsKind::InvitationCancelled;
        self.note_news(guild, kind, &by, &name, 0, "");
        Ok(())
    }

    pub(super) fn decline(&mut self, id: CreatureId, guild: u32) -> Result<(), GuildProblem> {
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let name = self.drop_invitation(guild, character);
        let name = name.ok_or(GuildProblem::NotAllowed)?;
        let kind = GuildNewsKind::InvitationDeclined;
        self.note_news(guild, kind, &name, "", 0, "");
        Ok(())
    }

    fn drop_invitation(&mut self, guild: u32, character: u32) -> Option<Box<str>> {
        let record = self.guilds.all.get_mut(&guild)?;
        let gone = record.invited.remove(&character)?;
        let change = GuildChange::Uninvited { guild, character };
        self.guilds.changes.push(change);
        self.stir_character(character);
        Some(gone.who.name)
    }

    /// Accepts an invitation. Who had one may still come after the guild
    /// declares a war, says the manual.
    pub(super) fn accept_invitation(
        &mut self,
        id: CreatureId,
        guild: u32,
    ) -> Result<(), GuildProblem> {
        if self.guild_number(id).is_some() {
            return Err(GuildProblem::HasGuild);
        }
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let record = self.guild(guild).ok_or(GuildProblem::NotAllowed)?;
        if !record.invited.contains_key(&character) {
            return Err(GuildProblem::NotAllowed);
        }
        self.at_peace(id)?;
        let who = self.person(id).ok_or(GuildProblem::NotAllowed)?;
        self.come_to_guild(guild, character, who)
    }

    /// Makes a character a member of the lowest rank.
    fn come_to_guild(
        &mut self,
        guild: u32,
        character: u32,
        who: GuildPerson,
    ) -> Result<(), GuildProblem> {
        let most = self.open_rules()?.maximum_members;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        if most != 0 && record.members.len() >= usize::try_from(most).unwrap_or(usize::MAX) {
            return Err(GuildProblem::Full);
        }
        let lowest = record.ranks.last().ok_or(GuildProblem::NotAllowed)?.id;
        let name = who.name.clone();
        let member = GuildMember {
            who,
            rank: lowest,
            joined_at: self.unix_time(),
            ..GuildMember::default()
        };
        self.admit_to_guild(guild, character, member)?;
        self.note_news(guild, GuildNewsKind::Joined, &name, "", 0, "");
        Ok(())
    }

    /// Forgets what a character that found a guild was waiting for.
    pub(super) fn forget_candidate(&mut self, character: u32) {
        let mut gone = Vec::new();
        for record in self.guilds.all.values_mut() {
            let guild = record.id;
            if record.invited.remove(&character).is_some() {
                gone.push(GuildChange::Uninvited { guild, character });
                self.guilds.stirred.insert(guild);
            }
            if record.applicants.remove(&character).is_some() {
                gone.push(GuildChange::ApplicationGone { guild, character });
                self.guilds.stirred.insert(guild);
            }
        }
        self.guilds.changes.append(&mut gone);
        self.stir_character(character);
    }

    /// Whether a character waits for the answer of any guild.
    #[must_use]
    pub fn has_applied(&self, character: u32) -> bool {
        let mut waiting = self.applications_of(character);
        waiting.any(|(_, application)| application.refused_at == 0)
    }

    /// Those that a character sent, also those that were refused.
    pub fn applications_of(
        &self,
        character: u32,
    ) -> impl Iterator<Item = (&kinetix_core::GuildRecord, &GuildApplicant)> {
        let guilds = self.guilds.all.values();
        guilds.filter_map(move |guild| Some((guild, guild.applicants.get(&character)?)))
    }

    /// The guilds that invited a character.
    pub fn invitations_of(
        &self,
        character: u32,
    ) -> impl Iterator<Item = (&kinetix_core::GuildRecord, &GuildInvitation)> {
        let guilds = self.guilds.all.values();
        guilds.filter_map(move |guild| Some((guild, guild.invited.get(&character)?)))
    }

    pub(super) fn apply_to_guild(
        &mut self,
        id: CreatureId,
        guild: u32,
        message: &str,
    ) -> Result<(), GuildProblem> {
        if !self.open_rules()?.applications {
            return Err(GuildProblem::Disabled);
        }
        if self.guild_number(id).is_some() {
            return Err(GuildProblem::HasGuild);
        }
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let who = self.person(id).ok_or(GuildProblem::NotAllowed)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoSuchGuild)?;
        match record.applicants.get(&character) {
            Some(before) if before.refused_at == 0 => return Err(GuildProblem::AlreadyApplied),
            Some(_) => return Err(GuildProblem::AppliedTooSoon),
            None => {}
        }
        if !record.takes_applications {
            return Err(GuildProblem::NoApplications);
        }
        let waiting = self.applications_of(character);
        if record.applicants.len() >= MOST_WAITING
            || waiting.filter(|(_, it)| it.refused_at == 0).count() >= MOST_APPLICATIONS
        {
            return Err(GuildProblem::TooMany);
        }
        let message: Box<str> = clean(message, LONGEST_APPLICATION).into();
        let at = self.unix_time();
        let name = who.name.clone();
        let applicant = GuildApplicant {
            who,
            message: message.clone(),
            at,
            refused_at: 0,
        };
        if let Some(record) = self.guilds.all.get_mut(&guild) {
            record.applicants.insert(character, applicant);
        }
        self.guilds.changes.push(GuildChange::Applied {
            guild,
            character,
            message,
            at,
        });
        self.note_news(guild, GuildNewsKind::Applied, &name, "", 0, "");
        self.stir_character(character);
        for officer in self.guild_members(guild).collect::<Vec<_>>() {
            if self.is_officer(officer) {
                let text = format!("{name} has applied to join your guild.");
                self.tell(officer, MessageKind::PartyNews, &text);
            }
        }
        Ok(())
    }

    /// Takes an application back. One that was refused stays, or it could be
    /// sent again at once.
    pub(super) fn withdraw_application(
        &mut self,
        id: CreatureId,
        guild: u32,
    ) -> Result<(), GuildProblem> {
        let character = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let record = self.guilds.all.get_mut(&guild);
        let record = record.ok_or(GuildProblem::NotAllowed)?;
        let waits = |it: &GuildApplicant| it.refused_at == 0;
        if !record.applicants.get(&character).is_some_and(waits) {
            return Err(GuildProblem::NotAllowed);
        }
        record.applicants.remove(&character);
        let change = GuildChange::ApplicationGone { guild, character };
        self.guilds.changes.push(change);
        let name = self.own_name(id);
        let kind = GuildNewsKind::ApplicationWithdrawn;
        self.note_news(guild, kind, &name, "", 0, "");
        self.stir_character(character);
        Ok(())
    }

    pub(super) fn answer_applicant(
        &mut self,
        id: CreatureId,
        character: u32,
        accepts: bool,
    ) -> Result<(), GuildProblem> {
        if !self.open_rules()?.applications {
            return Err(GuildProblem::Disabled);
        }
        let guild = self.answered_by(id)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        let applicant = record.applicants.get(&character);
        let applicant = applicant.filter(|it| it.refused_at == 0);
        let who = applicant.ok_or(GuildProblem::NotAllowed)?.who.clone();
        let (name, guild_name) = (who.name.clone(), record.name.clone());
        let other = self.player_of(character);
        let text = if accepts {
            // ASSUMED(15.40): the manual says it of invitations. Else a guild
            // could get around that by letting people apply.
            if self.is_closed_by_war(guild) {
                return Err(GuildProblem::AtWar);
            }
            if other.is_some_and(|other| self.is_fighting(other)) {
                return Err(GuildProblem::OtherFighting);
            }
            let who = other.and_then(|other| self.person(other)).unwrap_or(who);
            self.come_to_guild(guild, character, who)?;
            format!("Your application to the guild {guild_name} has been accepted.")
        } else {
            let at = self.unix_time();
            let record = self.guilds.all.get_mut(&guild);
            if let Some(it) = record.and_then(|record| record.applicants.get_mut(&character)) {
                it.refused_at = at;
            }
            self.guilds.changes.push(GuildChange::ApplicantRefused {
                guild,
                character,
                at,
            });
            let by = self.own_name(id);
            let kind = GuildNewsKind::ApplicationRefused;
            self.note_news(guild, kind, &by, &name, 0, "");
            self.stir_character(character);
            format!("Your application to the guild {guild_name} has been rejected.")
        };
        if let Some(other) = other {
            self.tell(other, MessageKind::PartyNews, &text);
        }
        Ok(())
    }

    /// Forgets applications that nobody answered in time, and those refused
    /// so long ago that there may be another one.
    pub(super) fn forget_old_applications(&mut self) {
        let days = self.guild_rules.map_or(30, |rules| rules.application_days);
        let now = self.unix_time();
        let is_old = |it: &GuildApplicant| it.at.max(it.refused_at) + u64::from(days) * DAY <= now;
        for record in self.guilds.all.values_mut() {
            let guild = record.id;
            let gone = record.applicants.extract_if(.., |_, it| is_old(it));
            let gone = gone.map(|(character, _)| GuildChange::ApplicationGone { guild, character });
            self.guilds.changes.extend(gone);
        }
    }

    /// Somebody else has a character now: it leaves all that has to do with
    /// guilds behind.
    pub fn forget_sold_character(&mut self, character: u32) {
        self.forget_candidate(character);
        // Who is in a guild cannot be put on sale, and nobody comes to one
        // while on sale.
        let _ = self.dismiss_from_guild(character);
    }
}
