// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Wars that are declared: both guilds agree on the terms, and the next server
//! save begins it.

use kinetix_core::{GuildChange, GuildNewsKind, GuildWar, WarEnd, WarOffer, WarTerms};

use super::{GuildProblem, clean};
use crate::{CreatureId, GameEvent, World};

const DAY: u64 = 24 * 60 * 60;
/// Longest comment of a declaration, in characters.
/// ASSUMED(15.40): the manual does not say.
pub const LONGEST_COMMENT: usize = 255;
/// For how long two guilds cannot declare war after one refused it.
const TRUCE: u64 = 7 * DAY;

impl World {
    /// The wars of a guild that did not begin yet.
    pub fn war_offers_of(&self, guild: u32) -> impl Iterator<Item = &WarOffer> {
        let offers = self.guilds.offers.values();
        offers.filter(move |it| it.guilds.contains(&guild))
    }

    /// The wars a guild is fighting.
    pub fn wars_of(&self, guild: u32) -> impl Iterator<Item = &GuildWar> {
        self.current_wars()
            .filter(move |it| it.guilds.contains(&guild))
    }

    /// Wars and declarations of a guild, which may not be too many. Those
    /// that others only declared do not count.
    fn war_load(&self, guild: u32) -> usize {
        let declared = self.war_offers_of(guild);
        let declared = declared.filter(|it| it.is_accepted || it.guilds.first() == Some(&guild));
        declared.count() + self.wars_of(guild).count()
    }

    fn may_start_wars(&self) -> Result<kinetix_data::guilds::WarRules, GuildProblem> {
        let rules = self.open_rules()?;
        rules
            .wars
            .then_some(rules.war)
            .ok_or(GuildProblem::Disabled)
    }

    fn fair_terms(&self, terms: WarTerms) -> Result<WarTerms, GuildProblem> {
        let rules = self.may_start_wars()?;
        let is_fair = (rules.minimum_days..=rules.maximum_days).contains(&terms.days)
            && (rules.minimum_kills..=rules.maximum_kills).contains(&terms.kill_limit)
            && terms.fees.iter().all(|&fee| fee <= rules.maximum_fee);
        if !is_fair {
            return Err(GuildProblem::Terms);
        }
        let comment = clean(&terms.comment, LONGEST_COMMENT).into();
        Ok(WarTerms { comment, ..terms })
    }

    pub(super) fn declare_war(
        &mut self,
        id: CreatureId,
        enemy: &str,
        terms: WarTerms,
    ) -> Result<(), GuildProblem> {
        let rules = self.may_start_wars()?;
        let guild = self.led_by(id)?;
        let terms = self.fair_terms(terms)?;
        let enemy = self.guild_named(enemy).ok_or(GuildProblem::NoSuchGuild)?.id;
        if enemy == guild {
            return Err(GuildProblem::NoSuchGuild);
        }
        if !self.is_ready_for_war(guild) {
            return Err(GuildProblem::NotReady);
        }
        if !self.is_ready_for_war(enemy) {
            return Err(GuildProblem::OtherNotReady);
        }
        let is_known = |guilds: &[u32; 2]| guilds.contains(&enemy);
        if self.war_between(guild, enemy).is_some()
            || self.war_offers_of(guild).any(|it| is_known(&it.guilds))
        {
            return Err(GuildProblem::AlreadyAtWar);
        }
        let now = self.unix_time();
        let mut truces = self.guilds.truces.iter();
        if truces.any(|(pair, at)| pair.contains(&guild) && is_known(pair) && at + TRUCE > now) {
            return Err(GuildProblem::Truce);
        }
        if self.war_load(guild) >= rules.maximum.into() {
            return Err(GuildProblem::TooManyWars);
        }
        let war = self.guilds.next_war.max(1);
        self.guilds.next_war = war.checked_add(1).ok_or(GuildProblem::NotAllowed)?;
        let offer = WarOffer {
            id: war,
            guilds: [guild, enemy],
            terms,
            at: now,
            turn: enemy,
            is_accepted: false,
        };
        self.keep_offer(offer);
        let (one, other) = (self.guild_called(guild), self.guild_called(enemy));
        let text = format!("{one} has declared war on {other}.");
        for (guild, about) in [(guild, &other), (enemy, &one)] {
            self.tell_guild(guild, &text);
            let who = self.own_name(id);
            self.note_news(guild, GuildNewsKind::WarDeclared, &who, about, 0, "");
        }
        Ok(())
    }

