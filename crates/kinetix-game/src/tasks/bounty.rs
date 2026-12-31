// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Bounty tasks: three creatures to choose from, one to hunt, and a prize.
//! What an elite one changes is official (news of tibia.com).
//! ASSUMED(15.40): the rest is as in Canary and in what players wrote, as the
//! client only shows it.

use kinetix_data::draws::Draw;

use super::{TaskBoard, TaskDone, TaskFund};
use crate::{CreatureId, Favor, MessageKind, World};

/// Places for creatures a player likes and does not like.
pub const PLACES: usize = 5;
/// Tasks to choose from.
const CHOICES: usize = 3;
/// How many times more each kind gives: common, silver, golden and platinum.
const KINDS: [u32; 4] = [1, 2, 4, 8];

const PEST_CONTROL: (u16, i64) = (575, 10_000);
const POINTS_EARNED: &str = "totals.bounty_points_earned";

/// How far a task is, as the client numbers it.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Stage {
    #[default]
    Offered,
    Hunted,
    Done,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct BountyTask {
    pub race: u16,
    pub required: u16,
    pub current: u16,
    pub experience: u32,
    pub points: u16,
    pub stage: Stage,
    /// From common to platinum, as the client numbers them.
    pub kind: u8,
    /// Whether it is that good for having been passed over.
    pub grown: bool,
    pub elite: bool,
    /// What it gives if it is an elite one.
    pub elite_points: u16,
}

/// A creature that comes more often and one that does not come. Zero for none.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Place {
    pub open: bool,
    pub liked: u16,
    pub unwanted: u16,
}

impl Place {
    fn race_mut(&mut self, liked: bool) -> &mut u16 {
        if liked {
            &mut self.liked
        } else {
            &mut self.unwanted
        }
    }
}

/// Whether the reroll token of the day can be taken, as the client numbers it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Reroll {
    Available,
    Claimed,
    Full,
}

/// Chances of each kind but the common one, in a hundred.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Odds {
    platinum: u32,
    gold: u32,
    silver: u32,
}

impl Odds {
    fn kind(self, roll: u32) -> u8 {
        match roll {
            _ if roll <= self.platinum => 3,
            _ if roll <= self.platinum + self.gold => 2,
            _ if roll <= self.platinum + self.gold + self.silver => 1,
            _ => 0,
        }
    }
}

fn weight(places: &[Place], race: u16, liked: u32) -> u32 {
    let is_liked = places.iter().any(|it| it.open && it.liked == race);
    if is_liked { liked } else { 1 }
}

impl TaskBoard {
    fn pass_over(&mut self, race: u16, most: u8) {
        match self.passed.iter_mut().find(|it| it.0 == race) {
            Some((_, times)) => *times = (*times + 1).min(most),
            None => self.passed.push((race, 1)),
        }
    }
}

impl World {
    fn odds(&self, passed: u8) -> Odds {
        let rules = &self.task_rules.bounty;
        let steps = u32::from(rules.steps.max(1));
        let done = u32::from(passed).min(steps);
        let grown = |(first, most): (u8, u8)| {
            let (first, most) = (u32::from(first), u32::from(most));
            first + (most - first) * done / steps
        };
        // Any time it was passed over is enough for a chance of platinum.
        let platinum = (u32::from(rules.platinum_chance) * done).div_ceil(steps);
        let gold = grown(rules.gold_chance).min(100 - platinum);
        let mut silver = grown(rules.silver_chance);
        if done == steps {
            silver = 100;
        }
        Odds {
            platinum,
            gold,
            silver: silver.min(100 - platinum - gold),
        }
    }

    /// Races that a difficulty may ask for.
    pub(super) fn game(&self, difficulty: u8) -> Vec<u16> {
        let (least, most) = self.difficulty(difficulty).stars;
        let beasts = self
            .beasts()
            .filter(|(beast, kind)| !kind.reward_boss && self.may_draw(Draw::Tasks, beast.race));
        let beasts = beasts.filter(|(beast, _)| (least..=most).contains(&beast.stars));
        beasts.map(|(beast, _)| beast.race).collect()
    }

