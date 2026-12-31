// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The battle pass: what is the same in every season, and the seasons, each
//! one from a file of its own.

mod prize;

use std::sync::Arc;

use kinetix_core::Day;
use serde::Deserialize;

use crate::catalog::Ware;

pub use prize::{Exercise, Gift, Prize, ShopWare, Track};

const DAYS_OF_WEEK: u32 = 7;
/// More than anyone could do, and far from what a number holds.
const MOST_POINTS: u32 = 1_000_000;

/// Every season there was or will be.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct PassBook {
    pub enabled: bool,
    /// By their numbers.
    pub seasons: Vec<Arc<PassRules>>,
}

/// A season, with all that is true while it goes on.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct PassRules {
    pub season: u16,
    pub name: Box<str>,
    /// Without it there is no season.
    pub first_day: Option<Day>,
    pub weeks: u8,
    pub levels: u16,
    pub level_points: u32,
    /// Points and how many there are, by rank.
    ranks: [RankRules; 4],
    /// How many daily ones more the premium pass gives.
    pub premium_daily: u8,
    /// Gold for each level, for each exchange of a day.
    pub exchange_prices: Vec<u32>,
    pub missions: Vec<MissionKind>,
    /// By level, the free one first.
    pub prizes: Vec<Prize>,
    /// For who already has the outfit or the mount that a chest has.
    pub instead: Option<Exercise>,
    /// What points beyond the road buy.
    pub shop: Vec<ShopWare>,
    /// For how many weeks before its end levels are sold.
    pub level_weeks: u8,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Rank {
    Daily,
    Bronze,
    Silver,
    Gold,
}

impl Rank {
    /// Those that each week brings.
    pub const WEEKLY: [Self; 3] = [Self::Bronze, Self::Silver, Self::Gold];
    const ALL: [Self; 4] = [Self::Daily, Self::Bronze, Self::Silver, Self::Gold];

    #[must_use]
    pub fn name(self) -> &'static str {
        match self {
            Self::Daily => "daily",
            Self::Bronze => "bronze",
            Self::Silver => "silver",
            Self::Gold => "gold",
        }
    }
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RankRules {
    pub points: u32,
    pub count: u8,
}

/// A mission that may be drawn for a character.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MissionKind {
    pub rank: Rank,
    /// How it is kept with who has it.
    pub key: Box<str>,
    pub name: Box<str>,
    pub goal: Goal,
    pub amount: u32,
    /// Only for who has at least this level.
    pub level: u32,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Goal {
    Kill(Game),
    KillBoss,
    FinishBounty,
    FinishWeeklyTask,
    /// Charges of exercise weapons.
    Train,
}

