// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The chests of the road: what each character may take from them, and what
//! becomes of those it forgot once a season is over.
//!
//! A chest is given and noted as taken in the same moment, and both are saved
//! together with the character.

use std::sync::Arc;

use kinetix_core::Moment;
use kinetix_data::{
    catalog::Ware,
    gear::FightSkill,
    pass::{Exercise, Gift, PassRules, Track},
};

use super::BattlePass;
use crate::{Creature, CreatureId, GameEvent, MessageKind, World, storefront::Problem};

/// The level and the track of a chest.
pub(super) type Chest = (u16, Track);

pub(super) const NONE: &str = "There is no battle pass right now.";
const GONE: &str = "This prize is not available.";

/// What is left of a season that is over.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PastSeason {
    pub season: u16,
    pub points: u32,
    pub level: u16,
    pub premium: bool,
    /// Chests it reached and that could not be given yet.
    pub owed: Vec<(u16, Track)>,
}

impl BattlePass {
    #[must_use]
    pub fn has_taken(&self, level: u16, track: Track) -> bool {
        self.taken.contains(&(level, track))
    }

    /// The chests that wait to be opened.
    #[must_use]
    pub fn open_chests(&self, rules: &PassRules) -> Vec<(u16, Track)> {
        let level = rules.level_at(self.points);
        let prizes = rules.prizes.iter().filter(|it| it.level <= level);
        let prizes = prizes.filter(|it| self.premium || it.track == Track::Free);
        let chests = prizes.map(|it| (it.level, it.track));
        chests.filter(|chest| !self.taken.contains(chest)).collect()
    }

    /// Puts the season among those that are over.
    pub(super) fn close(&mut self, rules: Option<&PassRules>) {
        let past = PastSeason {
            season: self.season,
            points: self.points,
            level: rules.map_or(0, |it| it.level_at(self.points)),
            premium: self.premium,
            owed: rules.map_or_else(Vec::new, |it| self.open_chests(it)),
        };
        let saved = rules.map_or(self.saved.saturating_sub(self.spent), |it| self.purse(it));
        let mut all = std::mem::take(&mut self.past);
        all.push(past);
        *self = Self {
            past: all,
            saved,
            changed: true,
            ..Self::default()
        };
    }

    /// Begins a season. One that was closed and goes on again, as its days
    /// changed, gives back what was paid for and nothing twice.
    pub(super) fn begin(&mut self, rules: &PassRules) {
        self.season = rules.season;
        self.changed = true;
        let index = self.past.iter().position(|it| it.season == rules.season);
        if let Some(past) = index.map(|index| self.past.remove(index)) {
            self.points = past.points;
            self.premium = past.premium;
            let mut reached = self.open_chests(rules);
            reached.retain(|chest| !past.owed.contains(chest));
            self.taken = reached;
            // What was left for the shop is already among what was saved.
            self.spent = self.points.saturating_sub(rules.road_points());
        }
    }
}

impl World {
    pub(super) fn pass_of(&self, id: CreatureId) -> Option<&BattlePass> {
        Some(&self.creature(id)?.player()?.pass)
    }

    /// Puts what a character has among the past seasons once its season is
    /// over, or another one goes on.
    pub(super) fn close_season(&mut self, id: CreatureId) {
        let Some(number) = self.pass_of(id).map(|it| it.season).filter(|&it| it != 0) else {
            return;
        };
        let current = self.season().map(|(_, rules)| rules.season);
        let rules = self.passes.season(number).cloned();
        let today = Moment::of(self.last_server_save()).date;
        let ends = rules.as_ref().and_then(|it| it.end());
        // One that is only without a day for now is not over.
        let is_over = match current {
            Some(current) => current != number,
            None => self.passes.enabled && ends.is_some_and(|end| end <= today),
        };
        if is_over && let Some(player) = self.passenger(id) {
            player.pass.close(rules.as_deref());
        }
    }