    fn is_game(&self, race: u16) -> bool {
        (0..=3).any(|difficulty| self.game(difficulty).contains(&race))
    }

    /// New tasks for who has none, or has one of a creature that is gone or no
    /// longer drawn. One that is done stays.
    pub(super) fn fill_bounty(&mut self, id: CreatureId) {
        let Some(board) = self.task_board(id) else {
            return;
        };
        let mut tasks = board.bounty.iter();
        let is_lost = |it: &BountyTask| {
            let ends = it.stage == Stage::Done || self.may_draw(Draw::Tasks, it.race);
            !ends || self.beast(it.race).is_none() || it.required == 0
        };
        if tasks.any(is_lost) || board.bounty.is_empty() {
            self.draw_bounty(id);
        }
    }

    fn draw_bounty(&mut self, id: CreatureId) {
        let Some(board) = self.task_board(id) else {
            return;
        };
        let (difficulty, elite) = (board.difficulty, board.elite);
        let (places, passed) = (board.places, board.passed.clone());
        let unwanted = |race: &u16| places.iter().any(|it| it.open && it.unwanted == *race);
        let (last, mut pool): (Vec<_>, Vec<_>) =
            self.game(difficulty).into_iter().partition(unwanted);
        let liked = u32::from(self.task_rules.bounty.preferred_weight);
        let mut races = Vec::new();
        while races.len() < CHOICES && !pool.is_empty() {
            let all: u32 = pool.iter().map(|&race| weight(&places, race, liked)).sum();
            let mut left = self.chance.between(1, all);
            let found = pool.iter().position(|&race| {
                let own = weight(&places, race, liked);
                let is_it = left <= own;
                left = left.saturating_sub(own);
                is_it
            });
            races.push(pool.swap_remove(found.unwrap_or(0)));
        }
        // Only where there are not enough of the others.
        races.extend(last.into_iter().take(CHOICES - races.len()));
        let tasks = races
            .into_iter()
            .map(|race| {
                let passed = passed.iter().find(|it| it.0 == race).map_or(0, |it| it.1);
                self.draw_task(race, difficulty, passed, elite)
            })
            .collect();
        if let Some(board) = self.board_mut(id) {
            board.bounty = tasks;
        }
    }

    fn draw_task(&mut self, race: u16, difficulty: u8, passed: u8, elite: bool) -> BountyTask {
        let roll = self.chance.between(1, 100);
        let kind = self.odds(passed).kind(roll);
        let grown = kind > self.odds(0).kind(roll);
        let times = KINDS.get(usize::from(kind)).copied().unwrap_or(1);
        let (least, most) = self.difficulty(difficulty).kills;
        let required = self.chance.between(least.into(), most.into());
        let it = self.difficulty(difficulty);
        // Stops at the limits of the type.
        #[allow(clippy::cast_possible_truncation, clippy::cast_sign_loss)]
        let experience = (it.experience * f64::from(required)) as u32;
        let small = |number: u32| u16::try_from(number).unwrap_or(u16::MAX);
        let mut task = BountyTask {
            race,
            required: small(required),
            experience: experience.saturating_mul(times),
            points: small(u32::from(it.bounty_points) * times),
            elite_points: small(u32::from(it.elite_points) * times),
            kind,
            grown,
            ..BountyTask::default()
        };
        self.turn_elite(&mut task, elite);
        task
    }

    fn turn_elite(&self, task: &mut BountyTask, elite: bool) {
        let times = self.task_rules.elite.experience_times.max(1);
        if task.elite != elite {
            task.elite = elite;
            task.experience = if elite {
                task.experience.saturating_mul(times)
            } else {
                task.experience / times
            };
        }
    }

