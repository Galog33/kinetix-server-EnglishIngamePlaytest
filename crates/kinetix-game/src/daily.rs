// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The daily reward: one for each day of the server, which begins with its
//! save. Taking it day after day makes a streak, and jokers pay for the days
//! that were missed.

use std::collections::BTreeMap;

use kinetix_core::{Data, Position};
use kinetix_data::rewards::{Reward, RewardKind};

use crate::{
    Creature, CreatureId, GameEvent, MessageKind, Player, Trigger, World,
    storefront::{COSMETIC_TOKENS, REWARD_TOKENS},
};

/// How many days there were, and when the last one began, in Unix time.
pub(crate) const DAYS: &str = "daily-reward.saves";
const BEGAN: &str = "daily-reward.last-save";

const STREAK: &str = "daily-reward.streak";
/// The number of the day whose reward was taken last.
const CLAIMED: &str = "daily-reward.claimed-server-save";
const HISTORY: &str = "daily-reward.history";
/// The next of the seven rewards, from zero.
const NEXT: &str = "storage.14897";
const JOKERS: &str = "storage.14903";
/// The last month whose joker was given, counted from year zero.
const JOKER_MONTH: &str = "storage.13414";
const MOST_HISTORY: usize = 15;

const DAY: u64 = 24 * 60 * 60;
const FIREWORK: u16 = 29;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum RewardNews {
    /// Opens the wall, by a shrine or from the panel.
    Wall {
        at_shrine: bool,
    },
    /// Whether the reward of today is still there.
    Today,
    History,
    Refused(&'static str),
}

/// How the streak of a player goes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StreakState {
    /// The reward of today was taken.
    Taken,
    /// It goes on if the reward is taken today, for so many jokers.
    Runs(u32),
    /// It begins again, as there are not so many jokers.
    Lost(u32),
    /// No reward was ever taken.
    New,
}

/// What the wall shows.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RewardWall {
    pub is_taken: bool,
    /// When the next day begins, in Unix time.
    pub next_day: u64,
    /// Which of the seven rewards comes now, from zero.
    pub day: u8,
    pub streak: u32,
    pub state: StreakState,
    pub jokers: u32,
    pub tokens: u32,
    pub cosmetic_tokens: u32,
}

/// A reward that was taken.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RewardTaken {
    pub at: u32,
    pub text: String,
    pub streak: u32,
}

/// A shrine a player used, and until when it helps.
pub(crate) type Shrine = Option<(Position, u64)>;

/// What a player that rests has to wait for, in seconds.
#[derive(Clone, Copy, Debug, Default)]
pub(crate) struct Rested {
    stamina: u16,
    soul: u16,
}

impl World {
    /// The number of today, which goes up once with each server save.
    pub(crate) fn reward_day(&self) -> i64 {
        self.data.get(DAYS).and_then(Data::whole).unwrap_or(0)
    }

    fn reward_day_began(&self) -> u64 {
        let began = self.data.get(BEGAN).and_then(Data::whole);
        began.and_then(|at| u64::try_from(at).ok()).unwrap_or(0)
    }

