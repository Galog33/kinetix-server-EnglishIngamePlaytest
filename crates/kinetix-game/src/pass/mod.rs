// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The battle pass: missions of each day and week, and the points they give.
//! The official game has none; the rules are of this server.
//!
//! Days begin with the server save. Nothing has to run at that moment: a pass
//! is brought up to now before anything looks at it or adds to it.

mod kept;
mod prizes;
mod shop;
mod view;

use std::sync::Arc;

use kinetix_core::{Day, Moment};
use kinetix_data::pass::{Game, Goal, MissionKind, PassRules, Rank};

pub use prizes::PastSeason;
pub use view::{PassTime, PrizeView};

use crate::{
    Creature, CreatureId, GameEvent, MessageKind, MonsterKind, Player, World, player::STAFF,
};

/// The week of a mission that is only for a day.
const TODAY: u8 = 0;

/// What a character has in the season.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct BattlePass {
    pub(crate) season: u16,
    /// The day of the season it was brought up to.
    day: Option<u32>,
    pub points: u32,
    pub premium: bool,
    /// How many missions were exchanged today.
    pub exchanges: u8,
    /// Those of the weeks in their order, and then those of the day.
    pub missions: Vec<PassMission>,
    /// The chests it opened, by level and track.
    taken: Vec<prizes::Chest>,
    /// Points for the shop that earlier seasons left, and those already spent
    /// in this one.
    saved: u32,
    spent: u32,
    /// Seasons that are over, in their order.
    pub past: Vec<PastSeason>,
    /// Whether something is yet to be written with the character.
    changed: bool,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PassMission {
    /// What it is, in the rules.
    pub key: Box<str>,
    /// Kept too, as the rules may lose a mission that somebody finished.
    pub rank: Rank,
    /// From 1, or 0 for those of the day.
    pub week: u8,
    pub current: u32,
    pub done: bool,
}

/// Something that missions may ask for.
#[derive(Clone, Copy, Debug)]
pub(crate) enum Deed<'a> {
    Killed {
        kind: &'a MonsterKind,
        is_influenced: bool,
    },
    Bounty,
    WeeklyTask,
    Trained,
}

impl Deed<'_> {
    fn counts_for(self, goal: &Goal) -> bool {
        match (self, goal) {
            (Self::Killed { is_influenced, .. }, Goal::Kill(Game::Influenced)) => is_influenced,
            (Self::Killed { kind, .. }, Goal::Kill(game)) => is_game(game, kind),
            (Self::Killed { kind, .. }, Goal::KillBoss) => kind.boss.is_some(),
            (Self::Bounty, Goal::FinishBounty)
            | (Self::WeeklyTask, Goal::FinishWeeklyTask)
            | (Self::Trained, Goal::Train) => true,
            _ => false,
        }
    }
}

fn is_game(game: &Game, kind: &MonsterKind) -> bool {
    match game {
        Game::Any => true,
        Game::Influenced => false,
        Game::Class(class) => {
            let beast = kind.beast.as_deref();
            beast.is_some_and(|beast| beast.class.eq_ignore_ascii_case(class))
        }
        Game::Named(names) => names.iter().any(|it| it.eq_ignore_ascii_case(&kind.name)),
    }
}

impl BattlePass {
    fn has(&self, week: u8, key: &str) -> bool {
        self.missions
            .iter()
            .any(|it| it.week == week && *it.key == *key)
    }

    fn count(&self, week: u8, rank: Rank) -> usize {
        let missions = self.missions.iter();
        missions
            .filter(|it| it.week == week && it.rank == rank)
            .count()
    }

    fn daily_count(&self, rules: &PassRules) -> usize {
        let more = if self.premium { rules.premium_daily } else { 0 };
        usize::from(rules.of(Rank::Daily).count) + usize::from(more)
    }

