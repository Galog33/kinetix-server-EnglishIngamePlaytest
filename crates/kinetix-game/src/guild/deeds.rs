// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What players ask for in the window about guilds, and what all of it needs.

use kinetix_core::{GuildDeed, GuildNewsKind, GuildPerson, LEADER, VICE_LEADER};
use kinetix_data::guilds::GuildRules;

use super::{GuildProblem, founding::Plan};
use crate::{Creature, CreatureId, Refusal, World};

impl World {
    /// Does what a player asks for, all of it or nothing.
    ///
    /// # Errors
    /// Tells why it may not.
    pub fn do_guild_deed(&mut self, id: CreatureId, deed: GuildDeed) -> Result<(), GuildProblem> {
        self.open_rules()?;
        match deed {
            GuildDeed::Found {
                name,
                motto,
                description,
                emblem,
            } => {
                let plan = Plan {
                    name: &name,
                    motto: &motto,
                    description: &description,
                    emblem,
                };
                self.found_guild(id, &plan)
            }
            GuildDeed::Uninvite(character) => self.uninvite(id, character),
            GuildDeed::Join(guild) => self.accept_invitation(id, guild),
            GuildDeed::Decline(guild) => self.decline(id, guild),
            GuildDeed::Apply { guild, message } => self.apply_to_guild(id, guild, &message),
            GuildDeed::Unapply(guild) => self.withdraw_application(id, guild),
            GuildDeed::Answer { character, accepts } => {
                self.answer_applicant(id, character, accepts)
            }
            GuildDeed::GiveRank { character, rank } => self.give_rank(id, character, rank),
            GuildDeed::GiveTitle { character, title } => {
                self.give_guild_title(id, character, &title)
            }
            GuildDeed::Exclude(character) => self.exclude_member(id, character),
            GuildDeed::Leave => self.leave_guild(id),
            GuildDeed::AddRank(name) => self.add_rank(id, &name).map(|_| ()),
            GuildDeed::RenameRank { rank, name } => self.rename_rank(id, rank, &name),
            GuildDeed::MoveRank { rank, place } => self.move_rank(id, rank, place.into()),
            GuildDeed::RemoveRank(rank) => self.remove_rank(id, rank),
            GuildDeed::SetRankGoal { rank, goal } => self.set_rank_goal(id, rank, goal),
            GuildDeed::Hold { character, is_held } => self.hold_member(id, character, is_held),
            GuildDeed::Announce(plan) => self.announce_event(id, &plan),
            GuildDeed::ChangeEvent { event, plan } => self.change_event(id, event, &plan),
            GuildDeed::CancelEvent(event) => self.cancel_event(id, event),
            GuildDeed::Deposit(gold) => {
                self.guild_of(id).ok_or(GuildProblem::NoGuild)?;
                Ok(self.give_to_guild(id, gold)?)
            }
            GuildDeed::Withdraw(gold) => {
                self.answered_by(id)?;
                Ok(self.take_from_guild(id, gold)?)
            }
            GuildDeed::Motto(text) => {
                let guild = self.answered_by(id)?;
                self.set_motto(guild, &text);
                let who = self.own_name(id);
                self.note_news(guild, GuildNewsKind::PageChanged, &who, "", 0, "");
                Ok(())
            }
            GuildDeed::Describe(text) => self.describe_guild(id, &text),
            GuildDeed::Emblem(emblem) => self.paint_emblem(id, emblem),
            GuildDeed::TakeApplications(takes) => self.take_applications(id, takes),
            GuildDeed::PassLeadership { character, name } => {
                self.pass_guild_leadership(id, character, &name)
            }
            GuildDeed::Disband(name) => self.disband_guild(id, &name),
            GuildDeed::Vote(character) => self.vote(id, character),
            GuildDeed::DeclareWar { enemy, terms } => self.declare_war(id, &enemy, terms),
            GuildDeed::ChangeTerms { war, terms } => self.change_terms(id, war, terms),
            GuildDeed::AcceptWar(war) => self.accept_war(id, war),
            GuildDeed::RefuseWar(war) => self.refuse_war(id, war),
            GuildDeed::CancelWar(war) => self.cancel_war(id, war),
            GuildDeed::Surrender { war, name } => self.surrender(id, war, &name),
        }
    }