    /// The difficulty is for the next tasks; elite is also for those that were
    /// not taken yet.
    pub(super) fn choose_bounty(&mut self, id: CreatureId, difficulty: u8, elite: bool) {
        let hardest = self.hardest_task(id);
        let Some(mut tasks) = self.task_board(id).map(|board| board.bounty.clone()) else {
            return;
        };
        for task in tasks.iter_mut().filter(|it| it.stage == Stage::Offered) {
            self.turn_elite(task, elite);
        }
        if let Some(board) = self.board_mut(id) {
            board.bounty = tasks;
            board.elite = elite;
            if difficulty <= hardest {
                board.difficulty = difficulty;
            }
        }
    }

    pub(super) fn select_bounty(&mut self, id: CreatureId, index: usize) {
        let steps = self.task_rules.bounty.steps;
        let Some(board) = self.board_mut(id) else {
            return;
        };
        let Some(&task) = board.bounty.get(index) else {
            return;
        };
        if task.stage != Stage::Offered {
            return;
        }
        for other in std::mem::take(&mut board.bounty) {
            if other.race != task.race {
                board.pass_over(other.race, steps);
            }
        }
        // Whoever takes a good one begins again with that creature.
        if task.kind > 0 {
            board.passed.retain(|it| it.0 != task.race);
        }
        board.bounty.push(BountyTask {
            stage: Stage::Hunted,
            ..task
        });
    }

    /// A task that was taken may be given up, but not one that is done.
    pub(super) fn reroll_bounty(&mut self, id: CreatureId) {
        let steps = self.task_rules.bounty.steps;
        let Some(board) = self.board_mut(id) else {
            return;
        };
        if board.rerolls == 0 || board.bounty.iter().any(|it| it.stage == Stage::Done) {
            return;
        }
        board.rerolls -= 1;
        for task in std::mem::take(&mut board.bounty) {
            if task.stage == Stage::Offered {
                board.pass_over(task.race, steps);
            }
        }
        self.draw_bounty(id);
    }

    /// Reroll tokens a player may keep.
    #[must_use]
    pub fn reroll_limit(&self, id: CreatureId) -> u8 {
        let (usual, more) = self.task_rules.bounty.reroll_tokens;
        let has_more = self.task_board(id).is_some_and(|board| board.more_rerolls);
        if has_more { more } else { usual }
    }

    #[must_use]
    pub fn reroll_of_the_day(&self, id: CreatureId) -> Reroll {
        let Some(board) = self.task_board(id) else {
            return Reroll::Claimed;
        };
        match board {
            _ if board.rerolls >= self.reroll_limit(id) => Reroll::Full,
            _ if board.claimed_at >= self.last_save() => Reroll::Claimed,
            _ => Reroll::Available,
        }
    }

    pub(super) fn claim_reroll(&mut self, id: CreatureId) {
        let now = self.unix_time();
        if self.reroll_of_the_day(id) == Reroll::Available
            && let Some(board) = self.board_mut(id)
        {
            board.rerolls += 1;
            board.claimed_at = now;
        }
    }

    pub(super) fn count_for_bounty(&mut self, id: CreatureId, race: u16) -> bool {
        let Some(board) = self.task_board(id) else {
            return false;
        };
        let mut tasks = board.bounty.iter();
        let hunted = tasks.position(|it| it.stage == Stage::Hunted && it.race == race);
        let Some(task) = hunted
            .and_then(|index| Some(self.board_mut(id)?.bounty.get_mut(index)))
            .flatten()
        else {
            return false;
        };
        task.current = task.current.saturating_add(1).min(task.required);
        if task.current >= task.required {
            task.stage = Stage::Done;
            self.finish_task(id, TaskDone::Bounty(race));
        }
        true
    }

