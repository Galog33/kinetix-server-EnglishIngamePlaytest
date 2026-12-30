// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How the task board is kept with its character, value by value.

use kinetix_core::Data;

use super::{BountyTask, DeliveryTask, KillTask, Place, Stage, TaskBoard, bounty::PLACES};
use crate::{Player, Store};

/// More than any server gives; what is beyond it was not written by this one.
const MOST_TASKS: u16 = 50;
const UPGRADES: [&str; 4] = ["damage", "life-leech", "more-loot", "double-bestiary"];

/// Reads or writes every value under the same names.
trait Keeper {
    fn whole<T: Copy + Into<i64> + TryFrom<i64>>(&mut self, name: &str, value: &mut T);
    fn flag(&mut self, name: &str, value: &mut bool);
    fn text(&mut self, name: &str, value: &mut String);
}

struct Reading<'a>(&'a Store);
struct Writing<'a>(&'a mut Store);

fn full(name: &str) -> String {
    format!("task-board.{name}")
}

impl Keeper for Reading<'_> {
    fn whole<T: Copy + Into<i64> + TryFrom<i64>>(&mut self, name: &str, value: &mut T) {
        let kept = match self.0.get(&full(name)) {
            Some(&Data::Whole(kept)) => T::try_from(kept).ok(),
            _ => None,
        };
        *value = kept.unwrap_or(*value);
    }

    fn flag(&mut self, name: &str, value: &mut bool) {
        if let Some(&Data::Flag(kept)) = self.0.get(&full(name)) {
            *value = kept;
        }
    }

    fn text(&mut self, name: &str, value: &mut String) {
        if let Some(Data::Text(kept)) = self.0.get(&full(name)) {
            *value = kept.to_string();
        }
    }
}

impl Keeper for Writing<'_> {
    fn whole<T: Copy + Into<i64> + TryFrom<i64>>(&mut self, name: &str, value: &mut T) {
        self.0.set(&full(name), Some(Data::Whole((*value).into())));
    }

    fn flag(&mut self, name: &str, value: &mut bool) {
        self.0.set(&full(name), Some(Data::Flag(*value)));
    }

    fn text(&mut self, name: &str, value: &mut String) {
        let text = std::mem::take(value);
        self.0.set(&full(name), Some(Data::Text(text)));
    }
}

/// Numbers with 64 bits, which have to fit in what is kept.
fn moment(keeper: &mut impl Keeper, name: &str, value: &mut u64) {
    let mut kept = i64::try_from(*value).unwrap_or(i64::MAX);
    keeper.whole(name, &mut kept);
    *value = u64::try_from(kept).unwrap_or(0);
}

/// Goes through a list, which has as many as were kept.
fn list<K: Keeper, T: Default>(
    keeper: &mut K,
    (count, each): (&str, &str),
    items: &mut Vec<T>,
    mut keep: impl FnMut(&mut K, &str, &mut T),
) {
    let mut length = u16::try_from(items.len()).unwrap_or(MOST_TASKS);
    keeper.whole(count, &mut length);
    items.resize_with(length.min(MOST_TASKS).into(), T::default);
    for (index, item) in items.iter_mut().enumerate() {
        keep(keeper, &format!("{each}-{index}"), item);
    }
}

