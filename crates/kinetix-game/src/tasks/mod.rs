// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The task board: creatures to hunt for a prize, the tasks of each week and
//! what the points of both buy.
//!
//! The rules come from the files of the server. What each player has is read
//! once, when it comes, and written with the character when it changed.

mod bounty;
mod kept;
mod shop;
mod weekly;

pub use bounty::{BountyTask, Place, Reroll, Stage};
pub use shop::{EliteOffer, OfferState, TaskStall};
pub use weekly::{DeliveryTask, KillTask, Week};

use kinetix_core::Data;
use kinetix_data::tasks::Difficulty;

use crate::{
    Creature, CreatureId, Elite, Favor, GameEvent, MessageKind, Player, Quarry, Talisman, World,
    pass::Deed, player::STAFF, slot,
};

/// Icons beside the name of what is hunted, as the client numbers them.
const WEEKLY_MARK: u8 = 8;
const BOUNTY_MARK: u8 = 9;

const POINTS: &str = "task.points";
/// Points that bought something, which titles look at.
const INVESTED: &str = "task.invested";

/// Seconds to choose a creature after using the obelisk of the soulpit.
/// ASSUMED(15.40): as in Canary.
const PIT_SECONDS: u64 = 120;

/// What a player has in the task board.
#[derive(Clone, Debug, Default)]
pub struct TaskBoard {
    pub bounty_points: u32,
    pub elite_points: u32,
    pub soulseals: u32,
    /// More tasks each week, bought in the store.
    pub expansion: bool,
    /// Keeps more reroll tokens, and uses the talisman in weekly tasks too.
    pub more_rerolls: bool,
    pub weekly_talisman: bool,
    /// Promotion points bought with task points and with elite points.
    pub wheel: u16,
    pub elite_wheel: u16,
    /// Levels of the talisman: damage, life leech, loot and bestiary.
    pub upgrades: [u16; 4],
    pub difficulty: u8,
    /// Whether new bounty tasks are elite ones.
    pub elite: bool,
    pub rerolls: u8,
    /// When the token of the day was taken, in Unix time.
    pub(crate) claimed_at: u64,
    /// Creatures passed over, and how many times.
    pub(crate) passed: Vec<(u16, u8)>,
    /// Those to choose from, or the only one chosen.
    pub bounty: Vec<BountyTask>,
    pub places: [Place; bounty::PLACES],
    pub week: Week,
    /// Until when a creature may be chosen for the soulpit.
    pub(crate) pit_until: u64,
    /// Whether something is yet to be written with the character.
    pub(crate) changed: bool,
}

/// The windows of the board, as the client numbers them.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskWindow {
    Bounty,
    Weekly,
    Shop,
}

/// What a player does in the task board.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskOrder {
    Show(TaskWindow),
    ChooseBounty { difficulty: u8, elite: bool },
    Reroll,
    ClaimReroll,
    Select(u8),
    Claim,
    Upgrade(u8),
    Deliver(u8),
    ChooseWeek(u8),
    Buy(u16),
    OpenPlace,
    ClearPlace { place: u16, liked: bool },
    FillPlace { place: u16, race: u16, liked: bool },
}

impl TaskOrder {
    fn window(self) -> TaskWindow {
        match self {
            Self::Show(window) => window,
            Self::Deliver(_) | Self::ChooseWeek(_) => TaskWindow::Weekly,
            Self::Buy(_) => TaskWindow::Shop,
            _ => TaskWindow::Bounty,
        }
    }
}

/// What the board counts and gives.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskFund {
    Bounty,
    Elite,
    Soulseals,
}

/// A task that was just finished, for the client to praise.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TaskDone {
    Bounty(u16),
    Weekly(u16),
    AnyCreature,
}

/// What a level of the talisman adds, in hundredths of a percent.
/// ASSUMED(15.40): as in Canary: 2.5% at first, and less for each level.
pub(crate) fn talisman_power(level: u16) -> u32 {
    let (first, second, rest) = steps(level);
    250 + first * 50 + second * 25 + rest * 10
}