    fn keep_offer(&mut self, offer: WarOffer) {
        let names = offer.guilds.map(|guild| self.guild_called(guild));
        self.guilds.stirred.extend(offer.guilds);
        self.guilds.offers.insert(offer.id, offer.clone());
        self.guilds.changes.push(GuildChange::Offer {
            offer: Box::new(offer),
            names,
        });
    }

    /// Forgets a war that never began.
    pub(super) fn drop_offer(&mut self, war: u32, by: &str) {
        let Some(offer) = self.guilds.offers.remove(&war) else {
            return;
        };
        self.guilds.changes.push(GuildChange::OfferGone { war });
        let [one, other] = offer.guilds;
        for (guild, about) in [(one, other), (other, one)] {
            let about = self.guild_called(about);
            self.note_news(guild, GuildNewsKind::WarCancelled, by, &about, 0, "");
        }
    }

    /// The offer that the guild led by a player has to answer.
    fn offer_to_answer(&self, id: CreatureId, war: u32) -> Result<(u32, WarOffer), GuildProblem> {
        self.may_start_wars()?;
        let guild = self.led_by(id)?;
        let offer = self.guilds.offers.get(&war);
        let offer = offer.filter(|it| it.turn == guild && !it.is_accepted);
        Ok((guild, offer.ok_or(GuildProblem::NotAllowed)?.clone()))
    }

    /// Answers a declaration with other terms, which the other guild now has
    /// to answer.
    pub(super) fn change_terms(
        &mut self,
        id: CreatureId,
        war: u32,
        terms: WarTerms,
    ) -> Result<(), GuildProblem> {
        let (guild, mut offer) = self.offer_to_answer(id, war)?;
        let terms = self.fair_terms(terms)?;
        let is_first = offer.guilds.first() == Some(&guild);
        offer.terms = if is_first { terms } else { terms.turned() };
        offer.at = self.unix_time();
        offer.turn = self.other_side(offer.guilds, guild);
        let enemy = offer.turn;
        self.keep_offer(offer);
        self.note_about_war(id, [guild, enemy], GuildNewsKind::WarTerms);
        let text = format!(
            "{} has proposed other terms for the war.",
            self.guild_called(guild)
        );
        self.tell_guild(enemy, &text);
        Ok(())
    }

    fn other_side(&self, [one, other]: [u32; 2], guild: u32) -> u32 {
        if one == guild { other } else { one }
    }

    fn note_about_war(&mut self, id: CreatureId, [one, other]: [u32; 2], kind: GuildNewsKind) {
        let who = self.own_name(id);
        for (guild, about) in [(one, other), (other, one)] {
            let about = self.guild_called(about);
            self.note_news(guild, kind, &who, &about, 0, "");
        }
    }

    pub(super) fn accept_war(&mut self, id: CreatureId, war: u32) -> Result<(), GuildProblem> {
        let rules = self.may_start_wars()?;
        let (guild, mut offer) = self.offer_to_answer(id, war)?;
        let enemy = self.other_side(offer.guilds, guild);
        if !self.is_ready_for_war(guild) {
            return Err(GuildProblem::NotReady);
        }
        if !self.is_ready_for_war(enemy) {
            return Err(GuildProblem::OtherNotReady);
        }
        // Who declared it counted it already.
        let is_new = offer.guilds.first() != Some(&guild);
        if is_new && self.war_load(guild) >= rules.maximum.into() {
            return Err(GuildProblem::TooManyWars);
        }
        offer.is_accepted = true;
        offer.at = self.unix_time();
        self.keep_offer(offer);
        self.note_about_war(id, [guild, enemy], GuildNewsKind::WarAccepted);
        let text = format!(
            "The war between {} and {} begins with the next server save.",
            self.guild_called(guild),
            self.guild_called(enemy)
        );
        self.tell_guild(guild, &text);
        self.tell_guild(enemy, &text);
        Ok(())
    }

    pub(super) fn refuse_war(&mut self, id: CreatureId, war: u32) -> Result<(), GuildProblem> {
        let (guild, offer) = self.offer_to_answer(id, war)?;
        let enemy = self.other_side(offer.guilds, guild);
        self.guilds.offers.remove(&war);
        let at = self.unix_time();
        self.guilds.truces.push((offer.guilds, at));
        self.guilds.changes.push(GuildChange::WarOver {
            war,
            at,
            winner: None,
            how: WarEnd::Refused,
            prize: 0,
        });
        self.note_about_war(id, [guild, enemy], GuildNewsKind::WarRefused);
        let text = format!(
            "{} has rejected the declaration of war.",
            self.guild_called(guild)
        );
        self.tell_guild(enemy, &text);
        Ok(())
    }