impl TaskBoard {
    fn pass_through(&mut self, keeper: &mut impl Keeper) {
        keeper.whole("general.bounty-points", &mut self.bounty_points);
        keeper.whole("general.elite-points", &mut self.elite_points);
        keeper.whole("general.soulseals", &mut self.soulseals);
        keeper.flag("general.weekly-expansion-unlocked", &mut self.expansion);
        keeper.flag("general.reroll-limit-upgrade", &mut self.more_rerolls);
        keeper.flag("general.weekly-talisman-upgrade", &mut self.weekly_talisman);
        for (name, bought) in [
            ("wheel.multiplier", &mut self.wheel),
            ("elite-wheel.multiplier", &mut self.elite_wheel),
        ] {
            // What is kept is the number of the next one to buy.
            let mut next = bought.saturating_add(1);
            keeper.whole(name, &mut next);
            *bought = next.saturating_sub(1).min(super::shop::MOST_PROMOTION);
        }
        for (name, level) in UPGRADES.into_iter().zip(&mut self.upgrades) {
            keeper.whole(&format!("upgrades.{name}"), level);
        }
        keeper.whole("bounty.difficulty", &mut self.difficulty);
        keeper.flag("bounty.elite-enabled", &mut self.elite);
        keeper.whole("bounty.daily-rerolls", &mut self.rerolls);
        moment(keeper, "bounty.last-reroll-claim", &mut self.claimed_at);
        // Pairs such as "21:3", one for each creature.
        let passed = self.passed.iter();
        let passed: Vec<_> = passed
            .map(|(race, times)| format!("{race}:{times}"))
            .collect();
        let mut passed = passed.join(";");
        keeper.text("bounty.discards", &mut passed);
        if !passed.is_empty() {
            let pairs = passed.split(';').filter_map(|pair| {
                let (race, times) = pair.split_once(':')?;
                Some((race.parse().ok()?, times.parse().ok()?))
            });
            self.passed = pairs.collect();
        }
        list(
            keeper,
            ("bounty.task-count", "bounty.task"),
            &mut self.bounty,
            keep_bounty,
        );
        for (index, place) in self.places.iter_mut().enumerate() {
            let name = format!("bounty.preference-{}", index + 1);
            let Place {
                open,
                liked,
                unwanted,
            } = place;
            keeper.flag(&format!("{name}.unlocked"), open);
            keeper.whole(&format!("{name}.preferred-race"), liked);
            keeper.whole(&format!("{name}.unwanted-race"), unwanted);
        }
        self.pass_week(keeper);
    }

    fn pass_week(&mut self, keeper: &mut impl Keeper) {
        let week = &mut self.week;
        moment(keeper, "meta.next-weekly-reset", &mut week.ends_at);
        keeper.whole("weekly.difficulty", &mut week.difficulty);
        let mut pending = !week.began;
        keeper.flag("weekly.selection-pending", &mut pending);
        week.began = !pending;
        keeper.whole("weekly.kills-completed", &mut week.kills_done);
        keeper.whole("weekly.items-completed", &mut week.deliveries_done);
        keeper.whole("weekly.points", &mut week.points);
        keeper.whole("weekly.soulseals", &mut week.soulseals);
        keeper.whole("weekly.any-creature.required", &mut week.any.required);
        keeper.whole("weekly.any-creature.current", &mut week.any.current);
        list(
            keeper,
            ("weekly.kill-count", "weekly.kill"),
            &mut week.kills,
            |keeper, name, task: &mut KillTask| {
                keeper.whole(&format!("{name}.race-id"), &mut task.race);
                keeper.whole(&format!("{name}.required"), &mut task.required);
                keeper.whole(&format!("{name}.current"), &mut task.current);
            },
        );
        list(
            keeper,
            ("weekly.item-count", "weekly.item"),
            &mut week.deliveries,
            |keeper, name, task: &mut DeliveryTask| {
                keeper.whole(&format!("{name}.item-id"), &mut task.item);
                keeper.whole(&format!("{name}.required"), &mut task.required);
                keeper.flag(&format!("{name}.completed"), &mut task.done);
            },
        );
    }

    pub(crate) fn read(data: &Store) -> Self {
        let mut board = Self::default();
        board.pass_through(&mut Reading(data));
        board.places[0].open = true;
        for place in board.places.iter_mut().filter(|it| !it.open) {
            *place = Place::default();
        }
        board.difficulty = board.difficulty.min(3);
        board.week.difficulty = board.week.difficulty.min(3);
        // Only one is hunted at a time.
        let taken = board.bounty.iter().find(|it| it.stage != Stage::Offered);
        if let Some(&taken) = taken {
            board.bounty = vec![taken];
        }
        board
    }
}

