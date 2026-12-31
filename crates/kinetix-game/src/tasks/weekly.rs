// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The tasks of the week: creatures to defeat and things to bring. What they
//! are worth is paid when the week ends, on Monday at the server save.
//! How many there are and what makes the points worth more is official
//! (tibia.com, news 8567).
//! ASSUMED(15.40): the rest is as in Canary and in what players wrote.

use kinetix_data::{draws::Draw, tasks::Delivery};

use super::TaskDone;
use crate::{CreatureId, World, item::Place};

const DAY: u64 = 86_400;
const WEEK_DAYS: u8 = 7;

/// Achievements, and how many tasks each one asks for.
const ANY_TASK: [(u16, i64); 3] = [(572, 100), (573, 500), (574, 1_000)];
/// Those of the tasks to kill, by difficulty.
const KILL_TASK: [(u16, i64); 4] = [(502, 100), (503, 200), (504, 500), (504, 500)];
const TASKS_DONE: &str = "totals.weekly_tasks_completed";
/// How the experience of a task is told.
const SOURCE: &str = "Weekly Task";

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct KillTask {
    pub race: u16,
    pub required: u16,
    pub current: u16,
}

impl KillTask {
    #[must_use]
    pub fn is_done(&self) -> bool {
        self.current >= self.required
    }

    fn count(&mut self) -> bool {
        if self.is_done() {
            return false;
        }
        self.current += 1;
        self.is_done()
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct DeliveryTask {
    pub item: u16,
    pub required: u32,
    pub done: bool,
}

/// The tasks of a week, or how the last one ended while the difficulty of
/// this one is yet to be chosen.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Week {
    pub difficulty: u8,
    pub began: bool,
    /// When it ends, in Unix time.
    pub ends_at: u64,
    /// Creatures of any race.
    pub any: KillTask,
    pub kills: Vec<KillTask>,
    pub deliveries: Vec<DeliveryTask>,
    /// Finished tasks of each sort.
    pub kills_done: u8,
    pub deliveries_done: u8,
    /// Hunting task points before they are multiplied.
    pub points: u32,
    pub soulseals: u32,
}

/// What a level needs to become the next one.
fn next_level(level: u64) -> u64 {
    50 * level * level + 200 - 150 * level.min(50 * level * level + 200)
}

/// Experience of a task of the week, before the limit of its difficulty.
fn experience_at(level: u32) -> u64 {
    let level = u64::from(level.max(1));
    let whole = next_level(level);
    let steady = (1_994_008 * level + 500) / 1_000;
    match level {
        ..84 => whole / 2,
        84..=100 => steady.min(whole / 2),
        101..1_000 => steady,
        _ => whole / 25,
    }
}

impl World {
    /// When the last server save was, in Unix time.
    pub(super) fn last_save(&self) -> u64 {
        let now = self.unix_time();
        now - now.saturating_sub(self.raids.save_at) % DAY
    }

    /// The next Monday at the server save.
    fn week_end(&self) -> u64 {
        let save = kinetix_core::Moment::of(self.last_save());
        let days = WEEK_DAYS - save.date.weekday();
        let end = save.date.plus(days.into());
        end.at(save.hour, save.minute, save.second).unix()
    }

    /// Experience of a finished task: a kill has the limit of the difficulty.
    #[must_use]
    pub fn weekly_experience(&self, id: CreatureId, is_kill: bool) -> u32 {
        let level = self.level_of(id).map_or(1, |(level, _)| level);
        let experience = u32::try_from(experience_at(level)).unwrap_or(u32::MAX);
        let difficulty = self.task_board(id).map_or(0, |it| it.week.difficulty);
        match self.difficulty(difficulty).weekly_experience {
            most if most > 0 && is_kill => experience.min(most),
            _ => experience,
        }
    }

    /// Hunting task points of the week, with what the number of finished
    /// tasks makes of them.
    #[must_use]
    pub fn weekly_points(&self, week: &Week) -> u32 {
        let done = week.kills_done.saturating_add(week.deliveries_done);
        let steps = self.task_rules.weekly.multipliers.iter();
        let times = steps.take_while(|it| it.0 <= done).last();
        week.points.saturating_mul(times.map_or(1, |it| it.1))
    }

    /// Pays a week that ended, once, and lets the player choose the next.
    pub(super) fn turn_week(&mut self, id: CreatureId) {
        let now = self.unix_time();
        let Some(week) = self.task_board(id).map(|board| &board.week) else {
            return;
        };
        if week.ends_at > now {
            return;
        }
        let points = if week.began {
            self.weekly_points(week)
        } else {
            0
        };
        let ends_at = self.week_end();
        if let Some(board) = self.board_mut(id) {
            let last = std::mem::take(&mut board.week);
            board.week.difficulty = last.difficulty;
            board.week.ends_at = ends_at;
            if last.began {
                board.soulseals = board.soulseals.saturating_add(last.soulseals);
                // The window sums up the week that ended.
                board.week.kills_done = last.kills_done;
                board.week.deliveries_done = last.deliveries_done;
                board.week.points = last.points;
                board.week.soulseals = last.soulseals;
            }
        }
        if points > 0 {
            self.give_task_points(id, points.into(), false);
        }
        self.mark_quarries(id);
    }