    /// Gives what a character forgot in the seasons that are over. What does
    /// not fit now is tried again the next time it comes.
    pub fn settle_prizes(&mut self, id: CreatureId) {
        self.close_season(id);
        let Some(pass) = self.pass_of(id) else {
            return;
        };
        let owed: Vec<(u16, Chest)> = pass
            .past
            .iter()
            // A season whose file is gone has nothing to give.
            .filter(|it| self.passes.season(it.season).is_some())
            .flat_map(|it| it.owed.iter().map(|&chest| (it.season, chest)))
            .collect();
        let mut given = 0;
        let total = owed.len();
        for (season, chest) in owed {
            let Some(rules) = self.passes.season(season).cloned() else {
                continue;
            };
            if self.give_chest(id, &rules, chest).is_err() {
                continue;
            }
            given += 1;
            if let Some(player) = self.passenger(id) {
                player.pass.changed = true;
                let past = player.pass.past.iter_mut().find(|it| it.season == season);
                if let Some(past) = past {
                    past.owed.retain(|it| *it != chest);
                }
            }
        }
        if given > 0 {
            self.ask_save(id);
            let text =
                format!("Battle Pass: you got {given} prizes that you left in a past season.");
            self.tell(id, MessageKind::Event, &text);
        }
        if given < total {
            let left = total - given;
            let text = format!(
                "Battle Pass: {left} prizes of a past season do not fit yet. Make room for them \
                 and log in again."
            );
            self.tell(id, MessageKind::Event, &text);
        }
    }

    /// Opens a chest of the season that goes on.
    ///
    /// # Errors
    /// Tells why it was not possible; nothing changes then.
    pub fn open_chest(&mut self, id: CreatureId, level: u16, track: Track) -> Result<(), Problem> {
        let rules = self.settle_pass(id).ok_or(NONE)?;
        let pass = self.pass_of(id).ok_or(NONE)?;
        rules.prize(level, track).ok_or("There is no prize here.")?;
        if pass.has_taken(level, track) {
            return Err("You already have this prize.".into());
        }
        if rules.level_at(pass.points) < level {
            return Err(format!("You need to reach level {level} of the battle pass.").into());
        }
        if track == Track::Premium && !pass.premium {
            return Err("This prize is only for who has the Premium Battle Pass.".into());
        }
        self.give_chest(id, &rules, (level, track))?;
        if let Some(player) = self.passenger(id) {
            player.pass.taken.push((level, track));
            player.pass.changed = true;
        }
        self.tell_once(GameEvent::PassNews { id });
        self.ask_save(id);
        Ok(())
    }

    /// Opens every chest that waits, and tells how many it opened.
    ///
    /// # Errors
    /// Tells why the first of those left could not be opened, if none was.
    pub fn open_all_chests(&mut self, id: CreatureId) -> Result<usize, Problem> {
        let rules = self.settle_pass(id).ok_or(NONE)?;
        let chests = self.pass_of(id).ok_or(NONE)?.open_chests(&rules);
        let mut opened = 0;
        let mut problem = None;
        for (level, track) in chests {
            // One that does not fit does not hold the others.
            match self.open_chest(id, level, track) {
                Ok(()) => opened += 1,
                Err(reason) => problem = problem.or(Some(reason)),
            }
        }
        match problem {
            Some(problem) if opened == 0 => Err(problem),
            _ => Ok(opened),
        }
    }

    /// Why a character cannot buy the premium pass now, if so.
    pub(crate) fn premium_pass_refusal(&self, id: CreatureId) -> Option<Problem> {
        let Some((_, rules)) = self.pass_for(id) else {
            return Some(NONE.into());
        };
        let pass = self.pass_of(id)?;
        let has_it = pass.season == rules.season && pass.premium;
        has_it.then(|| "You already have the Premium Battle Pass of this season.".into())
    }

