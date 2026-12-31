// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What a guild needs to go on: one leader and enough vice leaders, all with
//! premium time. It is told how long it has to find who is missing.

use std::cmp::Reverse;

use kinetix_core::{Data, GuildChange, GuildNewsKind, GuildRecord, LEADER, VICE_LEADER, WarOffer};

use super::{GuildProblem, roster::MEMBER};
use crate::{CreatureId, World};

const DAY: u64 = 24 * 60 * 60;
/// The last day on which guilds were warned that they are about to end.
const WARNED: &str = "guilds.warned-on";

impl World {
    /// How many leaders and vice leaders of a guild count: those who stay and
    /// have premium, if that matters here.
    #[must_use]
    pub fn standing_officers(&self, record: &GuildRecord) -> usize {
        let needs_premium = self.guild_rules.is_some_and(|rules| rules.premium);
        let officers = record.members_of(LEADER);
        let officers = officers.chain(record.members_of(VICE_LEADER));
        let count = officers.filter(|(character, member)| {
            member.leaves_at == 0
                && (!needs_premium || self.has_premium_time(*character, &member.who))
        });
        count.count()
    }

    /// Looks again at whether a guild has whom it needs, after who leads it
    /// changed or a day went by.
    pub(super) fn review_standing(&mut self, guild: u32) {
        let Ok(rules) = self.open_rules() else {
            return;
        };
        let Some(record) = self.guild(guild) else {
            return;
        };
        let needed = match rules.vice_leaders {
            0 => 0,
            vice_leaders => usize::from(vice_leaders) + 1,
        };
        let is_enough = record.leader().is_some() && self.standing_officers(record) >= needed;
        let now = self.unix_time();
        let after = |days: u16| now + u64::from(days) * DAY;
        let was = (record.is_active, record.ends_at);
        let is = match was {
            _ if is_enough => (true, 0),
            (false, 0) => (false, after(rules.days_to_form)),
            (true, 0) => (true, after(rules.days_to_recover)),
            _ => was,
        };
        self.set_deadline(guild, is);
    }

    fn set_deadline(&mut self, guild: u32, (is_active, ends_at): (bool, u64)) {
        if let Some(record) = self.guilds.all.get_mut(&guild)
            && (record.is_active, record.ends_at) != (is_active, ends_at)
        {
            (record.is_active, record.ends_at) = (is_active, ends_at);
            self.guilds.stirred.insert(guild);
            self.guilds.changes.push(GuildChange::Standing {
                guild,
                is_active,
                ends_at,
            });
        }
    }

    /// Writes to the leaders and vice leaders of every guild that is about to
    /// end, with each server save until then, says the support of the official
    /// game. A guild that is still being formed knows it.
    fn warn_ending_guilds(&mut self) {
        let today = Some(Data::Whole(self.server_day().into()));
        if self.data.get(WARNED) == today.as_ref() {
            return;
        }
        self.data.set(WARNED, today);
        let ending = self.guilds.all.iter();
        let ending = ending.filter(|(_, it)| it.is_active && it.ends_at != 0);
        for guild in ending.map(|(guild, _)| *guild).collect::<Vec<_>>() {
            self.warn_officers(guild);
        }
    }

    /// ASSUMED(15.40): the words are not known.
    fn warn_officers(&mut self, guild: u32) {
        let now = self.unix_time();
        let Some(record) = self.guild(guild) else {
            return;
        };
        let days = record.ends_at.saturating_sub(now).div_ceil(DAY);
        let days = format!("{days} day{}", if days == 1 { "" } else { "s" });
        let text = format!(
            "Warning!\nYour guild {} does not have a leader and enough vice leaders with \
             premium time any more. Find who is missing within {days} or the guild \
             will be disbanded.",
            record.name
        );
        let officers = record.members_of(LEADER);
        let officers = officers.chain(record.members_of(VICE_LEADER));
        for character in officers.map(|(character, _)| character).collect::<Vec<_>>() {
            self.send_letter(character, &text);
        }
    }