/// The chance of a kill counting twice, in tenths of a percent.
pub(crate) fn twice_chance(level: u16) -> u32 {
    let (first, second, rest) = steps(level);
    50 + first * 10 + second * 5 + rest * 2
}

fn steps(level: u16) -> (u32, u32, u32) {
    let level = u32::from(level);
    let first = level.min(15);
    let second = (level - first).min(40);
    (first, second, level - first - second)
}

impl Player {
    #[must_use]
    pub fn task_points(&self) -> u64 {
        match self.data.get(POINTS) {
            Some(&Data::Whole(points)) => u64::try_from(points).unwrap_or(0),
            _ => 0,
        }
    }

    fn keep_points(&mut self, name: &str, points: u64) {
        let points = i64::try_from(points).unwrap_or(i64::MAX);
        self.data.set(name, Some(Data::Whole(points)));
    }
}

impl TaskBoard {
    fn fund(&mut self, fund: TaskFund) -> &mut u32 {
        match fund {
            TaskFund::Bounty => &mut self.bounty_points,
            TaskFund::Elite => &mut self.elite_points,
            TaskFund::Soulseals => &mut self.soulseals,
        }
    }

    /// Pays with points, all of the price or none.
    fn pay(&mut self, fund: TaskFund, price: u32) -> bool {
        let left = self.fund(fund).checked_sub(price);
        if let Some(left) = left {
            *self.fund(fund) = left;
        }
        left.is_some()
    }
}

impl World {
    /// The board of a player who may use it: who has no vocation yet does not.
    #[must_use]
    pub fn task_board(&self, id: CreatureId) -> Option<&TaskBoard> {
        let player = self.creature(id)?.player()?;
        let may = self.task_rules.enabled && (player.vocation != 0 || player.rank >= STAFF);
        may.then_some(&player.tasks)
    }

    fn board_mut(&mut self, id: CreatureId) -> Option<&mut TaskBoard> {
        self.task_board(id)?;
        let player = self.creatures.get_mut(id)?.player_mut()?;
        player.tasks.changed = true;
        Some(&mut player.tasks)
    }

    fn difficulty(&self, number: u8) -> &Difficulty {
        let all = &self.task_rules.difficulties;
        all.get(usize::from(number)).unwrap_or(&all[0])
    }

    /// The hardest difficulty a player may choose.
    #[must_use]
    pub fn hardest_task(&self, id: CreatureId) -> u8 {
        let level = self.level_of(id).map_or(1, |(level, _)| level);
        let all = self.task_rules.difficulties.iter();
        let open = all.skip(1).take_while(|it| it.level <= level).count();
        u8::try_from(open).unwrap_or(0)
    }

