// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! How the battle pass is kept with its character: in one value, so that
//! points and missions are never of two different moments.

use std::collections::BTreeMap;

use kinetix_core::Data;
use kinetix_data::pass::{Rank, Track};

use super::{BattlePass, PassMission, PastSeason, prizes::Chest};
use crate::{Player, Store};

const NAME: &str = "battle-pass";
/// More than any season has; what is beyond it was not written by this server.
const MOST_MISSIONS: usize = 400;

type Fields = BTreeMap<String, Data>;

fn number<T: TryFrom<i64>>(fields: &Fields, name: &str) -> Option<T> {
    T::try_from(fields.get(name)?.whole()?).ok()
}

fn flag(fields: &Fields, name: &str) -> bool {
    fields.get(name) == Some(&Data::Flag(true))
}

fn read_mission(kept: &Data) -> Option<PassMission> {
    let Data::Map(fields) = kept else { return None };
    let Some(Data::Text(key)) = fields.get("key") else {
        return None;
    };
    let rank = match number::<u8>(fields, "rank")? {
        0 => Rank::Daily,
        1 => Rank::Bronze,
        2 => Rank::Silver,
        3 => Rank::Gold,
        _ => return None,
    };
    Some(PassMission {
        key: key.as_str().into(),
        rank,
        week: number(fields, "week")?,
        current: number(fields, "current")?,
        done: flag(fields, "done"),
    })
}

fn write_mission(mission: &PassMission) -> Data {
    Data::Map(BTreeMap::from([
        ("key".into(), Data::Text(mission.key.to_string())),
        ("rank".into(), Data::Whole(mission.rank as i64)),
        ("week".into(), Data::Whole(mission.week.into())),
        ("current".into(), Data::Whole(mission.current.into())),
        ("done".into(), Data::Flag(mission.done)),
    ]))
}

/// Chests are kept as one number each: two for each level.
fn write_chests(chests: &[Chest]) -> Data {
    let chests = chests.iter().map(|&(level, track)| {
        let premium = i64::from(track == Track::Premium);
        Data::Whole(i64::from(level) * 2 + premium)
    });
    Data::List(chests.collect())
}

fn read_chests(fields: &Fields, name: &str) -> Vec<Chest> {
    let Some(Data::List(chests)) = fields.get(name) else {
        return Vec::new();
    };
    let chests = chests.iter().filter_map(|it| {
        let number = it.whole()?;
        let level = u16::try_from(number / 2).ok()?;
        let track = match number % 2 {
            0 => Track::Free,
            1 => Track::Premium,
            _ => return None,
        };
        Some((level, track))
    });
    chests.collect()
}

fn read_past(kept: &Data) -> Option<PastSeason> {
    let Data::Map(fields) = kept else { return None };
    Some(PastSeason {
        season: number(fields, "season")?,
        points: number(fields, "points")?,
        level: number(fields, "level")?,
        premium: flag(fields, "premium"),
        owed: read_chests(fields, "owed"),
    })
}

fn write_past(past: &PastSeason) -> Data {
    Data::Map(BTreeMap::from([
        ("season".into(), Data::Whole(past.season.into())),
        ("points".into(), Data::Whole(past.points.into())),
        ("level".into(), Data::Whole(past.level.into())),
        ("premium".into(), Data::Flag(past.premium)),
        ("owed".into(), write_chests(&past.owed)),
    ]))
}

impl BattlePass {
    pub(super) fn read(data: &Store) -> Self {
        let Some(Data::Map(fields)) = data.get(NAME) else {
            return Self::default();
        };
        let missions = match fields.get("missions") {
            Some(Data::List(missions)) => missions.as_slice(),
            _ => &[],
        };
        let missions = missions.iter().take(MOST_MISSIONS);
        let past = match fields.get("past") {
            Some(Data::List(past)) => past.as_slice(),
            _ => &[],
        };
        Self {
            season: number(fields, "season").unwrap_or(0),
            day: number(fields, "day"),
            points: number(fields, "points").unwrap_or(0),
            premium: flag(fields, "premium"),
            exchanges: number(fields, "exchanges").unwrap_or(0),
            missions: missions.filter_map(read_mission).collect(),
            taken: read_chests(fields, "taken"),
            saved: number(fields, "saved").unwrap_or(0),
            spent: number(fields, "spent").unwrap_or(0),
            past: past.iter().filter_map(read_past).collect(),
            changed: false,
        }
    }

