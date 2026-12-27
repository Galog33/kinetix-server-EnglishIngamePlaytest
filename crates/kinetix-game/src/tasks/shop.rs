// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the points of the task board buy.

use kinetix_data::tasks::{TaskOffer, TaskPrize};

use super::TaskFund;
use crate::{Creature, CreatureId, World, storefront::Piece};

/// Promotion points each of the two currencies buys at most.
pub(super) const MOST_PROMOTION: u16 = 50;

/// How an offer is for a player, as the client numbers it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum OfferState {
    Available,
    Unavailable,
    TooExpensive,
    NeedsOutfit,
    Bought,
}

/// What is always sold for elite bounty points.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum EliteOffer {
    Promotion,
    Talisman,
    Rerolls,
}

/// The shop as a player sees it.
#[derive(Clone, Debug)]
pub struct TaskStall<'a> {
    pub offers: Vec<(&'a TaskOffer, OfferState)>,
    /// The number of the next promotion point, its price and state, for task
    /// points and for elite ones.
    pub promotion: (u16, u32, OfferState),
    pub elite_promotion: (u16, u32, OfferState),
    pub talisman: (u32, OfferState),
    pub rerolls: (u32, OfferState),
}

/// ASSUMED(15.40): the price of each promotion point, as in Canary.
fn promotion_price(bought: u16) -> u32 {
    let next = u32::from(bought.min(MOST_PROMOTION - 1)) + 1;
    50 * next * next - 50 * next + 100
}

fn state(is_bought: bool, has: u64, price: u32) -> OfferState {
    match is_bought {
        true => OfferState::Bought,
        false if has < price.into() => OfferState::TooExpensive,
        false => OfferState::Available,
    }
}