    /// Does everything about guilds that waits for the server save: who was
    /// deleted leaves, guilds without whom they need end, and wars begin. Call
    /// it before anyone comes in; from then on it is done once a day.
    pub fn review_guilds(&mut self) {
        self.guilds.reviewed_on = Some(self.server_day());
        self.forget_old_applications();
        self.dismiss_deleted();
        let is_open = self.open_rules().is_ok();
        for guild in self.guilds.all.keys().copied().collect::<Vec<_>>() {
            if is_open {
                self.review_guild(guild);
            } else if let Some(record) = self.guild(guild) {
                // Nobody could find a vice leader now. The time to do so
                // begins again once guilds are open.
                self.set_deadline(guild, (record.is_active, 0));
            }
        }
        self.warn_ending_guilds();
        self.promote_members();
        self.review_offers();
    }

    /// Reviews guilds if a day began since the last time.
    pub(crate) fn review_guilds_daily(&mut self) {
        let day = self.server_day();
        if self.guilds.reviewed_on.is_some_and(|last| last != day) {
            self.review_guilds();
        }
    }

    fn dismiss_deleted(&mut self) {
        let now = self.unix_time();
        let mut gone = Vec::new();
        for (&guild, record) in &self.guilds.all {
            let members = record.members.iter();
            let members = members.filter(|(_, it)| it.leaves_at != 0 && it.leaves_at <= now);
            gone.extend(members.map(|(&it, member)| (guild, it, member.who.name.clone())));
        }
        for (guild, character, name) in gone {
            self.take_out(guild, character);
            self.note_news(guild, GuildNewsKind::Deleted, &name, "", 0, "");
        }
    }

    fn review_guild(&mut self, guild: u32) {
        let now = self.unix_time();
        let Some(record) = self.guild(guild) else {
            return;
        };
        let is_due = record.ends_at != 0 && record.ends_at <= now;
        if record.leader().is_some() {
            // The leader stays after all.
            if !record.votes.is_empty() {
                self.forget_votes(guild);
            }
            self.review_standing(guild);
        } else if record.ends_at == 0 {
            // The vice leaders have until then to choose one of them.
            let leaves = record.members_of(LEADER).map(|(_, it)| it.leaves_at).max();
            let days = self.guild_rules.map_or(1, |rules| rules.days_to_recover);
            let until = leaves.unwrap_or_else(|| now + u64::from(days) * DAY);
            self.set_deadline(guild, (record.is_active, until));
        } else if is_due {
            self.elect(guild);
        }
        // Who was found just now may have been the one that was missing.
        let record = self.guild(guild);
        if record.is_some_and(|it| it.ends_at != 0 && it.ends_at <= now) {
            self.end_guild(guild);
        }
    }

    /// Whether a guild lacks a leader, so that its vice leaders choose one.
    #[must_use]
    pub fn is_electing(&self, record: &GuildRecord) -> bool {
        record.leader().is_none()
    }

    pub(super) fn vote(&mut self, id: CreatureId, for_whom: u32) -> Result<(), GuildProblem> {
        self.open_rules()?;
        let by = self.character_of(id).ok_or(GuildProblem::NotAllowed)?;
        let record = self.guild_of(id).ok_or(GuildProblem::NoGuild)?;
        let is_vice = |character| record.level_of(character) == Some(VICE_LEADER);
        if !self.is_electing(record) || !is_vice(by) || !is_vice(for_whom) {
            return Err(GuildProblem::NotAllowed);
        }
        let guild = record.id;
        let vices: Vec<_> = record.members_of(VICE_LEADER).map(|(it, _)| it).collect();
        if let Some(record) = self.guilds.all.get_mut(&guild) {
            record.votes.insert(by, for_whom);
            let is_last = vices.iter().all(|vice| record.votes.contains_key(vice));
            self.guilds.stirred.insert(guild);
            self.guilds.changes.push(GuildChange::Vote {
                guild,
                by,
                for_whom,
            });
            if is_last {
                self.elect(guild);
            }
        }
        Ok(())
    }