    pub(super) fn choose_week(&mut self, id: CreatureId, difficulty: u8) {
        if difficulty > self.hardest_task(id) {
            return;
        }
        let any = self.task_rules.weekly.any_creature;
        let Some(board) = self.board_mut(id).filter(|it| !it.week.began) else {
            return;
        };
        board.week = Week {
            difficulty,
            began: true,
            ends_at: board.week.ends_at,
            any: KillTask {
                required: any.saturating_mul(u16::from(difficulty) + 1).max(1),
                ..KillTask::default()
            },
            ..Week::default()
        };
        self.fill_week(id);
    }

    /// Gives the week as many tasks as the player has, and takes those of
    /// things that are gone.
    pub(super) fn fill_week(&mut self, id: CreatureId) {
        let Some(board) = self.task_board(id).filter(|it| it.week.began) else {
            return;
        };
        let rules = std::sync::Arc::clone(&self.task_rules);
        let pick =
            |(usual, more): (u8, u8)| usize::from(if board.expansion { more } else { usual });
        let kill_tasks = pick(rules.weekly.kill_tasks);
        let delivery_tasks = pick(rules.weekly.delivery_tasks);
        let difficulty = board.week.difficulty;
        let (mut kills, mut deliveries) = (board.week.kills.clone(), board.week.deliveries.clone());
        // One that is finished stays, whatever happened to what it asked for.
        kills.retain(|it| it.is_done() || self.may_draw(Draw::Tasks, it.race));
        deliveries.retain(|it| it.done || rules.deliveries.iter().any(|own| own.item() == it.item));
        kills.truncate(kill_tasks);
        deliveries.truncate(delivery_tasks);
        if kills.len() < kill_tasks {
            let mut pool = self.game(difficulty);
            pool.retain(|&race| kills.iter().all(|it| it.race != race));
            self.chance.shuffle(&mut pool);
            let (least, most) = self.difficulty(difficulty).weekly_kills;
            for race in pool.into_iter().take(kill_tasks - kills.len()) {
                let required = self.chance.between(least.into(), most.into());
                kills.push(KillTask {
                    race,
                    required: u16::try_from(required).unwrap_or(u16::MAX),
                    current: 0,
                });
            }
            kills.sort_by_key(|it| (it.required, it.race));
        }
        if deliveries.len() < delivery_tasks {
            let mut pool = rules.deliveries.clone();
            pool.retain(|own| deliveries.iter().all(|it| it.item != own.item()));
            self.chance.shuffle(&mut pool);
            let usual = self.difficulty(difficulty).weekly_items;
            for own in pool.into_iter().take(delivery_tasks - deliveries.len()) {
                let (least, most) = match own {
                    Delivery::Usual(_) => usual,
                    Delivery::Own { amount, .. } => amount,
                };
                deliveries.push(DeliveryTask {
                    item: own.item(),
                    required: self.chance.between(least.into(), most.into()),
                    done: false,
                });
            }
        }
        let week = &board_week(self, id);
        if (&week.kills, &week.deliveries) == (&kills, &deliveries) {
            return;
        }
        if let Some(board) = self.board_mut(id) {
            board.week.kills = kills;
            board.week.deliveries = deliveries;
        }
        self.sum_week(id);
    }

    /// Adds up what the finished tasks are worth.
    fn sum_week(&mut self, id: CreatureId) {
        let Some(week) = self.task_board(id).map(|board| &board.week) else {
            return;
        };
        let kills = week.kills.iter().chain([&week.any]);
        let kills = kills.filter(|it| it.is_done()).count();
        let deliveries = week.deliveries.iter().filter(|it| it.done).count();
        let small = |count| u8::try_from(count).unwrap_or(u8::MAX);
        let (kills, deliveries) = (small(kills), small(deliveries));
        let each = self.difficulty(week.difficulty).weekly_points;
        let rules = &self.task_rules.weekly;
        let points = u32::from(kills)
            .saturating_mul(each)
            .saturating_add(u32::from(deliveries).saturating_mul(rules.delivery_points));
        let soulseals = rules
            .soulseals
            .saturating_mul(u32::from(kills) + u32::from(deliveries));
        if let Some(board) = self.board_mut(id) {
            board.week.kills_done = kills;
            board.week.deliveries_done = deliveries;
            board.week.points = points;
            board.week.soulseals = soulseals;
        }
    }

