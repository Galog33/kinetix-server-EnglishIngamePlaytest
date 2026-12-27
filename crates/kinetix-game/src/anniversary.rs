// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Anniversary Calendar: a reward for each day of the month, once, and a
//! mount for who took enough of them.

use std::{collections::BTreeMap, sync::Arc};

use kinetix_core::{Data, Day};
use kinetix_data::calendar::{Gift, GiftKind};

use crate::{
    Ailment, Creature, CreatureId, Favor, GameEvent, MessageKind, Player, TaskFund, TierPower,
    World, boost::FAVOR_SECONDS, storefront::COSMETIC_TOKENS,
};

/// The days whose rewards were taken, from zero.
const CLAIMED: &str = "anniversary-calendar.claimed";
/// Of which calendar they are: another year begins again.
const FIRST: &str = "anniversary-calendar.first-day";
const CHOSEN: &str = "anniversary-calendar.mount-chosen";

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum DayState {
    Claimed,
    Missed,
    /// For so many seconds more.
    Available(u32),
    /// Until so many seconds have passed.
    Locked(u32),
}

/// What the window shows of a day, besides its gifts.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CalendarDay {
    pub state: DayState,
    pub is_today: bool,
    /// Whether taking it ends a favor that still lasts.
    pub replaces: bool,
}

/// How far a player is from its mount.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MountState {
    /// It took so many rewards, which are not enough.
    Claims(u8),
    /// It is too early to choose.
    Waits,
    Ready,
    Chosen,
    Over,
}

fn favor_of(kind: GiftKind) -> Option<Favor> {
    Some(match kind {
        GiftKind::Loot => Favor::Loot,
        GiftKind::BountyExperience => Favor::Bounty,
        GiftKind::WeaponExperience => Favor::Mastery,
        GiftKind::Bestiary => Favor::Bestiary,
        GiftKind::Onslaught => Favor::Tier(TierPower::Onslaught),
        GiftKind::Ruse => Favor::Tier(TierPower::Ruse),
        GiftKind::Momentum => Favor::Tier(TierPower::Momentum),
        GiftKind::Transcendence => Favor::Tier(TierPower::Transcendence),
        GiftKind::Amplification => Favor::Tier(TierPower::Amplification),
        _ => return None,
    })
}

fn name_of(day: Day) -> String {
    format!("{:04}-{:02}-{:02}", day.year, day.month, day.day)
}

impl Player {
    /// Whether what is kept belongs to the calendar that begins on a day.
    fn follows_calendar(&self, first: Day) -> bool {
        match self.data.get(FIRST) {
            Some(Data::Text(known)) => *known == name_of(first),
            _ => true,
        }
    }

    fn calendar_claims(&self, first: Day) -> Vec<usize> {
        let claimed = self.data.get(CLAIMED);
        match claimed.filter(|_| self.follows_calendar(first)) {
            Some(Data::Map(claimed)) => claimed.keys().filter_map(|it| it.parse().ok()).collect(),
            _ => Vec::new(),
        }
    }

    fn has_favor(&self) -> bool {
        self.kept(FAVOR_SECONDS) > 0.0
    }

    fn end_favors(&mut self) {
        for favor in Favor::ALL {
            self.data.set(favor.key(), None);
        }
        self.data.set(FAVOR_SECONDS, None);
    }
}

impl World {
    /// From the first day until the last mounts are chosen.
    #[must_use]
    pub fn calendar_is_on(&self) -> bool {
        let now = self.unix_time();
        !self.calendar.days.is_empty()
            && self.save_of(self.calendar.first) <= now
            && now < self.save_of(self.calendar.until)
    }

    fn owner_of_calendar(&self, id: CreatureId) -> Option<&Player> {
        self.creature(id)?.player()
    }

    fn claims_of(&self, id: CreatureId) -> Vec<usize> {
        let player = self.owner_of_calendar(id);
        player.map_or_else(Vec::new, |it| it.calendar_claims(self.calendar.first))
    }