    /// The vice leader with the most votes leads from now on; of many, the one
    /// who has been a member for longest. Votes for who has no premium or is
    /// about to be deleted do not count, says the manual.
    fn elect(&mut self, guild: u32) {
        let Some(record) = self.guild(guild) else {
            return;
        };
        let needs_premium = self.guild_rules.is_some_and(|rules| rules.premium);
        let able = record.members_of(VICE_LEADER).filter(|(character, it)| {
            it.leaves_at == 0 && (!needs_premium || self.has_premium_time(*character, &it.who))
        });
        let voted = able.filter_map(|(character, member)| {
            let votes = record.votes.iter();
            let votes = votes.filter(|(by, whom)| {
                **whom == character && record.level_of(**by) == Some(VICE_LEADER)
            });
            let votes = votes.count();
            (votes > 0).then_some((votes, Reverse(member.joined_at), character))
        });
        let chosen = voted.max().map(|(_, _, character)| character);
        self.forget_votes(guild);
        if let Some(chosen) = chosen {
            // There is one vice leader less now, and new time to find another.
            let is_active = self.guild(guild).is_some_and(|it| it.is_active);
            self.set_deadline(guild, (is_active, 0));
            self.crown(guild, chosen);
        }
    }

    pub(super) fn forget_votes(&mut self, guild: u32) {
        if let Some(record) = self.guilds.all.get_mut(&guild)
            && !record.votes.is_empty()
        {
            record.votes.clear();
            self.guilds.changes.push(GuildChange::VotesGone { guild });
        }
    }

    pub(super) fn pass_guild_leadership(
        &mut self,
        id: CreatureId,
        character: u32,
        name: &str,
    ) -> Result<(), GuildProblem> {
        let guild = self.led_by(id)?;
        let record = self.guild(guild).ok_or(GuildProblem::NoGuild)?;
        let member = record.members.get(&character);
        let member =
            member.filter(|it| it.leaves_at == 0 && self.character_of(id) != Some(character));
        let who = member.ok_or(GuildProblem::NotAllowed)?.who.clone();
        self.confirm_name(guild, name)?;
        self.may_hold_office(character, &who)
            .map_err(GuildProblem::of_other)?;
        self.crown(guild, character);
        Ok(())
    }

    /// Makes a member the leader. Whoever was it becomes a vice leader, or a
    /// member if it is about to be deleted.
    ///
    /// ASSUMED(15.40): the manual does not say what who resigns becomes. A
    /// guildhall follows when the server next starts, as it says.
    fn crown(&mut self, guild: u32, character: u32) {
        let Some(record) = self.guilds.all.get_mut(&guild) else {
            return;
        };
        let rank = |level: u8| record.ranks.iter().find(|it| it.level == level);
        let ranks = [LEADER, VICE_LEADER, MEMBER].map(|level| rank(level).map(|it| it.id));
        let [Some(leader), Some(vice), Some(member)] = ranks else {
            return;
        };
        let mut moved = Vec::new();
        for (&it, known) in &mut record.members {
            if it == character {
                known.rank = leader;
            } else if known.rank == leader {
                known.rank = if known.leaves_at == 0 { vice } else { member };
            } else {
                continue;
            }
            moved.push(it);
        }
        for it in moved {
            self.save_member(guild, it);
        }
        let name = self.name_of(character);
        self.note_news(guild, GuildNewsKind::NewLeader, &name, "", 0, "");
        self.tell_guild(guild, &format!("{name} is now the leader of the guild."));
        self.review_standing(guild);
    }

    /// Whether a guild may be at war: it has whom it needs, and is neither
    /// being formed nor about to end.
    pub(super) fn is_ready_for_war(&self, guild: u32) -> bool {
        let needed = self.guild_rules.map_or(0, |rules| rules.vice_leaders);
        self.guild(guild).is_some_and(|record| {
            record.is_active
                && record.ends_at == 0
                && record.leader().is_some()
                && record.members_of(VICE_LEADER).count() >= needed.into()
        })
    }

    /// Whether a guild declared a war or is in one, or will soon be.
    #[must_use]
    pub fn is_closed_by_war(&self, guild: u32) -> bool {
        let counts = |it: &WarOffer| {
            it.guilds.first() == Some(&guild) || (it.is_accepted && it.guilds.contains(&guild))
        };
        self.guilds.offers.values().any(counts)
            || self.current_wars().any(|war| war.guilds.contains(&guild))
    }
}
