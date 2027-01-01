// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The shop of the season, for the points beyond the road, and the levels that
//! the store sells near the end of it.

use std::sync::Arc;

use kinetix_data::pass::{Gift, PassRules};

use super::{BattlePass, prizes::NONE};
use crate::{CreatureId, GameEvent, MessageKind, World, storefront::Problem};

impl BattlePass {
    /// Points one may spend in the shop. What is left of a season goes on to
    /// the next.
    #[must_use]
    pub fn purse(&self, rules: &PassRules) -> u32 {
        let beyond = self.points.saturating_sub(rules.road_points());
        let all = self.saved.saturating_add(beyond);
        all.saturating_sub(self.spent)
    }
}

impl World {
    /// Buys what is at a place of the shop, for the price it was told.
    ///
    /// # Errors
    /// Tells why it was not possible; nothing changes then.
    pub fn buy_with_points(
        &mut self,
        id: CreatureId,
        place: usize,
        told: u32,
    ) -> Result<(), Problem> {
        let rules = self.settle_pass(id).ok_or(NONE)?;
        let ware = rules.shop.get(place).ok_or("This is not sold any more.")?;
        if ware.price != told {
            return Err("The price is another now. Take a look at it.".into());
        }
        if self.pass_of(id).ok_or(NONE)?.purse(&rules) < ware.price {
            return Err("You do not have enough points for the shop.".into());
        }
        if let Gift::Ware(look, _) = &ware.gift
            && self.has_look(id, look)
        {
            return Err("You already have this.".into());
        }
        self.hand_gift(id, &rules, &ware.gift)?;
        if let Some(player) = self.passenger(id) {
            player.pass.spent = player.pass.spent.saturating_add(ware.price);
            player.pass.changed = true;
        }
        self.ask_save(id);
        Ok(())
    }

    /// Why a character cannot buy so many levels now, if so.
    pub(crate) fn pass_level_refusal(&self, id: CreatureId, count: u16) -> Option<Problem> {
        let Some((day, rules)) = self.pass_for(id) else {
            return Some(NONE.into());
        };
        let Some(first) = rules.first_level_day() else {
            return Some("Levels of the battle pass are not sold.".into());
        };
        if day < first {
            let weeks = rules.level_weeks;
            let text = format!("Levels are only sold in the last {weeks} weeks of the season.");
            return Some(text.into());
        }
        let pass = self.pass_of(id)?;
        // One of another season was not brought up to now yet.
        let is_now = pass.season == rules.season;
        let level = if is_now {
            rules.level_at(pass.points)
        } else {
            0
        };
        match rules.levels.saturating_sub(level) {
            0 => Some("You already are at the end of the road.".into()),
            left if left < count => {
                Some(format!("You only have {left} levels left on the road.").into())
            }
            _ => None,
        }
    }

    /// Gives the points of so many levels. They never go beyond the road, as
    /// points for the shop are not sold.
    pub(crate) fn give_pass_levels(&mut self, id: CreatureId, count: u16) -> Result<(), Problem> {
        let rules = self.settle_pass(id).ok_or(NONE)?;
        let more = rules.level_points.saturating_mul(count.into());
        let player = self.passenger(id).ok_or(NONE)?;
        let points = player.pass.points.saturating_add(more);
        player.pass.points = points.min(rules.road_points()).max(player.pass.points);
        player.pass.changed = true;
        let level = rules.level_at(player.pass.points);
        self.tell_once(GameEvent::PassNews { id });
        let text = format!("You are now at level {level} of the battle pass.");
        self.tell(id, MessageKind::Event, &text);
        Ok(())
    }

    /// What of the shop nobody could get.
    pub(super) fn shop_problems(&self, rules: &Arc<PassRules>) -> Vec<String> {
        let wares = (1..).zip(&rules.shop);
        let problems = wares.filter_map(|(place, ware)| {
            let problem = self.gift_problem(&ware.gift)?;
            Some(format!("shop, number {place}: {problem}"))
        });
        problems.collect()
    }
}