    fn write(&self) -> Data {
        let missions = self.missions.iter().map(write_mission).collect();
        let mut fields = BTreeMap::from([
            ("season".into(), Data::Whole(self.season.into())),
            ("points".into(), Data::Whole(self.points.into())),
            ("premium".into(), Data::Flag(self.premium)),
            ("exchanges".into(), Data::Whole(self.exchanges.into())),
            ("missions".into(), Data::List(missions)),
            ("taken".into(), write_chests(&self.taken)),
            ("saved".into(), Data::Whole(self.saved.into())),
            ("spent".into(), Data::Whole(self.spent.into())),
            (
                "past".into(),
                Data::List(self.past.iter().map(write_past).collect()),
            ),
        ]);
        if let Some(day) = self.day {
            fields.insert("day".into(), Data::Whole(day.into()));
        }
        Data::Map(fields)
    }
}

impl Player {
    /// Puts what changed in the battle pass with what is saved.
    pub fn keep_pass(&mut self) {
        if std::mem::take(&mut self.pass.changed) {
            self.data.set(NAME, Some(self.pass.write()));
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn pass() -> BattlePass {
        let mission = |key: &str, rank, week, done| PassMission {
            key: key.into(),
            rank,
            week,
            current: 7,
            done,
        };
        BattlePass {
            season: 3,
            day: Some(12),
            points: u32::MAX,
            premium: true,
            exchanges: 2,
            missions: vec![
                mission("one", Rank::Gold, 2, true),
                mission("two", Rank::Daily, 0, false),
            ],
            taken: vec![(1, Track::Premium), (60, Track::Free)],
            saved: 900,
            spent: 250,
            past: vec![PastSeason {
                season: 2,
                points: 6_100,
                level: 60,
                premium: true,
                owed: vec![(60, Track::Premium)],
            }],
            changed: true,
        }
    }

    #[test]
    fn what_is_kept_comes_back() {
        let mut player = Player {
            pass: pass(),
            ..Player::default()
        };
        player.keep_pass();
        assert_eq!(BattlePass::read(&player.data), player.pass);
        // Nothing changed since, so there is nothing to write.
        player.data.take_changes();
        player.keep_pass();
        assert!(!player.data.has_changes());
    }

    #[test]
    fn the_longest_season_fits() {
        let mut pass = pass();
        pass.taken = vec![pass.taken[0]; 400];
        pass.past = vec![pass.past[0].clone(); 100];
        pass.missions[0].key = "x".repeat(40).into();
        pass.missions = vec![pass.missions[0].clone(); MOST_MISSIONS];
        assert!(pass.write().size() < Data::LARGEST);
    }

    #[test]
    fn odd_values_are_left_out() {
        let odd = |fields: Vec<(&str, Data)>| {
            let fields = fields.into_iter().map(|(name, it)| (name.to_owned(), it));
            Data::Map(fields.collect())
        };
        let mut data = Store::default();
        data.set(NAME, Some(Data::Text("no".into())));
        assert_eq!(BattlePass::read(&data), BattlePass::default());
        let mission = odd(vec![
            ("key", Data::Text("one".into())),
            ("rank", Data::Whole(9)),
        ]);
        let fields = vec![
            ("points", Data::Whole(-5)),
            ("season", Data::Whole(1 << 40)),
            ("missions", Data::List(vec![mission, Data::Whole(1)])),
        ];
        data.set(NAME, Some(odd(fields)));
        assert_eq!(BattlePass::read(&data), BattlePass::default());
    }
}