    /// The rules, if guilds are founded and changed in this world.
    pub(super) fn open_rules(&self) -> Result<GuildRules, GuildProblem> {
        let rules = self.guild_rules.filter(|rules| rules.enabled);
        rules.ok_or(GuildProblem::Disabled)
    }

    /// Nobody changes sides in the middle of a fight.
    /// ASSUMED(15.40): on the website it is only done while one is away or
    /// at rest.
    pub(super) fn at_peace(&self, id: CreatureId) -> Result<(), GuildProblem> {
        match self.is_fighting(id) {
            true => Err(GuildProblem::Fighting),
            false => Ok(()),
        }
    }

    /// The guild a player leads.
    pub(super) fn led_by(&self, id: CreatureId) -> Result<u32, GuildProblem> {
        self.held_by(id, LEADER)
    }

    /// The guild a player answers for, as its leader or a vice leader.
    pub(super) fn answered_by(&self, id: CreatureId) -> Result<u32, GuildProblem> {
        self.held_by(id, VICE_LEADER)
    }

    fn held_by(&self, id: CreatureId, level: u8) -> Result<u32, GuildProblem> {
        let guild = self.guild_of(id).ok_or(GuildProblem::NoGuild)?.id;
        let rank = self.guild_rank(id);
        let holds = rank.is_some_and(|rank| rank.level >= level);
        holds.then_some(guild).ok_or(GuildProblem::NotAllowed)
    }

    /// Whether a character may become a leader or a vice leader.
    pub(super) fn may_hold_office(
        &self,
        character: u32,
        who: &GuildPerson,
    ) -> Result<(), GuildProblem> {
        let who = &self.person_now(character, who);
        let rules = self.open_rules()?;
        if rules.premium && !self.has_premium_time(character, who) {
            return Err(GuildProblem::Premium);
        }
        if rules.one_office_per_account && who.account != 0 {
            let others = self.guilds().flat_map(|guild| {
                let officers = guild.members_of(LEADER);
                officers.chain(guild.members_of(VICE_LEADER))
            });
            let mut others = others.filter(|(other, _)| *other != character);
            if others.any(|(_, member)| member.who.account == who.account) {
                return Err(GuildProblem::HasOffice);
            }
        }
        Ok(())
    }

    /// Whether a character, here or not, has premium time.
    #[must_use]
    pub fn has_premium_time(&self, character: u32, who: &GuildPerson) -> bool {
        let here = self.player_of(character);
        let player = here.and_then(|id| self.creature(id)?.player());
        let unix = self.unix_time();
        player.map_or(who.premium_until > unix, |player| player.is_premium(unix))
    }

    /// How a character is now if it is here, or else as it was when it left.
    #[must_use]
    pub fn person_now(&self, character: u32, who: &GuildPerson) -> GuildPerson {
        let here = self.player_of(character);
        here.and_then(|id| self.person(id))
            .unwrap_or_else(|| who.clone())
    }

    pub(super) fn own_name(&self, id: CreatureId) -> Box<str> {
        self.creature(id)
            .map_or_else(Box::default, |creature: &Creature| {
                creature.name.as_ref().into()
            })
    }

    /// The name of a member of any guild.
    pub(super) fn name_of(&self, character: u32) -> Box<str> {
        let member = self
            .guild_of_character(character)
            .and_then(|guild| guild.members.get(&character));
        member.map_or_else(Box::default, |member| member.who.name.clone())
    }
}

impl From<Refusal> for GuildProblem {
    fn from(refusal: Refusal) -> Self {
        match refusal {
            Refusal::NotEnoughMoney => Self::NotEnoughGold,
            _ => Self::NotAllowed,
        }
    }
}

impl GuildProblem {
    /// The same, about someone else.
    pub(super) fn of_other(self) -> Self {
        match self {
            Self::Premium => Self::OtherPremium,
            Self::HasOffice => Self::OtherHasOffice,
            Self::HasGuild => Self::OtherHasGuild,
            Self::Fighting => Self::OtherFighting,
            _ => self,
        }
    }
}