    /// Gives the prize of a task that is done, once, and draws new ones.
    pub(super) fn claim_bounty(&mut self, id: CreatureId) {
        let limit = self.reroll_limit(id);
        let Some(board) = self.board_mut(id) else {
            return;
        };
        let done = board.bounty.iter().position(|it| it.stage == Stage::Done);
        let Some(index) = done else {
            return;
        };
        let task = board.bounty.swap_remove(index);
        let elite_points = if task.elite { task.elite_points } else { 0 };
        board.bounty.clear();
        board.rerolls = limit.min(board.rerolls + 1).max(board.rerolls);
        for (fund, points) in [
            (TaskFund::Bounty, task.points),
            (TaskFund::Elite, elite_points),
        ] {
            let fund = board.fund(fund);
            *fund = fund.saturating_add(points.into());
        }
        // The dust comes only with premium time, up to what fits.
        if elite_points > 0 && self.is_premium(id) {
            self.add_dust(id, elite_points);
        }
        let more = 1.0 + self.favor(id, Favor::Bounty) / 100.0;
        // Stops at the limits of the type.
        #[allow(clippy::cast_possible_truncation, clippy::cast_sign_loss)]
        let experience = (f64::from(task.experience) * more) as u64;
        self.add_experience(id, experience);
        self.add_total(id, POINTS_EARNED, task.points.into());
        self.strive(id, PEST_CONTROL.0, PEST_CONTROL.1);
        self.draw_bounty(id);
    }

    /// What the next place costs, if there is one to open.
    fn place_price(&self, board: &TaskBoard) -> Option<(usize, u32)> {
        let index = board.places.iter().skip(1).position(|it| !it.open)?;
        let times = u32::try_from(index + 1).ok()?;
        let price = self.task_rules.bounty.place_price.saturating_mul(times);
        Some((index + 1, price))
    }

    pub(super) fn open_place(&mut self, id: CreatureId) {
        let next = self.task_board(id).and_then(|it| self.place_price(it));
        if let Some((index, price)) = next
            && let Some(board) = self.board_mut(id)
            && board.pay(TaskFund::Bounty, price)
            && let Some(place) = board.places.get_mut(index)
        {
            place.open = true;
        }
    }

    pub(super) fn clear_place(&mut self, id: CreatureId, index: usize, liked: bool) {
        let price = self.task_rules.bounty.clear_price;
        let Some(board) = self.board_mut(id) else {
            return;
        };
        let place = board.places.get_mut(index).filter(|it| it.open);
        if place.is_some_and(|it| *it.race_mut(liked) != 0)
            && board.pay(TaskFund::Bounty, price)
            && let Some(place) = board.places.get_mut(index)
        {
            *place.race_mut(liked) = 0;
        }
    }

    /// Each creature is in one place only, and leaves it only by being
    /// cleared.
    pub(super) fn fill_place(&mut self, id: CreatureId, index: usize, race: u16, liked: bool) {
        if race == 0 {
            return;
        }
        if !self.is_game(race) {
            self.tell(id, MessageKind::Event, "No task asks for that creature.");
            return;
        }
        let Some(board) = self.board_mut(id) else {
            return;
        };
        let mut places = board.places.iter();
        if places.any(|it| it.liked == race || it.unwanted == race) {
            return;
        }
        let place = board.places.get_mut(index).filter(|it| it.open);
        if let Some(own) = place.map(|it| it.race_mut(liked))
            && *own == 0
        {
            *own = race;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use kinetix_data::tasks::{BountyRules, TaskRules};

    #[test]
    fn passing_over_a_creature_makes_its_task_better() {
        let rules = BountyRules {
            silver_chance: (10, 75),
            gold_chance: (5, 20),
            platinum_chance: 5,
            steps: 15,
            ..BountyRules::default()
        };
        let mut world = World::default();
        world.task_rules = std::sync::Arc::new(TaskRules {
            bounty: rules,
            ..TaskRules::default()
        });
        let odds = |platinum, gold, silver| Odds {
            platinum,
            gold,
            silver,
        };
        assert_eq!(world.odds(0), odds(0, 5, 10));
        assert_eq!(world.odds(1), odds(1, 6, 14));
        assert_eq!(world.odds(15), odds(5, 20, 75));
        assert_eq!(world.odds(200), odds(5, 20, 75));
        let kinds = [1, 5, 6, 25, 26, 100].map(|roll| world.odds(15).kind(roll));
        assert_eq!(kinds, [3, 3, 2, 2, 1, 1]);
        assert_eq!([5, 15, 16].map(|roll| world.odds(0).kind(roll)), [2, 1, 0]);
    }
}