    /// The days of the calendar as a player sees them.
    #[must_use]
    pub fn calendar_days(&self, id: CreatureId) -> Vec<CalendarDay> {
        let Some(player) = self.owner_of_calendar(id) else {
            return Vec::new();
        };
        let (now, rules) = (self.unix_time(), &self.calendar);
        let (claimed, has_favor) = (self.claims_of(id), player.has_favor());
        let end = self.save_of(rules.until);
        let save = |days: usize| self.save_of(rules.first.plus(i32::try_from(days).unwrap_or(0)));
        let left = |until: u64| u32::try_from(until.saturating_sub(now)).unwrap_or(u32::MAX);
        let days = rules.days.iter().enumerate().map(|(index, gifts)| {
            let (from, next) = (save(index), save(index + 1));
            let until = save(index + usize::from(rules.claim_days)).min(end);
            let state = if claimed.contains(&index) {
                DayState::Claimed
            } else if now < from {
                DayState::Locked(left(from))
            } else if now < until {
                DayState::Available(left(until))
            } else {
                DayState::Missed
            };
            let lasts = gifts.iter().any(|gift| gift.kind.lasts());
            CalendarDay {
                state,
                is_today: (from..next).contains(&now),
                replaces: has_favor && lasts && matches!(state, DayState::Available(_)),
            }
        });
        days.collect()
    }

    /// What the rewards taken add to the experience of a player, in a hundred.
    #[must_use]
    pub fn calendar_experience(&self, id: CreatureId) -> u8 {
        if !self.calendar_is_on() {
            return 0;
        }
        let claims = u8::try_from(self.claims_of(id).len()).unwrap_or(u8::MAX);
        let more = claims.saturating_mul(self.calendar.experience);
        more.min(self.calendar.most_experience)
    }

    /// Sees again what the calendar adds to the experience.
    pub(crate) fn renew_calendar(&mut self, id: CreatureId) {
        let percent = self.calendar_experience(id).into();
        if self
            .owner_of_calendar(id)
            .is_some_and(|it| it.calendar_percent != percent)
        {
            self.set_calendar_boost(id, percent);
        }
    }

    /// Opens the window for who comes in, while there is something to take.
    pub fn greet_with_calendar(&mut self, id: CreatureId) {
        if self.calendar.days.is_empty() {
            return;
        }
        self.renew_calendar(id);
        let days = self.calendar_days(id);
        let mut states = days.iter().map(|day| day.state);
        if states.any(|state| matches!(state, DayState::Available(_))) {
            self.open_calendar(id);
        }
    }

    pub fn open_calendar(&mut self, id: CreatureId) {
        if !self.calendar.days.is_empty() {
            self.emit(GameEvent::CalendarShown { id });
        }
    }

    /// Takes the reward of a day, from zero.
    pub fn take_calendar_reward(&mut self, id: CreatureId, day: u8) {
        if self.calendar.days.is_empty() {
            return;
        }
        if let Err(problem) = self.try_calendar_reward(id, day.into()) {
            self.tell(id, MessageKind::Failure, problem);
        }
        self.open_calendar(id);
    }