    /// Begins another day if a server save has passed since the last one. A
    /// server that was closed for many counts one, so that nobody loses a
    /// streak for days when it was not possible to come.
    pub fn renew_reward_day(&mut self) -> bool {
        let last = self.last_server_save();
        // The clocks may go an hour forward, which makes no new day.
        if last < self.reward_day_began() + DAY / 2 {
            return false;
        }
        let day = self.reward_day().saturating_add(1);
        self.data.set(DAYS, Some(Data::Whole(day)));
        let last = i64::try_from(last).unwrap_or(i64::MAX);
        self.data.set(BEGAN, Some(Data::Whole(last)));
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            self.greet_with_reward(id);
            self.renew_calendar(id);
        }
        true
    }

    /// The month of today, counted from year zero.
    fn month(&self) -> i64 {
        let date = kinetix_core::Moment::of(self.unix_time()).date;
        i64::from(date.year) * 12 + i64::from(date.month)
    }

    fn rewarded(&mut self, id: CreatureId) -> Option<&mut Player> {
        self.creatures.get_mut(id)?.player_mut()
    }

    fn reward_news(&mut self, id: CreatureId, news: RewardNews) {
        self.emit(GameEvent::RewardNews { id, news });
    }

    /// Gives the jokers of the months that began since the last time, and
    /// tells whether there is a reward.
    /// ASSUMED(15.40): the client says that every character gets one on the
    /// first day of each month, so those of who was away count too.
    pub fn greet_with_reward(&mut self, id: CreatureId) {
        if self.rewards.days.is_empty() {
            return;
        }
        let month = self.month();
        let most = self.rewards.most_jokers.into();
        let Some(player) = self.rewarded(id) else {
            return;
        };
        let last = player.data.get(JOKER_MONTH).and_then(Data::whole);
        // Older versions stored only the month (1–12). Use its most recent
        // occurrence and convert it even when this month's joker was given.
        let legacy = last.filter(|last| (1..=12).contains(last));
        let last = legacy.map_or(last, |last| {
            let year = (month - 1).div_euclid(12) * 12;
            let last = year + last;
            Some(if last > month { last - 12 } else { last })
        });
        if legacy.is_some() {
            player.data.set(JOKER_MONTH, last.map(Data::Whole));
        }
        let months = last.map_or(1, |last| month.saturating_sub(last));
        if months > 0 {
            player.data.set(JOKER_MONTH, Some(Data::Whole(month)));
            let jokers = player.count(JOKERS);
            let more = u32::try_from(months).unwrap_or(u32::MAX);
            player.keep(JOKERS, jokers.saturating_add(more).min(jokers.max(most)));
        }
        self.reward_news(id, RewardNews::Today);
    }

    /// Jokers are only spent as a reward is taken, and only if they are enough
    /// for every day that was missed (tibia.com, news 5808).
    /// ASSUMED(15.40): those that are not enough stay.
    fn streak_state(&self, player: &Player) -> StreakState {
        let Some(claimed) = player.data.get(CLAIMED).and_then(Data::whole) else {
            return StreakState::New;
        };
        let missed = self.reward_day().saturating_sub(claimed).saturating_sub(1);
        if missed < 0 {
            return StreakState::Taken;
        }
        let missed = u32::try_from(missed).unwrap_or(u32::MAX);
        if missed > player.count(JOKERS) {
            StreakState::Lost(missed)
        } else {
            StreakState::Runs(missed)
        }
    }

    #[must_use]
    pub fn reward_wall(&self, id: CreatureId) -> Option<RewardWall> {
        let player = self.creature(id)?.player()?;
        let day = u8::try_from(player.count(NEXT)).unwrap_or(0);
        let state = self.streak_state(player);
        Some(RewardWall {
            is_taken: state == StreakState::Taken,
            next_day: self.last_server_save() + DAY,
            day: if usize::from(day) < self.rewards.days.len() {
                day
            } else {
                0
            },
            streak: player.count(STREAK),
            state,
            jokers: player.count(JOKERS),
            tokens: player.reward_tokens(),
            cosmetic_tokens: player.cosmetic_tokens(),
        })
    }

    #[must_use]
    pub fn reward_history(&self, id: CreatureId) -> Vec<RewardTaken> {
        let player = self.creature(id).and_then(Creature::player);
        let Some(Data::List(kept)) = player.and_then(|player| player.data.get(HISTORY)) else {
            return Vec::new();
        };
        let taken = kept.iter().filter_map(|taken| {
            let Data::Map(taken) = taken else { return None };
            let number = |name: &str| u32::try_from(taken.get(name)?.whole()?).ok();
            let Some(Data::Text(text)) = taken.get("description") else {
                return None;
            };
            Some(RewardTaken {
                at: number("timestamp")?,
                text: text.clone(),
                streak: number("daystreak")?,
            })
        });
        taken.take(MOST_HISTORY).collect()
    }

    /// Whether the reward is free for a player: it used a shrine a short time
    /// ago and is still by it. What its client says of that is not trusted.
    fn is_at_reward_shrine(&self, id: CreatureId) -> bool {
        let creature = self.creature(id);
        let shrine = creature.and_then(|it| Some((it.position(), it.player()?.shrine?)));
        shrine.is_some_and(|(at, (shrine, until))| {
            let far = at.x.abs_diff(shrine.x).max(at.y.abs_diff(shrine.y));
            at.z == shrine.z && far <= self.rewards.shrine_distance && self.now < until
        })
    }

    /// Opens the wall, from a shrine if the player used one.
    pub fn open_rewards(&mut self, id: CreatureId, shrine: Option<Position>) {
        if self.rewards.days.is_empty() {
            return;
        }
        if let Some(shrine) = shrine {
            let until = self.now + u64::from(self.rewards.shrine_minutes) * 60_000;
            if let Some(player) = self.rewarded(id) {
                player.shrine = Some((shrine, until));
            }
        }
        let at_shrine = self.is_at_reward_shrine(id);
        self.reward_news(id, RewardNews::Wall { at_shrine });
        self.reward_news(id, RewardNews::Today);
    }

    pub fn open_reward_history(&mut self, id: CreatureId) {
        let news = if self.reward_history(id).is_empty() {
            RewardNews::Refused("You don't have any entries yet.")
        } else {
            RewardNews::History
        };
        self.reward_news(id, news);
    }

    /// Gives the reward of today, once.
    pub fn take_reward(&mut self, id: CreatureId) {
        if let Err(problem) = self.try_reward(id) {
            self.reward_news(id, RewardNews::Refused(problem));
        }
    }

    fn try_reward(&mut self, id: CreatureId) -> Result<(), &'static str> {
        const WRONG: &str = "Something went wrong and we cannot process this request.";
        let wall = self.reward_wall(id).ok_or(WRONG)?;
        if wall.is_taken {
            return Err("You have already collected your daily reward.");
        }
        let is_free = self.is_at_reward_shrine(id);
        if !is_free && wall.tokens == 0 {
            return Err("You do not have enough collection tokens to proceed.");
        }
        let reward = self.rewards.days.get(usize::from(wall.day)).copied();
        let reward = reward.ok_or(WRONG)?;
        // Nothing else is given or taken unless there is room for it.
        self.give_daily_reward(id, reward)?;
        let (today, at) = (self.reward_day(), self.unix_time());
        let days = self.rewards.days.len();
        let number = usize::from(wall.day) + 1;
        let Some(player) = self.rewarded(id) else {
            return Err(WRONG);
        };
        player.data.set(CLAIMED, Some(Data::Whole(today)));
        if !is_free {
            player.keep(REWARD_TOKENS, wall.tokens - 1);
        }
        let next = if number < days { wall.day + 1 } else { 0 };
        player.keep(NEXT, next.into());
        let (streak, spent) = match wall.state {
            StreakState::Runs(jokers) => (wall.streak.saturating_add(1), jokers),
            _ => (1, 0),
        };
        player.keep(STREAK, streak);
        let jokers = wall.jokers.saturating_sub(spent);
        player.keep(JOKERS, jokers);
        let text = format!("Claimed reward no.{number}. Remaining Jokers: {jokers}.");
        let taken = BTreeMap::from([
            ("description".into(), Data::Text(text)),
            ("timestamp".into(), Data::Whole(at.try_into().unwrap_or(0))),
            ("daystreak".into(), Data::Whole(streak.into())),
        ]);
        let mut history = match player.data.get(HISTORY) {
            Some(Data::List(history)) => history.clone(),
            _ => Vec::new(),
        };
        history.insert(0, Data::Map(taken));
        history.truncate(MOST_HISTORY);
        player.data.set(HISTORY, Some(Data::List(history)));
        if let Some(position) = self.creature(id).map(Creature::position) {
            self.show_effect(position, FIREWORK);
        }
        self.triggers.push_back(Trigger::Rewarded {
            id,
            day: number,
            streak,
        });
        self.ask_save(id);
        self.open_rewards(id, None);
        Ok(())
    }

    fn give_daily_reward(&mut self, id: CreatureId, reward: Reward) -> Result<(), &'static str> {
        const NO_ROOM: &str = "Something went wrong and we could not deliver your daily reward.";
        let [free, premium] = reward.amount;
        let amount = if self.is_premium(id) { premium } else { free };
        match reward.kind {
            RewardKind::Item(item) => {
                let given = self.put_in_store_inbox(id, item, amount.into());
                return given.map_err(|_| NO_ROOM);
            }
            RewardKind::PreyWildcards => self.add_prey_cards(id, amount.into()),
            RewardKind::CosmeticTokens => {
                if let Some(player) = self.rewarded(id) {
                    let tokens = player.cosmetic_tokens();
                    player.keep(COSMETIC_TOKENS, tokens.saturating_add(amount.into()));
                }
            }
            RewardKind::Experience { minutes } => self.set_daily_boost(id, amount, minutes),
        }
        Ok(())
    }

    /// Items of rewards that do not exist.
    #[must_use]
    pub fn reward_problems(&self) -> Vec<String> {
        let days = (1..).zip(&self.rewards.days);
        let missing = days.filter_map(|(day, reward)| match reward.kind {
            RewardKind::Item(item) if self.types.get(item).is_none() => {
                Some(format!("day {day}: there is no item {item}"))
            }
            _ => None,
        });
        missing.collect()
    }

    /// A premium account gets stamina and soul back where players rest, each
    /// second, whatever its streak is (tibia.com, news 9067).
    pub(crate) fn recover_at_rest(&mut self, id: CreatureId) {
        /// From where stamina gives more experience, and all of it.
        const BONUS: u16 = 39 * 60;
        const MOST: u16 = 42 * 60;
        let rules = self.rewards.resting;
        if rules.stamina_minutes == 0 || !self.is_premium(id) {
            return;
        }
        let at = self.creature(id).map(Creature::position);
        let rests = at.is_some_and(|at| self.is_resting_area(at));
        let Some(player) = self.rewarded(id).filter(|_| rests) else {
            return;
        };
        let vocation = crate::Vocation::get(player.vocation);
        let (mut stamina, mut soul) = (false, false);
        if player.stamina_minutes < MOST {
            player.rested.stamina += 1;
            let wait = if player.stamina_minutes >= BONUS {
                rules.bonus_stamina_minutes
            } else {
                rules.stamina_minutes
            };
            if u32::from(player.rested.stamina) >= u32::from(wait) * 60 {
                player.rested.stamina = 0;
                player.stamina_minutes += 1;
                stamina = true;
            }
        }
        if rules.soul && player.soul < vocation.max_soul() {
            player.rested.soul += 1;
            if u32::from(player.rested.soul) >= vocation.soul_every() / 1_000 {
                player.rested.soul = 0;
                player.soul += 1;
                soul = true;
            }
        }
        if stamina {
            let text = "One minute of stamina has been refilled.";
            self.tell(id, MessageKind::Failure, text);
        }
        if soul {
            let text = "One soul point has been restored.";
            self.tell(id, MessageKind::Failure, text);
        }
        if stamina || soul {
            self.tell_once(GameEvent::StatsChanged { id });
        }
    }
}