    /// Takes a war back before it begins. Who has to answer refuses instead.
    pub(super) fn cancel_war(&mut self, id: CreatureId, war: u32) -> Result<(), GuildProblem> {
        self.open_rules()?;
        let guild = self.led_by(id)?;
        let offer = self.guilds.offers.get(&war);
        let offer = offer.filter(|it| it.guilds.contains(&guild));
        let offer = offer.filter(|it| it.is_accepted || it.turn != guild);
        let guilds = offer.ok_or(GuildProblem::NotAllowed)?.guilds;
        let who = self.own_name(id);
        self.drop_offer(war, &who);
        let enemy = self.other_side(guilds, guild);
        let text = format!("{} has cancelled the war.", self.guild_called(guild));
        self.tell_guild(enemy, &text);
        Ok(())
    }

    pub(super) fn surrender(
        &mut self,
        id: CreatureId,
        war: u32,
        name: &str,
    ) -> Result<(), GuildProblem> {
        self.open_rules()?;
        let guild = self.led_by(id)?;
        let is_there = self.wars_of(guild).any(|it| it.id == war);
        is_there.then_some(()).ok_or(GuildProblem::NotAllowed)?;
        self.confirm_name(guild, name)?;
        self.end_war(war, self.unix_time(), WarEnd::Surrender, Some(guild));
        Ok(())
    }

    /// Begins the wars that both guilds accepted and forgets declarations
    /// that nobody answered. If wars are not declared any more, those that
    /// did not begin are forgotten too, and cost nothing.
    pub(super) fn review_offers(&mut self) {
        let now = self.unix_time();
        self.guilds.truces.retain(|(_, at)| at + TRUCE > now);
        let Ok(rules) = self.open_rules() else {
            return;
        };
        let answer = u64::from(rules.war.answer_days) * DAY;
        for (war, offer) in self.guilds.offers.clone() {
            let is_late = !offer.is_accepted && offer.at + answer <= now;
            if !rules.wars || is_late {
                self.drop_offer(war, "");
            } else if offer.is_accepted {
                self.begin_war(offer, rules.war.cost);
            }
        }
    }

    /// Takes what both sides put at stake and what a war costs. If one cannot
    /// pay now, the war waits for the next server save.
    fn begin_war(&mut self, offer: WarOffer, cost: u64) {
        let [one, other] = offer.guilds;
        let bill = offer.terms.fees.map(|fee| fee.saturating_add(cost));
        let left = |guild, bill| self.guild(guild)?.bank.checked_sub(bill);
        let [bill_of_one, bill_of_other] = bill;
        let paid = left(one, bill_of_one).zip(left(other, bill_of_other));
        let is_ready = self.is_ready_for_war(one) && self.is_ready_for_war(other);
        let (Some((rest_of_one, rest_of_other)), true) = (paid, is_ready) else {
            for (guild, about) in [(one, other), (other, one)] {
                let about = self.guild_called(about);
                self.note_news(guild, GuildNewsKind::WarDelayed, "", &about, 0, "");
            }
            return;
        };
        self.set_guild_bank(one, rest_of_one);
        self.set_guild_bank(other, rest_of_other);
        let at = self.unix_time();
        let ends_at = at + u64::from(offer.terms.days) * DAY;
        self.guilds.offers.remove(&offer.id);
        let war = GuildWar {
            id: offer.id,
            guilds: offer.guilds,
            fees: offer.terms.fees,
            started_at: at,
            kills: [0; 2],
            kill_limit: offer.terms.kill_limit,
            ends_at,
            fallen: Vec::new(),
        };
        self.guilds.wars.insert(war.id, war);
        self.guilds.changes.push(GuildChange::WarBegan {
            war: offer.id,
            at,
            ends_at,
        });
        let names = [self.guild_called(one), self.guild_called(other)];
        let [name, other_name] = &names;
        let text = format!("The war between {name} and {other_name} has begun.");
        for (guild, about, bill) in [(one, other_name, bill_of_one), (other, name, bill_of_other)] {
            self.tell_guild(guild, &text);
            self.note_news(guild, GuildNewsKind::WarBegan, "", about, bill, "");
            self.emit(GameEvent::EmblemsChanged { guild });
        }
    }
}