/// The creatures that count.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Game {
    Any,
    /// Influenced by the forge, or fiendish.
    Influenced,
    /// A class of the bestiary.
    Class(Box<str>),
    Named(Vec<Box<str>>),
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawBook {
    enabled: bool,
    daily: RankRules,
    bronze: RankRules,
    silver: RankRules,
    gold: RankRules,
    premium_daily: RawCount,
    exchange: RawExchange,
    #[serde(default)]
    exercise: prize::Exercises,
    already_owned: Option<RawInstead>,
    #[serde(default)]
    level_sale: RawSale,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawSeason {
    number: u16,
    name: Box<str>,
    first_day: Option<Day>,
    weeks: u8,
    levels: u16,
    level_points: u32,
    #[serde(default)]
    mission: Vec<RawMission>,
    #[serde(default)]
    prize: Vec<prize::RawPrize>,
    #[serde(default)]
    shop: Vec<prize::RawWare>,
}

#[derive(Default, Deserialize)]
#[serde(deny_unknown_fields)]
struct RawSale {
    last_weeks: u8,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawCount {
    count: u8,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawInstead {
    /// By the name of its size.
    exercise: Box<str>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawExchange {
    prices: Vec<u32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawMission {
    rank: Rank,
    key: Box<str>,
    name: Box<str>,
    goal: RawGoal,
    class: Option<Box<str>>,
    creatures: Option<Vec<Box<str>>>,
    amount: u32,
    #[serde(default)]
    level: u32,
}

#[derive(Clone, Copy, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "kebab-case")]
enum RawGoal {
    Kill,
    KillInfluenced,
    KillBoss,
    FinishBounty,
    FinishWeeklyTask,
    Train,
}

impl RawMission {
    fn read(self) -> Result<MissionKind, &'static str> {
        const LONGEST_KEY: usize = 40;
        if self.key.is_empty() || self.key.len() > LONGEST_KEY {
            return Err("a key has from 1 to 40 letters");
        }
        if self.amount == 0 {
            return Err("amount has to be at least 1");
        }
        let game = match (self.class, self.creatures) {
            (None, None) => Game::Any,
            (Some(class), None) => Game::Class(class),
            (None, Some(names)) if !names.is_empty() => Game::Named(names),
            _ => return Err("it has a class or creatures, not both nor an empty list"),
        };
        if self.goal != RawGoal::Kill && game != Game::Any {
            return Err("class and creatures are only for the goal \"kill\"");
        }
        let goal = match self.goal {
            RawGoal::Kill => Goal::Kill(game),
            RawGoal::KillInfluenced => Goal::Kill(Game::Influenced),
            RawGoal::KillBoss => Goal::KillBoss,
            RawGoal::FinishBounty => Goal::FinishBounty,
            RawGoal::FinishWeeklyTask => Goal::FinishWeeklyTask,
            RawGoal::Train => Goal::Train,
        };
        Ok(MissionKind {
            rank: self.rank,
            key: self.key,
            name: self.name,
            goal,
            amount: self.amount,
            level: self.level,
        })
    }
}

impl PassBook {
    /// Reads the main file, and each season with the name of its file.
    ///
    /// # Errors
    /// Fails with what is wrong, and in which file.
    pub fn read(main: &str, seasons: &[(String, String)]) -> Result<Self, String> {
        let main: RawBook = toml::from_str(main).map_err(|error| error.to_string())?;
        let mut read: Vec<(&str, Arc<PassRules>)> = Vec::new();
        for (file, text) in seasons {
            let season = PassRules::read(&main, text);
            let season = season.map_err(|reason| format!("{file}: {reason}"))?;
            for (other, known) in &read {
                if known.season == season.season {
                    let number = season.season;
                    return Err(format!("{file}: {other} already is the season {number}"));
                }
                if known.meets(&season) {
                    return Err(format!("{file}: its days are also of {other}"));
                }
            }
            read.push((file, Arc::new(season)));
        }
        let mut seasons: Vec<_> = read.into_iter().map(|(_, season)| season).collect();
        seasons.sort_by_key(|it| it.season);
        Ok(Self {
            enabled: main.enabled,
            seasons,
        })
    }

    /// The season that goes on at a date, and which day of it that is.
    #[must_use]
    pub fn season_at(&self, today: Day) -> Option<(u32, &Arc<PassRules>)> {
        let mut seasons = self.seasons.iter().filter(|_| self.enabled);
        seasons.find_map(|season| Some((season.day_at(today)?, season)))
    }

    /// A season by its number, whether it goes on or not.
    #[must_use]
    pub fn season(&self, number: u16) -> Option<&Arc<PassRules>> {
        self.seasons.iter().find(|it| it.season == number)
    }

    /// The next season to begin after a date.
    #[must_use]
    pub fn next_after(&self, today: Day) -> Option<&Arc<PassRules>> {
        let seasons = self.seasons.iter().filter(|_| self.enabled);
        let next = seasons.filter(|it| it.first_day.is_some_and(|first| first > today));
        next.min_by_key(|it| it.first_day)
    }
}

impl PassRules {
    fn read(main: &RawBook, text: &str) -> Result<Self, String> {
        let raw: RawSeason = toml::from_str(text).map_err(|error| error.to_string())?;
        if raw.number == 0 {
            return Err("the number of a season begins with 1".into());
        }
        if !(1..=52).contains(&raw.weeks) {
            return Err("weeks goes from 1 to 52".into());
        }
        if raw.levels == 0 || raw.level_points == 0 {
            return Err("levels and level_points need at least 1".into());
        }
        let missions = raw.mission.into_iter().map(|mission| {
            let key = mission.key.clone();
            let read = mission.read();
            read.map_err(|reason| format!("mission {key:?}: {reason}"))
        });
        let instead = main.already_owned.as_ref();
        let instead = instead.map(|it| prize::exercise(&main.exercise, &it.exercise));
        let rules = Self {
            season: raw.number,
            name: raw.name,
            first_day: raw.first_day,
            weeks: raw.weeks,
            levels: raw.levels,
            level_points: raw.level_points,
            ranks: [main.daily, main.bronze, main.silver, main.gold],
            premium_daily: main.premium_daily.count,
            exchange_prices: main.exchange.prices.clone(),
            missions: missions.collect::<Result<_, _>>()?,
            prizes: prize::read(raw.prize, raw.levels, &main.exercise)?,
            instead: instead.transpose()?,
            shop: prize::read_shop(raw.shop, raw.number, &main.exercise)?,
            level_weeks: main.level_sale.last_weeks,
        };
        rules.check()?;
        Ok(rules)
    }

    /// The day after its last one.
    #[must_use]
    pub fn end(&self) -> Option<Day> {
        let days = i32::from(self.weeks) * 7;
        Some(self.first_day?.plus(days))
    }

    /// Whether some day is of both.
    fn meets(&self, other: &Self) -> bool {
        let days = |it: &Self| Some((it.first_day?, it.end()?));
        let both = days(self).zip(days(other));
        both.is_some_and(|((first, end), (since, until))| first < until && since < end)
    }

    fn check(&self) -> Result<(), String> {
        let mut keys: Vec<_> = self.missions.iter().map(|it| &it.key).collect();
        keys.sort_unstable();
        if let Some([key, _]) = keys.array_windows().find(|[one, next]| one == next) {
            return Err(format!("mission {key:?} is there more than once"));
        }
        let is_look =
            |it: &Prize| matches!(it.gift, Gift::Ware(Ware::Outfit { .. } | Ware::Mount(_), _));
        if self.instead.is_none() && self.prizes.iter().any(is_look) {
            return Err("a prize is an outfit or a mount, and [already_owned] is missing".into());
        }
        for rank in Rank::ALL {
            let (name, of_rank) = (rank.name(), self.of(rank));
            if of_rank.points > MOST_POINTS {
                return Err(format!("{name}: points goes up to {MOST_POINTS}"));
            }
            let count = match rank {
                Rank::Daily => usize::from(of_rank.count) + usize::from(self.premium_daily),
                _ => usize::from(of_rank.count),
            };
            let open = self.missions.iter();
            let open = open.filter(|it| it.rank == rank && it.level == 0).count();
            // One more, for an exchange.
            if count > 0 && open <= count {
                let least = count + 1;
                return Err(format!(
                    "{name}: there must be at least {least} missions without level, and there are {open}"
                ));
            }
        }
        Ok(())
    }

    #[must_use]
    pub fn of(&self, rank: Rank) -> RankRules {
        let [daily, bronze, silver, gold] = self.ranks;
        match rank {
            Rank::Daily => daily,
            Rank::Bronze => bronze,
            Rank::Silver => silver,
            Rank::Gold => gold,
        }
    }

    #[must_use]
    pub fn mission(&self, key: &str) -> Option<&MissionKind> {
        self.missions.iter().find(|it| &*it.key == key)
    }

    #[must_use]
    pub fn prize(&self, level: u16, track: Track) -> Option<&Prize> {
        let mut prizes = self.prizes.iter();
        prizes.find(|it| it.level == level && it.track == track)
    }

    /// The level that so many points reach.
    #[must_use]
    pub fn level_at(&self, points: u32) -> u16 {
        let level = points.checked_div(self.level_points).unwrap_or(0);
        u16::try_from(level).unwrap_or(u16::MAX).min(self.levels)
    }

    /// The points of the whole road; those beyond it are for the shop.
    #[must_use]
    pub fn road_points(&self) -> u32 {
        self.level_points.saturating_mul(self.levels.into())
    }

    /// The day of the season from which levels are sold, if they ever are.
    #[must_use]
    pub fn first_level_day(&self) -> Option<u32> {
        let weeks = self.weeks.saturating_sub(self.level_weeks);
        (self.level_weeks > 0).then(|| u32::from(weeks) * DAYS_OF_WEEK)
    }

    /// The day of the season that a date is, from 0, while it goes on.
    #[must_use]
    pub fn day_at(&self, today: Day) -> Option<u32> {
        let since = u32::try_from(today.days_since(self.first_day?)).ok()?;
        (since < u32::from(self.weeks) * DAYS_OF_WEEK).then_some(since)
    }

    /// The week of a day of the season, from 1.
    #[must_use]
    pub fn week_of(day: u32) -> u8 {
        u8::try_from(day / DAYS_OF_WEEK + 1).unwrap_or(u8::MAX)
    }
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const MAIN: &str = include_str!("../../../data/systems/battle-pass/battle-pass.toml");
    const FIRST: &str =
        include_str!("../../../data/systems/battle-pass/seasons/01-the-dragon-road.toml");

    fn book(seasons: &[&str]) -> Result<PassBook, String> {
        let seasons: Vec<_> = (1..)
            .zip(seasons)
            .map(|(number, text)| (format!("{number}.toml"), (*text).to_owned()))
            .collect();
        PassBook::read(MAIN, &seasons)
    }

    /// The first season as another one, from another day.
    fn season(number: u16, first_day: &str) -> String {
        FIRST
            .replace("number = 1", &format!("number = {number}"))
            .replace(
                "# first_day = \"2027-02-01\"",
                &format!("first_day = \"{first_day}\""),
            )
    }

    #[test]
    fn the_first_season_can_be_finished() {
        let book = book(&[FIRST]).unwrap();
        // It stays closed until there are prizes.
        assert!(!book.enabled);
        let rules = &book.seasons[0];
        assert_eq!(rules.first_day, None);
        let week: u32 = Rank::WEEKLY
            .map(|rank| rules.of(rank).points * u32::from(rules.of(rank).count))
            .iter()
            .sum();
        assert_eq!(week, 900);
        let road = u32::from(rules.levels) * rules.level_points;
        assert_eq!(road, 6_000);
        // The missions of the weeks are enough, without any of the days.
        assert!(week * u32::from(rules.weeks) >= road);
        assert_eq!([99, 100, u32::MAX].map(|it| rules.level_at(it)), [0, 1, 60]);
    }

    #[test]
    fn each_season_has_its_days() {
        let (one, two) = (season(1, "2027-02-01"), season(2, "2027-05-01"));
        let mut book = book(&[
            &two,
            &one,
            &season(3, "2027-02-01").replace("first", "# first"),
        ])
        .unwrap();
        let day = |text| Day::read(text).unwrap();
        assert!(book.season_at(day("2027-02-01")).is_none(), "it is off");
        assert!(book.next_after(day("2027-01-01")).is_none());
        book.enabled = true;
        let at = |text| book.season_at(day(text)).map(|(day, it)| (it.season, day));
        assert_eq!(at("2027-01-31"), None);
        assert_eq!(at("2027-02-01"), Some((1, 0)));
        assert_eq!(at("2027-03-28"), Some((1, 55)));
        assert_eq!(at("2027-03-29"), None);
        assert_eq!(at("2027-05-08"), Some((2, 7)));
        let next = |text| book.next_after(day(text)).map(|it| it.season);
        assert_eq!(next("2027-01-01"), Some(1));
        assert_eq!(next("2027-02-01"), Some(2));
        assert_eq!(next("2027-05-01"), None);
        assert_eq!([0, 6, 7, 55].map(PassRules::week_of), [1, 1, 2, 8]);
    }

    #[test]
    fn two_seasons_are_never_at_once() {
        let one = season(1, "2027-02-01");
        let told = book(&[&one, &season(2, "2027-03-28")]).unwrap_err();
        assert_eq!(told, "2.toml: its days are also of 1.toml");
        assert!(book(&[&one, &season(2, "2027-03-29")]).is_ok());
        assert!(book(&[&season(2, "2027-01-01"), &one]).is_err());
        let told = book(&[&one, &season(1, "2028-02-01")]).unwrap_err();
        assert_eq!(told, "2.toml: 1.toml already is the season 1");
    }

    #[test]
    fn the_first_season_has_its_prizes() {
        let book = book(&[FIRST]).unwrap();
        let rules = &book.seasons[0];
        let levels = |track| {
            let prizes = rules.prizes.iter().filter(move |it| it.track == track);
            prizes.map(|it| it.level).collect::<Vec<_>>()
        };
        assert_eq!(levels(Track::Premium), (1..=60).collect::<Vec<_>>());
        assert_eq!(levels(Track::Free), (2..=60).step_by(2).collect::<Vec<_>>());
        let last = rules.prize(60, Track::Premium).unwrap();
        assert!(matches!(last.gift, Gift::Ware(Ware::Outfit { .. }, 1)));
        assert!(rules.prize(61, Track::Premium).is_none());
        assert_eq!(rules.instead.unwrap().charges, 1_800);
    }

    #[test]
    fn the_shop_brings_back_earlier_prizes() {
        let first = book(&[FIRST]).unwrap().seasons.remove(0);
        assert_eq!(first.shop.len(), 6);
        assert!(first.shop.iter().all(|it| it.from_season.is_none()));
        assert_eq!(first.road_points(), 6_000);
        // The last two of eight weeks.
        assert_eq!(first.first_level_day(), Some(42));
        let back = "\n[[shop]]\nprice = 900\nfrom_season = 1\ngives = { mount = 111 }\n";
        let second = season(2, "2027-05-03") + back;
        let second = book(&[&second]).unwrap().seasons.remove(0);
        assert_eq!(second.shop.last().unwrap().from_season, Some(1));
        // The first one has none before it.
        let odd = format!("{FIRST}{back}");
        assert!(book(&[&odd]).unwrap_err().contains("earlier season"));
    }

    #[test]
    fn mistakes_are_told_with_their_file() {
        let wrong = |from: &str, to: &str| {
            let [main, first] = [MAIN, FIRST].map(|it| it.replacen(from, to, 1));
            assert!([MAIN, FIRST].iter().any(|it| it.contains(from)), "{from}");
            PassBook::read(&main, &[("1.toml".into(), first)]).unwrap_err()
        };
        let season = |from, to, told: &str| {
            let reason = wrong(from, to);
            assert!(
                reason.starts_with("1.toml: ") && reason.contains(told),
                "{reason}"
            );
        };
        season("weeks = 8", "weeks = 0", "weeks");
        season("level_points = 100", "level_points = 0", "level_points");
        season("number = 1", "number = 0", "number");
        season("\"silver-lords\"", "\"gold-hunt\"", "more than once");
        season("points = 300\ncount = 1", "points = 300\ncount = 5", "gold");
        season(
            "class = \"dragon\"",
            "class = \"a\"\ncreatures = [\"Rat\"]",
            "not both",
        );
        season("amount = 100", "amount = 0", "daily-hunt");
        season("amount = 500", "amount = -5", "line");
        season("goal = \"train\"", "goal = \"rest\"", "rest");
        season(
            "goal = \"kill-boss\"",
            "goal = \"kill-boss\"\nclass = \"x\"",
            "only for",
        );
        season("level = 60\nfree", "level = 61\nfree", "goes from 1 to 60");
        season("level = 60\nfree", "level = 59\nfree", "more than once");
        season("exercise = \"regular\" }", "exercise = \"huge\" }", "huge");
        season("prey_wildcards = 1", "prey_wildcards = 0", "nothing");
        season("addons = 3", "addons = 4", "addons");
        season(
            "[already_owned]\nexercise = \"durable\"",
            "",
            "already_owned",
        );
        assert!(wrong("enabled = false", "enable = false").contains("enable"));
    }
}