    pub(super) fn count_for_week(&mut self, id: CreatureId, race: u16) -> bool {
        let Some(board) = self.task_board(id).filter(|it| it.week.began) else {
            return false;
        };
        let mut kills = board.week.kills.iter();
        let own = kills.position(|it| race != 0 && it.race == race && !it.is_done());
        if board.week.any.is_done() && own.is_none() {
            return false;
        }
        let Some(week) = self.board_mut(id).map(|board| &mut board.week) else {
            return false;
        };
        let any = week.any.count();
        let own = own.and_then(|index| week.kills.get_mut(index));
        let own = own.is_some_and(KillTask::count);
        for (is_done, done) in [(any, TaskDone::AnyCreature), (own, TaskDone::Weekly(race))] {
            if is_done {
                let experience = self.weekly_experience(id, true);
                self.sum_week(id);
                self.praise_week(id, experience, true);
                self.finish_task(id, done);
            }
        }
        true
    }

    fn praise_week(&mut self, id: CreatureId, experience: u32, is_kill: bool) {
        self.reward_experience(id, experience.into(), SOURCE);
        self.add_total(id, TASKS_DONE, 1);
        for (achievement, times) in ANY_TASK {
            self.strive(id, achievement, times);
        }
        let difficulty = self.task_board(id).map_or(0, |it| it.week.difficulty);
        let of_kind = KILL_TASK.get(usize::from(difficulty));
        if let Some(&(achievement, times)) = of_kind.filter(|_| is_kill) {
            self.strive(id, achievement, times);
        }
    }

    /// Units a player could deliver of each item asked for: what it wears and
    /// what is no common item, such as one with a tier, stay out of it.
    #[must_use]
    pub fn at_hand(&self, id: CreatureId, items: &[u16]) -> Vec<u32> {
        let each = items.iter();
        each.map(|&item| self.units_at_hand(id, item)).collect()
    }

    fn units_at_hand(&self, id: CreatureId, item: u16) -> u32 {
        let carried = self.spare_piles(id, item).map(|it| u32::from(it.2));
        carried.sum::<u32>().saturating_add(self.stashed(id, item))
    }

    fn spare_piles(
        &self,
        id: CreatureId,
        type_id: u16,
    ) -> impl Iterator<Item = (Place, u64, u16)> + '_ {
        let piles = self.carried_of(id, type_id, None);
        piles.filter(|&(place, number, _)| {
            let item = self.item(place, number);
            matches!(place, Place::Inside(_))
                && item.is_some_and(|it| it.attributes.is_none() && it.contents.is_none())
        })
    }

    /// Takes what a task asks for, from the backpacks first, and pays for it.
    pub(super) fn deliver_task(&mut self, id: CreatureId, index: usize) {
        let Some(board) = self.task_board(id).filter(|it| it.week.began) else {
            return;
        };
        let Some(&task) = board.week.deliveries.get(index).filter(|it| !it.done) else {
            return;
        };
        if self.units_at_hand(id, task.item) < task.required {
            return;
        }
        let stackable = self.types.get(task.item).is_some_and(|it| it.stackable());
        let mut left = task.required;
        let piles: Vec<_> = self.spare_piles(id, task.item).collect();
        for (place, number, units) in piles {
            if left == 0 {
                break;
            }
            let taken = u16::try_from(left).unwrap_or(u16::MAX).min(units);
            let count = if stackable { taken } else { u16::MAX };
            if let Some(item) = self.take(place, number, count) {
                self.destroy(item);
                left -= u32::from(taken);
            }
        }
        self.note_change(Some(id));
        if !self.take_stashed(id, task.item, left) {
            return;
        }
        let experience = self.weekly_experience(id, false);
        let own = self
            .board_mut(id)
            .and_then(|board| board.week.deliveries.get_mut(index));
        if let Some(own) = own {
            own.done = true;
        }
        self.sum_week(id);
        self.praise_week(id, experience, false);
    }

    /// Puts what the open deliveries of a player ask for in its stash. Returns
    /// how many units it got.
    pub fn stock_deliveries(&mut self, id: CreatureId) -> u32 {
        let week = board_week(self, id);
        let mut given = 0;
        for task in week.deliveries.iter().filter(|it| !it.done) {
            let missing = task
                .required
                .saturating_sub(self.units_at_hand(id, task.item));
            if missing > 0 && self.add_stashed(id, task.item, missing) {
                given += missing;
            }
        }
        given
    }
}

fn board_week(world: &World, id: CreatureId) -> Week {
    let board = world.task_board(id);
    board.map(|board| board.week.clone()).unwrap_or_default()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn experience_grows_with_the_level() {
        for (level, experience) in [
            (1, 50),
            (8, 1_100),
            (83, 166_100),
            (100, 199_401),
            (150, 299_101),
            (999, 1_992_014),
            (1_000, 1_994_008),
        ] {
            assert_eq!(experience_at(level), experience, "{level}");
        }
    }
}