fn keep_bounty(keeper: &mut impl Keeper, name: &str, task: &mut BountyTask) {
    keeper.whole(&format!("{name}.race-id"), &mut task.race);
    keeper.whole(&format!("{name}.required"), &mut task.required);
    keeper.whole(&format!("{name}.current"), &mut task.current);
    keeper.whole(&format!("{name}.experience"), &mut task.experience);
    keeper.whole(&format!("{name}.bounty-points"), &mut task.points);
    keeper.whole(&format!("{name}.marker"), &mut task.kind);
    keeper.whole(&format!("{name}.elite-points"), &mut task.elite_points);
    keeper.flag(&format!("{name}.escalated"), &mut task.grown);
    keeper.flag(&format!("{name}.elite"), &mut task.elite);
    task.kind = task.kind.min(3);
    let mut stage = task.stage as u8;
    keeper.whole(&format!("{name}.state"), &mut stage);
    task.stage = match stage {
        0 => Stage::Offered,
        _ if task.current >= task.required => Stage::Done,
        1 => Stage::Hunted,
        _ => Stage::Done,
    };
}

impl Player {
    /// Puts what changed in the task board with what is saved.
    pub fn keep_tasks(&mut self) {
        if std::mem::take(&mut self.tasks.changed) {
            let mut board = self.tasks.clone();
            board.pass_through(&mut Writing(&mut self.data));
        }
    }
}

const _: () = assert!(PLACES == 5);

#[cfg(test)]
mod tests {
    use super::*;
    use crate::Week;

    #[test]
    fn what_is_kept_comes_back() {
        let mut player = Player::default();
        let mut places = [Place::default(); PLACES];
        places[0].open = true;
        places[1] = Place {
            open: true,
            liked: 21,
            unwanted: 22,
        };
        player.tasks = TaskBoard {
            bounty_points: 7,
            soulseals: 8,
            wheel: 3,
            upgrades: [1, 2, 3, 4],
            elite: true,
            claimed_at: 1_800_000_000,
            passed: vec![(21, 3), (5, 1)],
            bounty: vec![BountyTask {
                race: 21,
                required: 50,
                current: 9,
                experience: 750,
                points: 3,
                stage: Stage::Hunted,
                kind: 2,
                ..BountyTask::default()
            }],
            places,
            week: Week {
                began: true,
                ends_at: 9,
                kills: vec![KillTask {
                    race: 4,
                    required: 6,
                    current: 6,
                }],
                deliveries: vec![DeliveryTask {
                    item: 3031,
                    required: 70_000,
                    done: true,
                }],
                ..Week::default()
            },
            changed: true,
            ..TaskBoard::default()
        };
        player.keep_tasks();
        let read = TaskBoard::read(&player.data);
        assert_eq!(format!("{:?}", player.tasks), format!("{read:?}"));
        // The wheel is kept as Canary does: the number of the next one.
        let next = player.data.get("task-board.wheel.multiplier");
        assert_eq!(next, Some(&Data::Whole(4)));
    }

    #[test]
    fn odd_values_are_left_out() {
        let mut data = Store::default();
        for (name, value) in [
            ("bounty.task-count", Data::Whole(9_000)),
            ("general.soulseals", Data::Whole(-4)),
            ("bounty.difficulty", Data::Whole(77)),
            ("bounty.discards", Data::Text("x:1;21:2;:".into())),
        ] {
            data.set(&full(name), Some(value));
        }
        let board = TaskBoard::read(&data);
        assert_eq!((board.soulseals, board.difficulty), (0, 3));
        assert_eq!(board.passed, [(21, 2)]);
        assert_eq!(board.bounty.len(), usize::from(MOST_TASKS));
    }
}