    /// Takes what was saved with a character. A list it has no tasks in gets
    /// new ones, and a week that ended is paid.
    pub(crate) fn open_board(&mut self, id: CreatureId) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.tasks = TaskBoard::read(&player.data);
        }
        self.settle_board(id);
        self.mark_quarries(id);
    }

    /// Shows a player who just came what it hunts.
    pub fn greet_hunter(&mut self, id: CreatureId) {
        if self.task_board(id).is_some() {
            for window in [TaskWindow::Bounty, TaskWindow::Weekly] {
                self.tell_once(GameEvent::TasksShown { id, window });
            }
        }
    }

    /// Brings the board up to now, before anything looks at it.
    fn settle_board(&mut self, id: CreatureId) {
        self.turn_week(id);
        self.fill_bounty(id);
        self.fill_week(id);
    }

    /// Does what a player asks for in the board, and shows it how it is now.
    pub fn order_task(&mut self, id: CreatureId, order: TaskOrder) {
        if self.task_board(id).is_none() {
            return;
        }
        self.settle_board(id);
        match order {
            TaskOrder::Show(_) => {}
            TaskOrder::ChooseBounty { difficulty, elite } => {
                self.choose_bounty(id, difficulty, elite);
            }
            TaskOrder::Reroll => self.reroll_bounty(id),
            TaskOrder::ClaimReroll => self.claim_reroll(id),
            TaskOrder::Select(index) => self.select_bounty(id, index.into()),
            TaskOrder::Claim => self.claim_bounty(id),
            TaskOrder::Upgrade(which) => self.upgrade_talisman(id, which.into()),
            TaskOrder::Deliver(index) => self.deliver_task(id, index.into()),
            TaskOrder::ChooseWeek(difficulty) => self.choose_week(id, difficulty),
            TaskOrder::Buy(index) => self.buy_with_tasks(id, index.into()),
            TaskOrder::OpenPlace => self.open_place(id),
            TaskOrder::ClearPlace { place, liked } => self.clear_place(id, place.into(), liked),
            TaskOrder::FillPlace { place, race, liked } => {
                self.fill_place(id, place.into(), race, liked);
            }
        }
        self.mark_quarries(id);
        let window = order.window();
        self.tell_once(GameEvent::TasksShown { id, window });
    }

    fn upgrade_talisman(&mut self, id: CreatureId, which: usize) {
        let levels = self.task_rules.talisman.levels;
        let Some(board) = self.task_board(id) else {
            return;
        };
        let Some(&level) = board.upgrades.get(which).filter(|&&level| level < levels) else {
            return;
        };
        let price = self.upgrade_price(level);
        if let Some(board) = self.board_mut(id)
            && board.pay(TaskFund::Bounty, price.into())
            && let Some(level) = board.upgrades.get_mut(which)
        {
            *level += 1;
        }
    }

    /// What the next level of the talisman costs, in bounty points.
    #[must_use]
    pub fn upgrade_price(&self, level: u16) -> u16 {
        let (first, more) = self.task_rules.talisman.price;
        first.saturating_add(level.saturating_mul(more))
    }

    /// Tells the fights what a player hunts.
    pub(crate) fn mark_quarries(&mut self, id: CreatureId) {
        let quarries = self.task_board(id).map(|board| self.quarries_of(board));
        self.set_quarries(id, quarries.unwrap_or_default());
    }

    fn quarries_of(&self, board: &TaskBoard) -> Vec<Quarry> {
        let rules = &self.task_rules;
        let [damage, leech, ..] = board.upgrades.map(talisman_power);
        let talisman = Talisman {
            item: rules.talisman.item,
            damage: (damage, rules.talisman.damage_chance),
            life_leech: (leech, rules.talisman.life_leech_chance),
        };
        let mut found = Vec::new();
        let hunted = board.bounty.iter().find(|it| it.stage == Stage::Hunted);
        if let Some(task) = hunted {
            found.push(Quarry {
                race: task.race,
                marks: vec![BOUNTY_MARK],
                talisman: Some(talisman),
                elite: task.elite.then_some(Elite {
                    hits_harder: rules.elite.hits_harder,
                    hurts_less: rules.elite.hurts_less,
                }),
            });
        }
        for task in board.week.kills.iter().filter(|it| !it.is_done()) {
            if let Some(known) = found.iter_mut().find(|it| it.race == task.race) {
                known.marks.push(WEEKLY_MARK);
                continue;
            }
            found.push(Quarry {
                race: task.race,
                marks: vec![WEEKLY_MARK],
                talisman: board.weekly_talisman.then_some(talisman),
                elite: None,
            });
        }
        found
    }

    /// The talisman works only while worn in the slot of ammunition.
    fn wears_talisman(&self, id: CreatureId) -> bool {
        let worn = self.worn(id, slot::EXTRA);
        worn.is_some_and(|look| look.type_id == self.task_rules.talisman.item)
    }

    /// What the talisman and the calendar add to what a monster leaves, in
    /// hundredths of a percent, and how the player is told of it.
    pub(crate) fn hunter_luck(&self, id: CreatureId, target: CreatureId) -> Vec<(u32, String)> {
        let mut found = Vec::new();
        let tell = |name: &str, more: u32| {
            let percent = more.saturating_add(50) / 100;
            (more, format!("{name} {percent}%"))
        };
        // It does not add up with this charm.
        let gut = self.charms_between(id, target).strength(crate::Charm::Gut);
        if gut == 0
            && self.uses_talisman_on(id, target)
            && let Some(board) = self.task_board(id)
        {
            found.push(tell("task board bonus", talisman_power(board.upgrades[2])));
        }
        // Between zero and what fits, as the cast stops at the limits.
        #[allow(clippy::cast_possible_truncation, clippy::cast_sign_loss)]
        let favor = (self.favor(id, Favor::Loot) * 100.0) as u32;
        if favor > 0 {
            found.push(tell("anniversary calendar bonus", favor));
        }
        found
    }

    fn uses_talisman_on(&self, id: CreatureId, target: CreatureId) -> bool {
        self.wears_talisman(id)
            && self
                .quarry(id, target)
                .is_some_and(|it| it.talisman.is_some())
    }

    /// Counts a monster that died for the tasks of a player.
    pub(crate) fn count_task_kill(&mut self, id: CreatureId, target: CreatureId) {
        if self.task_board(id).is_none() || self.is_soul(target) {
            return;
        }
        let Some(dead) = self.creature(target) else {
            return;
        };
        let is_summoned = dead.master.is_some();
        // Bosses that reward everyone and what others call are not counted.
        let Some(kind) = dead.monster().map(|monster| monster.kind.clone()) else {
            return;
        };
        if kind.reward_boss || is_summoned {
            return;
        }
        let race = kind.beast.as_deref().map_or(0, |beast| beast.race);
        self.turn_week(id);
        if race != 0 && self.uses_talisman_on(id, target) && self.beast_stage(id, race) < 4 {
            let level = self.task_board(id).map_or(0, |board| board.upgrades[3]);
            if self.chance.one_in(twice_chance(level), 1_000) {
                let double = if self.festivity.double_bestiary { 2 } else { 1 };
                let times = self.rates.bestiary * self.betterment(id) * double;
                self.count_kills(id, &kind, times);
                self.tell(
                    id,
                    MessageKind::Loot,
                    "Your Bounty Talisman's bestiary bonus activated! This kill counted twice.",
                );
            }
        }
        let bounty = race != 0 && self.count_for_bounty(id, race);
        let weekly = self.count_for_week(id, race);
        for (changed, window) in [(bounty, TaskWindow::Bounty), (weekly, TaskWindow::Weekly)] {
            if changed {
                self.tell_once(GameEvent::TasksShown { id, window });
            }
        }
    }

    fn finish_task(&mut self, id: CreatureId, done: TaskDone) {
        self.emit(GameEvent::TaskDone { id, done });
        if matches!(done, TaskDone::Bounty(_)) {
            self.advance_pass(id, Deed::Bounty, 1);
        }
        self.mark_quarries(id);
    }

    /// Adds to a total shown in the rankings.
    fn add_total(&mut self, id: CreatureId, name: &str, amount: u32) {
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            let before = match player.data.get(name) {
                Some(&Data::Whole(before)) => before,
                _ => 0,
            };
            let total = before.saturating_add(amount.into());
            player.data.set(name, Some(Data::Whole(total)));
        }
    }

    /// Gives hunting task points. A refund no longer counts as invested.
    pub fn give_task_points(&mut self, id: CreatureId, amount: u64, refund: bool) {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        player.keep_points(POINTS, player.task_points().saturating_add(amount));
        if refund {
            let invested = player.invested().saturating_sub(amount);
            player.keep_points(INVESTED, invested);
        }
        self.tell_once(GameEvent::TaskFundsChanged { id });
    }

    /// Takes hunting task points, all of them or none. Those that buy
    /// something count as invested.
    pub fn take_task_points(&mut self, id: CreatureId, amount: u64, invests: bool) -> bool {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return false;
        };
        let Some(left) = player.task_points().checked_sub(amount) else {
            return false;
        };
        player.keep_points(POINTS, left);
        if invests {
            let invested = player.invested().saturating_add(amount);
            player.keep_points(INVESTED, invested);
        }
        self.tell_once(GameEvent::TaskFundsChanged { id });
        true
    }

    /// Gives points of the board, or takes them when below zero. False if the
    /// player does not have as many.
    pub fn change_task_fund(&mut self, id: CreatureId, fund: TaskFund, by: i64) -> bool {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return false;
        };
        let now = i64::from(*player.tasks.fund(fund)).saturating_add(by);
        if now < 0 {
            return false;
        }
        *player.tasks.fund(fund) = u32::try_from(now).unwrap_or(u32::MAX);
        player.tasks.changed = true;
        self.tell_once(GameEvent::TaskFundsChanged { id });
        true
    }

    /// Gives a player more tasks each week, from this one on, or takes them.
    pub fn expand_tasks(&mut self, id: CreatureId, expanded: bool) {
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        if player.tasks.expansion == expanded {
            return;
        }
        player.tasks.expansion = expanded;
        player.tasks.changed = true;
        self.fill_week(id);
        self.mark_quarries(id);
        if self.task_board(id).is_some() {
            let window = TaskWindow::Weekly;
            self.tell_once(GameEvent::TasksShown { id, window });
        }
    }

    /// Lets a player choose who to fight in the soulpit.
    pub fn open_pit(&mut self, id: CreatureId) -> bool {
        let until = self.unix_time() + PIT_SECONDS;
        let Some(board) = self.board_mut(id) else {
            return false;
        };
        board.pit_until = until;
        self.emit(GameEvent::PitShown { id });
        true
    }

    /// What it costs a player to fight a race in the soulpit, in soulseals.
    /// Each time it was let choose is good for one answer.
    ///
    /// # Errors
    /// Tells why it may not.
    pub fn pit_price(&mut self, id: CreatureId, race: u16) -> Result<u32, &'static str> {
        const COMMON: u8 = 1;
        let now = self.unix_time();
        let until = self
            .board_mut(id)
            .map_or(0, |board| std::mem::take(&mut board.pit_until));
        if until <= now {
            return Err("The Soulpit entrance is no longer authorized.");
        }
        let beast = self.beast(race).and_then(|kind| kind.beast.as_deref());
        // By the players who wrote about it, only those that are not rare.
        let beast = beast.filter(|beast| beast.occurrence <= COMMON);
        let Some(beast) = beast else {
            return Err("That creature is not available in the Soulpit.");
        };
        let price = (u32::from(beast.stars) + 1) * 10;
        let has = self.task_board(id).map_or(0, |board| board.soulseals);
        if has < price {
            return Err("You do not have enough Soulseals.");
        }
        Ok(price)
    }

    pub fn refuse_pit(&mut self, id: CreatureId, why: &str) {
        self.tell(id, MessageKind::Event, why);
    }

    /// What the files of the board name and this server does not have, which
    /// is left out of it.
    pub fn check_task_rules(&mut self) -> Vec<String> {
        let mut rules = std::sync::Arc::unwrap_or_clone(std::mem::take(&mut self.task_rules));
        let mut problems = Vec::new();
        rules.deliveries.retain(|it| {
            let item = it.item;
            let kind = self.types.get(item);
            let is_there = kind.is_some_and(|kind| kind.takeable);
            if !is_there {
                problems.push(format!("deliveries: nobody can carry item {item}"));
            }
            is_there
        });
        for offer in &rules.offers {
            if let Some(problem) = self.offer_problem(&offer.prize) {
                problems.push(format!("shop: {:?}: {problem}", offer.name));
            }
        }
        self.task_rules = rules.into();
        problems
    }
}

impl Player {
    fn invested(&self) -> u64 {
        match self.data.get(INVESTED) {
            Some(&Data::Whole(points)) => u64::try_from(points).unwrap_or(0),
            _ => 0,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_talisman_grows_less_at_each_step() {
        for (level, power, twice) in [
            (0, 250, 50),
            (15, 1_000, 200),
            (16, 1_025, 205),
            (55, 2_000, 400),
            (355, 5_000, 1_000),
        ] {
            assert_eq!(talisman_power(level), power, "{level}");
            assert_eq!(twice_chance(level), twice, "{level}");
        }
    }
}