    fn try_calendar_reward(&mut self, id: CreatureId, day: usize) -> Result<(), &'static str> {
        const NOT_NOW: &str = "This reward cannot be claimed now.";
        const NO_ROOM: &str = "Something went wrong and we could not deliver your reward.";
        let state = self.calendar_days(id).get(day).map(|it| it.state);
        if !matches!(state, Some(DayState::Available(_))) {
            return Err(NOT_NOW);
        }
        let rules = Arc::clone(&self.calendar);
        let gifts = rules.days.get(day).ok_or(NOT_NOW)?;
        // Only this may fail, so nothing else is given before it.
        for gift in gifts.iter().filter(|it| it.kind == GiftKind::Presents) {
            let count = u16::try_from(gift.amount).map_err(|_| NO_ROOM)?;
            let given = self.put_in_store_inbox(id, rules.present, count);
            given.map_err(|_| NO_ROOM)?;
        }
        for &gift in gifts {
            self.give_gift(id, gift);
        }
        let lasting: Vec<_> = gifts
            .iter()
            .filter_map(|gift| Some((favor_of(gift.kind)?, gift.amount)))
            .collect();
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return Err(NOT_NOW);
        };
        if !lasting.is_empty() {
            // ASSUMED(15.40): the new ones take the place of those before, as
            // the client asks before claiming.
            player.end_favors();
            for (favor, tenths) in lasting {
                let percent = Data::Real(f64::from(tenths) / 10.0);
                player.data.set(favor.key(), Some(percent));
            }
            player.keep(FAVOR_SECONDS, u32::from(rules.favor_minutes) * 60);
        }
        if !player.follows_calendar(rules.first) {
            player.data.set(CLAIMED, None);
            player.data.set(CHOSEN, None);
        }
        let mut claimed = match player.data.get(CLAIMED) {
            Some(Data::Map(claimed)) => claimed.clone(),
            _ => BTreeMap::new(),
        };
        claimed.insert(day.to_string(), Data::Flag(true));
        let claims = claimed.len();
        player.data.set(CLAIMED, Some(Data::Map(claimed)));
        let first = Data::Text(name_of(rules.first));
        player.data.set(FIRST, Some(first));
        self.renew_calendar(id);
        let mount = rules.mount.as_ref();
        if mount.is_some_and(|mount| claims == usize::from(mount.claims)) {
            let text = "You are now eligible for the Anniversary Mount.";
            self.tell(id, MessageKind::Event, text);
        }
        self.ask_save(id);
        Ok(())
    }

    fn give_gift(&mut self, id: CreatureId, gift: Gift) {
        match gift.kind {
            GiftKind::BountyPoints => {
                self.change_task_fund(id, TaskFund::Bounty, gift.amount.into());
            }
            GiftKind::HuntingPoints => self.give_task_points(id, gift.amount.into(), false),
            GiftKind::PreyWildcards => self.add_prey_cards(id, gift.amount),
            GiftKind::CosmeticTokens => {
                if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
                    let tokens = player.cosmetic_tokens();
                    player.keep(COSMETIC_TOKENS, tokens.saturating_add(gift.amount));
                }
            }
            // The first went before, and the others last for some time.
            _ => {}
        }
    }

    #[must_use]
    pub fn calendar_mount(&self, id: CreatureId) -> Option<MountState> {
        let mount = self.calendar.mount.as_ref()?;
        let player = self.owner_of_calendar(id)?;
        let first = self.calendar.first;
        if player.follows_calendar(first) && player.data.get(CHOSEN).is_some() {
            return Some(MountState::Chosen);
        }
        if !self.calendar_is_on() {
            return Some(MountState::Over);
        }
        let claims = u8::try_from(self.claims_of(id).len()).unwrap_or(u8::MAX);
        Some(if claims < mount.claims {
            MountState::Claims(claims)
        } else if self.unix_time() < self.save_of(mount.from) {
            MountState::Waits
        } else {
            MountState::Ready
        })
    }

    /// When the mounts may be chosen, in Unix time: from and until.
    #[must_use]
    pub fn mount_days(&self) -> Option<(u64, u64)> {
        let mount = self.calendar.mount.as_ref()?;
        Some((self.save_of(mount.from), self.save_of(self.calendar.until)))
    }

    /// Gives the mount a player chose, once. False if it cannot have it.
    pub fn choose_calendar_mount(&mut self, id: CreatureId, kind: &str, color: &str) -> bool {
        if self.calendar_mount(id) != Some(MountState::Ready) {
            return false;
        }
        let rules = Arc::clone(&self.calendar);
        let kinds = rules.mount.iter().flat_map(|mount| &mount.kinds);
        let Some(kind) = kinds.into_iter().find(|it| it.name == kind) else {
            return false;
        };
        let Some(&number) = kind.colors.get(color) else {
            return false;
        };
        if !self.give_mount(id, number) {
            return false;
        }
        if let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) {
            player.data.set(CHOSEN, Some(Data::Whole(number.into())));
        }
        let mut known = self.achievements.values();
        let achievement = known.find(|it| *it.name == *kind.achievement);
        if let Some(achievement) = achievement.map(|it| it.id) {
            self.achieve(id, achievement);
        }
        self.ask_save(id);
        true
    }

    /// The time of a favor passes in fights only. Each second.
    pub(crate) fn wear_favors(&mut self, id: CreatureId) {
        let has = self.owner_of_calendar(id).is_some_and(Player::has_favor);
        if !has || !self.has_condition(id, Ailment::InFight) {
            return;
        }
        let Some(player) = self.creatures.get_mut(id).and_then(Creature::player_mut) else {
            return;
        };
        let seconds = player.count(FAVOR_SECONDS);
        if seconds > 1 {
            player.keep(FAVOR_SECONDS, seconds - 1);
            return;
        }
        player.end_favors();
        let text = "Your Anniversary Calendar bonus has ended.";
        self.tell(id, MessageKind::Event, text);
    }

    /// Items, mounts and achievements of the calendar that do not exist.
    #[must_use]
    pub fn calendar_problems(&self) -> Vec<String> {
        let mut problems = Vec::new();
        let mut gifts = self.calendar.days.iter().flatten();
        let present = self.calendar.present;
        if gifts.any(|it| it.kind == GiftKind::Presents) && self.types.get(present).is_none() {
            problems.push(format!("there is no item {present}"));
        }
        let mounts = self.calendar.mount.iter().flat_map(|mount| &mount.kinds);
        for (kind, number) in mounts.flat_map(|it| it.colors.values().map(move |to| (it, to))) {
            if !self.wardrobe.mounts.iter().any(|it| it.number == *number) {
                problems.push(format!("{}: there is no mount {number}", kind.name));
            }
        }
        problems
    }
}
