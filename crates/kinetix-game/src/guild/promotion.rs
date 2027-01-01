// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Ranks that members get by themselves, for their days in the guild, their
//! level or their achievement points.

use kinetix_core::{GoalKind, GuildMember, GuildNewsKind, GuildRecord, RankGoal};

use super::{GuildProblem, roster::MEMBER};
use crate::{CreatureId, MessageKind, World, level_for_experience};

const DAY: u64 = 24 * 60 * 60;
/// Far above what anyone reaches.
const LARGEST_GOAL: u32 = 99_999;

impl World {
    /// Says what it takes to get a rank by itself; `None` if only the others
    /// give it. Nobody becomes a leader or vice leader this way, says the
    /// manual, and only the leader decides about it.
    pub(super) fn set_rank_goal(
        &mut self,
        by: CreatureId,
        rank: u32,
        goal: Option<RankGoal>,
    ) -> Result<(), GuildProblem> {
        if !self.open_rules()?.automatic_promotion {
            return Err(GuildProblem::Disabled);
        }
        let (guild, mut ranks) = self.ranks_led(by)?;
        let known = ranks.iter_mut().find(|it| it.id == rank);
        let known = known.filter(|it| it.level == MEMBER);
        let known = known.ok_or(GuildProblem::NotAllowed)?;
        if goal.is_some_and(|goal| goal.amount == 0 || goal.amount > LARGEST_GOAL) {
            return Err(GuildProblem::RankGoal);
        }
        if known.goal == goal {
            return Ok(());
        }
        known.goal = goal;
        let name = known.name.clone();
        self.set_ranks(guild, ranks);
        self.note_rank(by, GuildNewsKind::RankGoal, guild, &name);
        Ok(())
    }

    /// Keeps a member from getting ranks by itself, or lets it again. The
    /// manual leaves it to the leader, for each member.
    pub(super) fn hold_member(
        &mut self,
        by: CreatureId,
        character: u32,
        is_held: bool,
    ) -> Result<(), GuildProblem> {
        if !self.open_rules()?.automatic_promotion {
            return Err(GuildProblem::Disabled);
        }
        let guild = self.led_by(by)?;
        let record = self.guilds.all.get_mut(&guild);
        let member = record.and_then(|record| record.members.get_mut(&character));
        let member = member.ok_or(GuildProblem::NotAllowed)?;
        if member.is_held == is_held {
            return Ok(());
        }
        member.is_held = is_held;
        let name = member.who.name.clone();
        self.save_member(guild, character);
        let kind = match is_held {
            true => GuildNewsKind::Held,
            false => GuildNewsKind::Released,
        };
        let by = self.own_name(by);
        self.note_news(guild, kind, &by, &name, 0, "");
        Ok(())
    }

    /// Gives members the ranks they have earned. The manual says that it is
    /// looked at once a day, and that nobody loses a rank for not being fit
    /// for it any more.
    pub(super) fn promote_members(&mut self) {
        if !self.open_rules().is_ok_and(|it| it.automatic_promotion) {
            return;
        }
        let mut earned = Vec::new();
        for (&guild, record) in &self.guilds.all {
            if record.ranks.iter().all(|rank| rank.goal.is_none()) {
                continue;
            }
            let members = record.members.iter();
            earned.extend(members.filter_map(|(&character, member)| {
                let rank = self.rank_earned(record, character, member)?;
                Some((guild, character, rank))
            }));
        }
        for (guild, character, rank) in earned {
            self.advance(guild, character, rank);
        }
    }

    /// The highest rank above its own that a member has earned. It has to
    /// reach the goals of all the ranks below that one too, also of those it
    /// never had.
    fn rank_earned(&self, record: &GuildRecord, character: u32, it: &GuildMember) -> Option<u32> {
        let own = record.place_of(it.rank)?;
        if it.is_held || record.ranks.get(own)?.level != MEMBER {
            return None;
        }
        let who = self.person_now(character, &it.who);
        let has = |goal: RankGoal| {
            let amount = u64::from(goal.amount);
            match goal.kind {
                GoalKind::Days => self.unix_time().saturating_sub(it.joined_at) / DAY >= amount,
                GoalKind::Level => u64::from(level_for_experience(who.experience)) >= amount,
                GoalKind::AchievementPoints => u64::from(who.achievement_points) >= amount,
            }
        };
        let ranks = record.ranks.iter().enumerate().rev();
        let ranks =
            ranks.take_while(|(_, rank)| rank.level == MEMBER && rank.goal.is_none_or(&has));
        let earned = ranks.filter(|(place, rank)| *place < own && rank.goal.is_some());
        earned.last().map(|(_, rank)| rank.id)
    }

    fn advance(&mut self, guild: u32, character: u32, rank: u32) {
        let Some(record) = self.guilds.all.get_mut(&guild) else {
            return;
        };
        let name = record.rank(rank).map(|rank| rank.name.clone());
        let member = record.members.get_mut(&character);
        let Some((member, rank_name)) = member.zip(name) else {
            return;
        };
        member.rank = rank;
        let who = member.who.name.clone();
        self.save_member(guild, character);
        self.note_news(guild, GuildNewsKind::Advanced, &who, "", 0, &rank_name);
        if let Some(id) = self.player_of(character) {
            let text = format!("You have been promoted to {rank_name} in your guild.");
            self.tell(id, MessageKind::PartyNews, &text);
        }
    }
}