    /// Adds to the missions a deed counts for, and returns those it finished.
    /// The same mission may be there for two weeks: a deed is of the first.
    fn count_deed(&mut self, rules: &PassRules, deed: Deed<'_>, amount: u32) -> Vec<PassMission> {
        let mut counted: Vec<&str> = Vec::new();
        let mut finished = Vec::new();
        for mission in self.missions.iter_mut().filter(|it| !it.done) {
            let Some(kind) = rules.mission(&mission.key) else {
                continue;
            };
            if counted.contains(&&*kind.key) || !deed.counts_for(&kind.goal) {
                continue;
            }
            counted.push(&kind.key);
            mission.current = mission.current.saturating_add(amount).min(kind.amount);
            self.changed = true;
            if mission.current >= kind.amount {
                mission.done = true;
                let points = rules.of(mission.rank).points;
                self.points = self.points.saturating_add(points);
                finished.push(mission.clone());
            }
        }
        finished
    }
}

impl World {
    /// The season that goes on, if one does, and which day of it is today.
    fn season(&self) -> Option<(u32, &Arc<PassRules>)> {
        let today = Moment::of(self.last_server_save()).date;
        self.passes.season_at(today)
    }

    fn passenger(&mut self, id: CreatureId) -> Option<&mut Player> {
        self.creatures.get_mut(id)?.player_mut()
    }

    /// Takes what was saved with a character.
    pub(crate) fn open_pass(&mut self, id: CreatureId) {
        if !self.passes.enabled {
            return;
        }
        if let Some(player) = self.passenger(id) {
            player.pass = BattlePass::read(&player.data);
        }
        self.close_season(id);
        // Even on the same day, as the rules may have changed meanwhile.
        if let Some((day, rules)) = self.pass_for(id) {
            self.renew_pass(id, day, &rules);
        }
    }

    /// The pass of a player as it is now, while a season goes on. Who has no
    /// vocation yet has none, as with the task board.
    pub fn battle_pass(&mut self, id: CreatureId) -> Option<&BattlePass> {
        self.settle_pass(id)?;
        Some(&self.creature(id)?.player()?.pass)
    }

    /// The day and the rules of the season, for who takes part in it.
    fn pass_for(&self, id: CreatureId) -> Option<(u32, Arc<PassRules>)> {
        let (day, rules) = self.season()?;
        let player = self.creature(id)?.player()?;
        let may = player.vocation != 0 || player.rank >= STAFF;
        may.then(|| (day, Arc::clone(rules)))
    }

    /// Brings a pass up to now, if it is not.
    fn settle_pass(&mut self, id: CreatureId) -> Option<Arc<PassRules>> {
        let (day, rules) = self.pass_for(id)?;
        let pass = &self.creature(id)?.player()?.pass;
        if pass.season != rules.season || pass.day != Some(day) {
            self.renew_pass(id, day, &rules);
        }
        Some(rules)
    }

    /// A new season begins from nothing, the missions of the day change, and
    /// each week that began brings its own.
    fn renew_pass(&mut self, id: CreatureId, day: u32, rules: &PassRules) {
        self.close_season(id);
        let Some(before) = self.creature(id).and_then(Creature::player) else {
            return;
        };
        let before = before.pass.clone();
        let mut pass = before.clone();
        if pass.season != rules.season {
            pass.begin(rules);
        }
        // One that the rules no longer have cannot be finished.
        let known = |it: &PassMission| it.done || rules.mission(&it.key).is_some();
        pass.missions.retain(known);
        let mut yesterday = Vec::new();
        if pass.day != Some(day) {
            pass.day = Some(day);
            pass.exchanges = 0;
            let missions = std::mem::take(&mut pass.missions);
            (yesterday, pass.missions) = missions.into_iter().partition(|it| it.week == TODAY);
        }
        for week in 1..=PassRules::week_of(day) {
            for rank in Rank::WEEKLY {
                let count = usize::from(rules.of(rank).count);
                self.draw_missions(id, &mut pass, (week, rank, count), &[]);
            }
        }
        let count = pass.daily_count(rules);
        self.draw_missions(id, &mut pass, (TODAY, Rank::Daily, count), &yesterday);
        // Those of the day last; the others in the order of their weeks.
        pass.missions
            .sort_by_key(|it| (it.week == TODAY, it.week, it.rank as u8));
        pass.changed |= pass != before;
        let is_new = pass.season != before.season;
        if let Some(player) = self.passenger(id) {
            player.pass = pass;
        }
        if is_new {
            self.tell_once(GameEvent::PassNews { id });
        }
    }