    /// Gives the premium pass of the season that goes on.
    pub(crate) fn give_premium_pass(&mut self, id: CreatureId) -> Result<(), Problem> {
        let rules = self.settle_pass(id).ok_or(NONE)?;
        let (day, _) = self.pass_for(id).ok_or(NONE)?;
        if let Some(player) = self.passenger(id) {
            player.pass.premium = true;
            player.pass.changed = true;
        }
        // It has more missions from today on.
        self.renew_pass(id, day, &rules);
        self.tell_once(GameEvent::PassNews { id });
        let text = format!("You have the Premium Battle Pass of {:?}.", rules.name);
        self.tell(id, MessageKind::Event, &text);
        Ok(())
    }

    fn give_chest(
        &mut self,
        id: CreatureId,
        rules: &PassRules,
        (level, track): Chest,
    ) -> Result<(), Problem> {
        let gift = &rules.prize(level, track).ok_or(GONE)?.gift;
        self.hand_gift(id, rules, gift)
    }

    pub(super) fn hand_gift(
        &mut self,
        id: CreatureId,
        rules: &PassRules,
        gift: &Gift,
    ) -> Result<(), Problem> {
        let (ware, count) = match gift {
            Gift::XpBoost(minutes) => return self.lengthen_boost(id, *minutes),
            Gift::Exercise(size) => self.exercise_for(id, size),
            Gift::Ware(ware, _) if self.has_look(id, ware) => {
                self.exercise_for(id, rules.instead.as_ref().ok_or(GONE)?)
            }
            Gift::Ware(ware, count) => (ware.clone(), *count),
        };
        self.give_for_free(id, &ware, count)
    }

    /// The exercise weapon that a character trains with.
    pub(super) fn exercise_for(&self, id: CreatureId, size: &Exercise) -> (Ware, u16) {
        let player = self.creature(id).and_then(Creature::player);
        let skill = |skill: FightSkill| {
            let skill = player.and_then(|it| it.skills.get(skill as usize));
            skill.map_or(0, |it| it.level)
        };
        let weapon = match player.map_or(0, |it| it.vocation) {
            1 | 5 => size.wand,
            2 | 6 => size.rod,
            3 | 7 => size.bow,
            9 | 10 => size.wraps,
            _ => {
                let (sword, axe, club) = (
                    skill(FightSkill::Sword),
                    skill(FightSkill::Axe),
                    skill(FightSkill::Club),
                );
                if sword >= axe && sword >= club {
                    size.sword
                } else if axe >= club {
                    size.axe
                } else {
                    size.club
                }
            }
        };
        (Ware::Charged(weapon), size.charges)
    }

    /// Whether a character has all of an outfit, or a mount.
    pub(super) fn has_look(&self, id: CreatureId, ware: &Ware) -> bool {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return false;
        };
        match ware {
            Ware::Mount(number) => player.closet.mounts.contains(number),
            Ware::Outfit {
                male,
                female,
                addons,
            } => {
                let look = if player.is_male { male } else { female };
                let mut own = player.closet.outfits.iter();
                own.any(|(it, own)| it == look && own & addons == *addons)
            }
            _ => false,
        }
    }

    /// Why nobody could get something.
    pub(super) fn gift_problem(&self, gift: &Gift) -> Option<String> {
        match gift {
            Gift::Ware(ware, _) => self.ware_problem(ware),
            Gift::Exercise(size) => {
                let all = [
                    size.sword, size.axe, size.club, size.bow, size.wand, size.rod, size.wraps,
                ];
                let mut all = all.into_iter();
                all.find_map(|it| self.ware_problem(&Ware::Charged(it)))
            }
            Gift::XpBoost(_) => None,
        }
    }

    /// Prizes that nobody could get.
    pub(super) fn prize_problems(&self, rules: &Arc<PassRules>) -> Vec<String> {
        let prizes = rules.prizes.iter().filter_map(|prize| {
            let problem = self.gift_problem(&prize.gift)?;
            Some(format!("prize of level {}: {problem}", prize.level))
        });
        let instead = rules.instead.map(Gift::Exercise);
        let instead = instead.and_then(|it| self.gift_problem(&it));
        let instead = instead.map(|problem| format!("already_owned: {problem}"));
        prizes.chain(instead).collect()
    }
}