impl World {
    #[must_use]
    pub fn task_stall(&self, id: CreatureId) -> Option<TaskStall<'_>> {
        let board = self.task_board(id)?;
        let points = self.creature(id)?.player()?.task_points();
        let elite = u64::from(board.elite_points);
        let promotion = |bought: u16, has| {
            let price = promotion_price(bought);
            let state = state(bought >= MOST_PROMOTION, has, price);
            ((bought + 1).min(MOST_PROMOTION), price, state)
        };
        let rules = &self.task_rules;
        let offers = rules.offers.iter();
        Some(TaskStall {
            offers: offers
                .map(|offer| (offer, self.offer_state(id, offer)))
                .collect(),
            promotion: promotion(board.wheel, points),
            elite_promotion: promotion(board.elite_wheel, elite),
            talisman: (
                rules.elite.talisman_price,
                state(board.weekly_talisman, elite, rules.elite.talisman_price),
            ),
            rerolls: (
                rules.elite.reroll_limit_price,
                state(board.more_rerolls, elite, rules.elite.reroll_limit_price),
            ),
        })
    }

    fn offer_state(&self, id: CreatureId, offer: &TaskOffer) -> OfferState {
        let Some(player) = self.creature(id).and_then(Creature::player) else {
            return OfferState::Unavailable;
        };
        if self.offer_problem(&offer.prize).is_some() {
            return OfferState::Unavailable;
        }
        let is_bought = match offer.prize {
            TaskPrize::Item(_) | TaskPrize::Kit(..) => false,
            TaskPrize::Mount(number) => {
                player.closet.mounts.contains(&number) || self.has_mount(id, number)
            }
            TaskPrize::Outfit {
                male,
                female,
                addon,
            } => {
                let look = if player.is_male { male } else { female };
                let mut outfits = self.wardrobe.outfits.iter();
                let own = outfits
                    .find(|it| it.look == look)
                    .and_then(|it| player.addons(it));
                match own {
                    None if addon > 0 => return OfferState::NeedsOutfit,
                    None => false,
                    Some(own) => own & addon == addon,
                }
            }
        };
        state(is_bought, player.task_points(), offer.price)
    }

    /// What an offer names and is not there.
    pub(super) fn offer_problem(&self, prize: &TaskPrize) -> Option<String> {
        let no_item = |item: u16| {
            let is_there = self.types.get(item).is_some();
            (!is_there).then(|| format!("there is no item {item}"))
        };
        match *prize {
            TaskPrize::Item(item) => match self.types.get(item) {
                Some(kind) if !kind.takeable => {
                    Some(format!("nobody can carry item {item}: sell it in a 'kit'"))
                }
                _ => no_item(item),
            },
            TaskPrize::Kit(one, other) => no_item(one).or_else(|| no_item(other?)),
            TaskPrize::Mount(number) => {
                let mut mounts = self.wardrobe.mounts.iter();
                let is_there = mounts.any(|it| it.number == number);
                (!is_there).then(|| format!("there is no mount {number}"))
            }
            TaskPrize::Outfit { male, female, .. } => {
                let known = |look| self.wardrobe.outfits.iter().any(|it| it.look == look);
                let unknown = [male, female].into_iter().find(|&look| !known(look))?;
                Some(format!("there is no outfit {unknown}"))
            }
        }
    }

    /// The offers of the files come first, then the ones that are always there.
    pub(super) fn buy_with_tasks(&mut self, id: CreatureId, index: usize) {
        let rules = std::sync::Arc::clone(&self.task_rules);
        if let Some(offer) = rules.offers.get(index) {
            if self.offer_state(id, offer) == OfferState::Available && self.give_prize(id, offer) {
                self.take_task_points(id, offer.price.into(), true);
            }
            return;
        }
        match index - rules.offers.len() {
            0 => self.buy_promotion(id),
            1 => self.buy_elite(id, EliteOffer::Promotion),
            2 => self.buy_elite(id, EliteOffer::Talisman),
            3 => self.buy_elite(id, EliteOffer::Rerolls),
            _ => {}
        }
    }

    fn buy_promotion(&mut self, id: CreatureId) {
        let Some((_, price, OfferState::Available)) = self.task_stall(id).map(|it| it.promotion)
        else {
            return;
        };
        if self.take_task_points(id, price.into(), true)
            && let Some(board) = self.board_mut(id)
        {
            board.wheel += 1;
            self.promotion_changed(id);
        }
    }

    fn buy_elite(&mut self, id: CreatureId, offer: EliteOffer) {
        let Some(stall) = self.task_stall(id) else {
            return;
        };
        let (price, state) = match offer {
            EliteOffer::Promotion => (stall.elite_promotion.1, stall.elite_promotion.2),
            EliteOffer::Talisman => stall.talisman,
            EliteOffer::Rerolls => stall.rerolls,
        };
        let board = self.board_mut(id);
        let Some(board) = board.filter(|_| state == OfferState::Available) else {
            return;
        };
        if !board.pay(TaskFund::Elite, price) {
            return;
        }
        match offer {
            EliteOffer::Promotion => {
                board.elite_wheel += 1;
                self.promotion_changed(id);
            }
            EliteOffer::Talisman => board.weekly_talisman = true,
            EliteOffer::Rerolls => board.more_rerolls = true,
        }
    }

    fn promotion_changed(&mut self, id: CreatureId) {
        self.refresh_wheel(id);
    }

    /// Gives a prize whole, or nothing at all.
    fn give_prize(&mut self, id: CreatureId, offer: &TaskOffer) -> bool {
        let pieces = match offer.prize {
            // ASSUMED(15.40): an item can be given away, as any other.
            TaskPrize::Item(item) => vec![Piece::plain(item, 1)],
            TaskPrize::Kit(one, other) => {
                let all = [Some(one), other].into_iter().flatten();
                all.map(|it| Piece::kit(it, None)).collect()
            }
            TaskPrize::Mount(number) => return self.give_mount(id, number),
            TaskPrize::Outfit {
                male,
                female,
                addon,
            } => {
                // Whoever changes sex keeps it.
                let given = [male, female].map(|look| self.give_outfit(id, look, addon));
                return given == [true, true];
            }
        };
        let given = self.check_store_inbox(id, &pieces).and_then(|inbox| {
            let is_movable = matches!(offer.prize, TaskPrize::Item(_));
            self.fill_store_inbox(id, inbox, &pieces, is_movable)
        });
        if let Err(problem) = &given {
            self.tell(id, crate::MessageKind::Failure, problem);
        }
        given.is_ok()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn each_promotion_point_costs_more() {
        assert_eq!([0, 1, 2, 49].map(promotion_price), [100, 200, 400, 122_600]);
        assert_eq!(promotion_price(50), promotion_price(49));
    }
}