    /// Fills the missions of a rank in a week.
    fn draw_missions(
        &mut self,
        id: CreatureId,
        pass: &mut BattlePass,
        (week, rank, count): (u8, Rank, usize),
        unwanted: &[PassMission],
    ) {
        let missing = count.saturating_sub(pass.count(week, rank));
        if missing == 0 {
            return;
        }
        let drawn = self.missions_for(id, pass, (week, rank), unwanted);
        for key in drawn.into_iter().take(missing) {
            pass.missions.push(PassMission {
                key,
                rank,
                week,
                current: 0,
                done: false,
            });
        }
    }

    /// The missions one could get for a week, in the order they are drawn:
    /// first what it did not have in the season, or yesterday.
    fn missions_for(
        &mut self,
        id: CreatureId,
        pass: &BattlePass,
        (week, rank): (u8, Rank),
        unwanted: &[PassMission],
    ) -> Vec<Box<str>> {
        let Some(rules) = self.season().map(|(_, rules)| Arc::clone(rules)) else {
            return Vec::new();
        };
        let level = self.level_of(id).map_or(1, |(level, _)| level);
        let is_open = |it: &&MissionKind| {
            it.rank == rank
                && it.level <= level
                && !pass.has(week, &it.key)
                && (self.task_rules.enabled
                    || !matches!(it.goal, Goal::FinishBounty | Goal::FinishWeeklyTask))
        };
        let had = |key: &str| {
            let mut missions = pass.missions.iter().chain(unwanted);
            missions.any(|it| *it.key == *key)
        };
        let open = rules.missions.iter().filter(is_open);
        let open = open.map(|it| it.key.clone());
        let (mut old, mut new): (Vec<_>, Vec<_>) = open.partition(|key| had(key));
        self.chance.shuffle(&mut new);
        self.chance.shuffle(&mut old);
        new.append(&mut old);
        new
    }

    /// Counts what a player did.
    pub(crate) fn advance_pass(&mut self, id: CreatureId, deed: Deed<'_>, amount: u32) {
        let Some(rules) = self.settle_pass(id) else {
            return;
        };
        let Some(pass) = self.passenger(id).map(|player| &mut player.pass) else {
            return;
        };
        let finished = pass.count_deed(&rules, deed, amount);
        if !finished.is_empty() {
            self.tell_once(GameEvent::PassNews { id });
        }
        for mission in finished {
            let name = rules.mission(&mission.key).map_or("", |it| &it.name);
            let points = rules.of(mission.rank).points;
            let text =
                format!("Battle Pass: you finished the mission '{name}' and got {points} points.");
            self.tell(id, MessageKind::Event, &text);
        }
    }

    /// Counts charges of exercise weapons a player used up in training.
    pub fn note_training(&mut self, id: CreatureId, charges: u32) {
        self.advance_pass(id, Deed::Trained, charges);
    }

    /// Gold for the next exchange of a player today; nothing if there is none.
    pub fn exchange_price(&mut self, id: CreatureId) -> Option<u64> {
        let rules = self.settle_pass(id)?;
        let done = usize::from(self.creature(id)?.player()?.pass.exchanges);
        let price = rules.exchange_prices.get(done).copied()?;
        let level = self.level_of(id).map_or(1, |(level, _)| level);
        Some(u64::from(price) * u64::from(level))
    }

    /// Puts another mission of the same rank in the place of one that is not
    /// finished, for the price it was told. What was done of it is lost.
    ///
    /// # Errors
    /// Fails with what the player is told; then nothing was paid.
    pub fn exchange_mission(
        &mut self,
        id: CreatureId,
        week: u8,
        key: &str,
        told: u64,
    ) -> Result<(), &'static str> {
        const GONE: &str = "This mission is no longer there.";
        self.settle_pass(id)
            .ok_or("There is no battle pass right now.")?;
        let creature = self.creature(id);
        let pass = creature
            .and_then(Creature::player)
            .map(|it| it.pass.clone());
        let pass = pass.ok_or(GONE)?;
        let mut missions = pass.missions.iter();
        let index = missions
            .position(|it| it.week == week && *it.key == *key)
            .ok_or(GONE)?;
        let old = pass.missions.get(index).ok_or(GONE)?;
        if old.done {
            return Err("You already finished this mission.");
        }
        let price = self.exchange_price(id);
        let price = price.ok_or("You cannot exchange more missions today.")?;
        if price != told {
            return Err("The price is another now. Take a look at it.");
        }
        let drawn = self.missions_for(id, &pass, (week, old.rank), &[]);
        let key = drawn.into_iter().next();
        let key = key.ok_or("There is no other mission for you.")?;
        self.pay(id, price, true)
            .map_err(|_| "You do not have enough gold.")?;
        let player = self.passenger(id).ok_or(GONE)?;
        player.pass.exchanges = player.pass.exchanges.saturating_add(1);
        player.pass.changed = true;
        if let Some(mission) = player.pass.missions.get_mut(index) {
            mission.key = key;
            mission.current = 0;
        }
        Ok(())
    }

    /// Which season goes on, or comes next, for the owner of the server.
    #[must_use]
    pub fn pass_news(&self) -> Option<String> {
        let date = |day: Day| format!("{}-{:02}-{:02}", day.year, day.month, day.day);
        let told = |it: &PassRules| format!("season {}, {:?}", it.season, it.name);
        if !self.passes.enabled {
            return None;
        }
        if let Some((day, rules)) = self.season() {
            let week = PassRules::week_of(day);
            let end = date(rules.end()?);
            return Some(format!(
                "{}, is in week {week} and ends on {end}",
                told(rules)
            ));
        }
        let next = self
            .passes
            .next_after(Moment::of(self.last_server_save()).date);
        Some(match next.and_then(|it| Some((it, it.first_day?))) {
            Some((next, first)) => format!("{} begins on {}", told(next), date(first)),
            None => "it is on, but no season has a day to begin".to_owned(),
        })
    }

    /// Missions that nobody could finish, and prizes that nobody could get.
    #[must_use]
    pub fn pass_problems(&self) -> Vec<String> {
        let mut problems = Vec::new();
        for season in &self.passes.seasons {
            let (number, mut prizes) = (season.season, self.prize_problems(season));
            prizes.extend(self.shop_problems(season));
            problems.extend(prizes.iter().map(|it| format!("season {number}, {it}")));
            for mission in &season.missions {
                let told = self.mission_problems(mission).into_iter();
                let (number, key) = (season.season, &mission.key);
                problems.extend(told.map(|it| format!("season {number}, mission {key:?}: {it}")));
            }
        }
        problems
    }

    fn mission_problems(&self, mission: &MissionKind) -> Vec<String> {
        match &mission.goal {
            Goal::Kill(Game::Named(names)) => {
                let missing = names.iter().filter(|it| self.monster_kind(it).is_none());
                missing
                    .map(|it| format!("there is no creature {it:?}"))
                    .collect()
            }
            Goal::Kill(Game::Class(class)) => {
                let is_there = self
                    .beasts()
                    .any(|(beast, _)| beast.class.eq_ignore_ascii_case(class));
                if is_there {
                    return Vec::new();
                }
                vec![format!("no creature is of class {class:?}")]
            }
            _ => Vec::new(),
        }
    }
}
