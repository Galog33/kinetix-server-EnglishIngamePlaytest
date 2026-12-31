// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year: when each one lasts and what it changes.

use kinetix_core::{Day, Moment};
use serde::{Deserialize, Serialize};

/// What an event changes, in hundredths of the usual.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Changes {
    pub experience: u16,
    pub skill: u16,
    pub loot: u16,
    /// Of what bosses that reward each fighter give.
    pub boss_loot: u16,
    pub births: u16,
    pub boss_wait: u16,
    /// Points, in a hundred, that add to the chance of a fusion.
    pub forge: i16,
    pub double_bestiary: bool,
    pub double_bosstiary: bool,
    pub fast_exercise: bool,
}

impl Default for Changes {
    fn default() -> Self {
        Self {
            experience: 100,
            skill: 100,
            loot: 100,
            boss_loot: 100,
            births: 100,
            boss_wait: 100,
            forge: 0,
            double_bestiary: false,
            double_bosstiary: false,
            fast_exercise: false,
        }
    }
}

impl Changes {
    /// All of them at once. Different changes to the same thing go together,
    /// and the same one counts once.
    #[must_use]
    pub fn together(all: &[Self]) -> Self {
        let rate = |of: fn(&Self) -> u16| {
            let mut seen = Vec::new();
            for rate in all.iter().map(of) {
                if !seen.contains(&rate) {
                    seen.push(rate);
                }
            }
            let start = 100_u32;
            let all = seen.iter().fold(start, |total, &rate| {
                (total.saturating_mul(rate.into()) / 100).min(u16::MAX.into())
            });
            u16::try_from(all).unwrap_or(u16::MAX)
        };
        // More experience is added to more experience.
        let mut more: Vec<_> = all.iter().map(|it| it.experience).collect();
        more.sort_unstable();
        more.dedup();
        let added = more
            .into_iter()
            .fold(100_i32, |total, it| total + i32::from(it) - 100);
        let added = u16::try_from(added.clamp(0, u16::MAX.into())).unwrap_or(u16::MAX);
        let mut forge: Vec<_> = all.iter().map(|it| it.forge).collect();
        forge.sort_unstable();
        forge.dedup();
        Self {
            experience: added,
            skill: rate(|it| it.skill),
            loot: rate(|it| it.loot),
            boss_loot: rate(|it| it.boss_loot),
            births: rate(|it| it.births),
            boss_wait: rate(|it| it.boss_wait),
            forge: forge.into_iter().fold(0, i16::saturating_add),
            double_bestiary: all.iter().any(|it| it.double_bestiary),
            double_bosstiary: all.iter().any(|it| it.double_bosstiary),
            fast_exercise: all.iter().any(|it| it.fast_exercise),
        }
    }
}

impl Changes {
    #[must_use]
    pub fn skill(&self) -> f64 {
        f64::from(self.skill) / 100.0
    }

    /// How much more likely loot is.
    #[must_use]
    pub fn loot(&self) -> f64 {
        f64::from(self.loot) / 100.0
    }

    #[must_use]
    pub fn boss_loot(&self) -> f64 {
        f64::from(self.boss_loot) / 100.0
    }

    /// How long a monster takes to return.
    #[must_use]
    pub fn wait(&self, usual: u64) -> u64 {
        usual * 100 / u64::from(self.births.max(1))
    }

    #[must_use]
    pub fn fusion(&self, usual: u32) -> u32 {
        usual.saturating_add_signed(self.forge.into()).min(100)
    }
}

/// How calendars show an event.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Kind {
    #[default]
    Bonus,
    Special,
    /// Only an icon beside the day.
    Seasonal,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Festival {
    pub name: Box<str>,
    pub description: Box<str>,
    pub kind: Kind,
    /// The highest is shown first.
    pub priority: u8,
    /// Dark and light, as "#235c00".
    pub colors: [Box<str>; 2],
    /// From the server save of one day to that of another.
    pub days: Vec<(Day, Day)>,
    /// Between these hours and minutes of each day instead.
    pub hours: Option<[(u8, u8); 2]>,
    pub changes: Changes,
}

impl Festival {
    /// Whether it takes place at a moment. `day` is the one of the last server
    /// save, which clocks past midnight do not say.
    #[must_use]
    pub fn is_on(&self, now: Moment, day: Day) -> bool {
        let mut days = self.days.iter();
        let Some([start, end]) = self.hours else {
            return days.any(|&(first, last)| first <= day && day < last);
        };
        let clock = (now.hour, now.minute);
        days.any(|&(first, last)| first <= now.date && now.date <= last)
            && start <= clock
            && clock < end
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawYear {
    #[serde(default)]
    event: Vec<RawFestival>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawFestival {
    name: String,
    #[serde(default)]
    description: String,
    #[serde(default)]
    kind: Kind,
    priority: Option<u8>,
    colors: Option<[String; 2]>,
    days: Vec<[Day; 2]>,
    hours: Option<[String; 2]>,
    experience: Option<u16>,
    skill: Option<u16>,
    loot: Option<u16>,
    boss_loot: Option<u16>,
    births: Option<u16>,
    boss_wait: Option<u16>,
    #[serde(default)]
    forge: i16,
    #[serde(default)]
    double_bestiary: bool,
    #[serde(default)]
    double_bosstiary: bool,
    #[serde(default)]
    fast_exercise: bool,
}

/// An hour of a day, written as "18:30".
fn clock(text: &str) -> Option<(u8, u8)> {
    let (hour, minute) = text.split_once(':')?;
    let (hour, minute) = (hour.parse().ok()?, minute.parse().ok()?);
    let is_real = minute < 60 && (hour < 24 || (hour, minute) == (24, 0));
    is_real.then_some((hour, minute))
}

impl RawFestival {
    fn check(self) -> Result<Festival, String> {
        /// More than this is a slip of the fingers.
        const MOST: u16 = 10_000;
        let is_color = |color: &String| {
            let digits = color.strip_prefix('#').unwrap_or_default();
            digits.len() == 6 && digits.bytes().all(|digit| digit.is_ascii_hexdigit())
        };
        let hours = match &self.hours {
            None => None,
            Some([start, end]) => {
                let hours = clock(start).zip(clock(end));
                let hours = hours.filter(|(start, end)| start < end);
                let (start, end) =
                    hours.ok_or("hours have to be such as [\"18:00\", \"22:30\"]")?;
                Some([start, end])
            }
        };
        for [first, last] in &self.days {
            if first > last || (first == last && hours.is_none()) {
                return Err("an event has to end after it begins".into());
            }
        }
        let rates = [
            self.experience,
            self.skill,
            self.loot,
            self.boss_loot,
            self.births,
            self.boss_wait,
        ];
        if rates.iter().flatten().any(|&rate| rate > MOST) || self.births == Some(0) {
            return Err(format!("what is 100 as usual goes up to {MOST}"));
        }
        if !(-100..=100).contains(&self.forge) {
            return Err("forge goes from -100 to 100".into());
        }
        let colors = self
            .colors
            .unwrap_or_else(|| ["#235c00".into(), "#2d7400".into()]);
        if !colors.iter().all(is_color) {
            return Err("a color has to be such as \"#235c00\"".into());
        }
        let usual = Changes::default();
        Ok(Festival {
            name: self.name.into(),
            description: self.description.into(),
            kind: self.kind,
            priority: self.priority.unwrap_or(match self.kind {
                Kind::Bonus => 2,
                Kind::Special => 5,
                Kind::Seasonal => 6,
            }),
            colors: colors.map(Into::into),
            days: self.days.into_iter().map(Into::into).collect(),
            hours,
            changes: Changes {
                experience: self.experience.unwrap_or(usual.experience),
                skill: self.skill.unwrap_or(usual.skill),
                loot: self.loot.unwrap_or(usual.loot),
                boss_loot: self.boss_loot.unwrap_or(usual.boss_loot),
                births: self.births.unwrap_or(usual.births),
                boss_wait: self.boss_wait.unwrap_or(usual.boss_wait),
                forge: self.forge,
                double_bestiary: self.double_bestiary,
                double_bosstiary: self.double_bosstiary,
                fast_exercise: self.fast_exercise,
            },
        })
    }
}

/// Reads the events of the year.
///
/// # Errors
/// Fails with what is wrong in the text, and in which event.
pub fn read(text: &str) -> Result<Vec<Festival>, String> {
    let year: RawYear = toml::from_str(text).map_err(|error| error.to_string())?;
    let mut festivals = Vec::<Festival>::new();
    for raw in year.event {
        let name = raw.name.clone();
        let festival = raw.check().map_err(|reason| format!("{name}: {reason}"))?;
        if festivals.iter().any(|known| known.name == festival.name) {
            return Err(format!("{name}: it is there twice"));
        }
        festivals.push(festival);
    }
    Ok(festivals)
}

#[derive(Serialize)]
struct ShownYear<'a> {
    events: Vec<Shown<'a>>,
}

#[derive(Serialize)]
struct Shown<'a> {
    name: &'a str,
    startdate: String,
    enddate: String,
    description: &'a str,
    colors: ShownColors<'a>,
    details: ShownDetails,
}

#[derive(Serialize)]
struct ShownColors<'a> {
    colordark: &'a str,
    colorlight: &'a str,
}

#[derive(Serialize)]
struct ShownDetails {
    displaypriority: u8,
    isseasonal: u8,
    specialevent: u8,
}

/// The events as the websites of these servers read them, to show them in the
/// calendar of the client.
///
/// # Errors
/// Fails if they cannot be written, which no event does.
pub fn for_websites(festivals: &[Festival]) -> Result<String, serde_json::Error> {
    let date = |day: Day| format!("{:02}/{:02}/{:04}", day.month, day.day, day.year);
    let mut days: Vec<_> = festivals
        .iter()
        .flat_map(|festival| festival.days.iter().map(move |&days| (days, festival)))
        .collect();
    days.sort_by_key(|&(days, _)| days);
    let events = days.into_iter().map(|((first, last), festival)| Shown {
        name: &festival.name,
        startdate: date(first),
        enddate: date(last),
        description: &festival.description,
        colors: ShownColors {
            colordark: &festival.colors[0],
            colorlight: &festival.colors[1],
        },
        details: ShownDetails {
            displaypriority: festival.priority,
            isseasonal: (festival.kind == Kind::Seasonal).into(),
            specialevent: (festival.kind == Kind::Special).into(),
        },
    });
    serde_json::to_string_pretty(&ShownYear {
        events: events.collect(),
    })
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const REAL: &str = include_str!("../../../data/systems/events/events.toml");

    fn day(text: &str) -> Day {
        Day::read(text).unwrap()
    }

    #[test]
    fn the_file_of_the_server_is_read() {
        let year = read(REAL).unwrap();
        assert_eq!(year.len(), 31);
        assert_eq!(year.iter().map(|it| it.days.len()).sum::<usize>(), 80);
        let forge = year.iter().find(|it| &*it.name == "Forge Time").unwrap();
        assert_eq!(forge.changes.forge, 20);
        let shown = for_websites(&year).unwrap();
        let shown: serde_json::Value = serde_json::from_str(&shown).unwrap();
        let first = &shown["events"][0];
        assert_eq!(shown["events"].as_array().unwrap().len(), 80);
        assert_eq!(first["startdate"], "12/04/2026");
        assert_eq!(first["details"]["displaypriority"], 2);
    }

    #[test]
    fn they_last_from_one_server_save_to_another() {
        let text = "[[event]]\nname = \"One\"\ndays = [[\"2026-12-18\", \"2026-12-20\"]]";
        let days = &read(text).unwrap()[0];
        // At two in the morning the save was that of the day before.
        let night = |of: &str, save: &str| days.is_on(day(of).at(2, 0, 0), day(save));
        assert!(!night("2026-12-18", "2026-12-17"));
        assert!(night("2026-12-19", "2026-12-18") && night("2026-12-20", "2026-12-19"));
        assert!(!night("2026-12-21", "2026-12-20"));
        let hours = format!("{text}\nhours = [\"18:00\", \"22:30\"]");
        let hours = &read(&hours).unwrap()[0];
        let at =
            |hour, minute| hours.is_on(day("2026-12-20").at(hour, minute, 0), day("2026-12-20"));
        assert_eq!(
            [at(17, 59), at(18, 0), at(22, 29), at(22, 30)],
            [false, true, true, false]
        );
    }

    #[test]
    fn mistakes_are_told_with_their_event() {
        let days = "days = [[\"2026-12-18\", \"2026-12-20\"]]";
        for (wrong, reason) in [
            ("days = [[\"2026-12-18\", \"2026-12-18\"]]", "end after"),
            ("days = [[\"2026-13-18\", \"2026-12-18\"]]", "2026-13-18"),
            (&*format!("{days}\nlot = 200"), "lot"),
            (&*format!("{days}\nloot = 20000"), "10000"),
            (&*format!("{days}\nhours = [\"22:00\", \"6:00\"]"), "hours"),
            (
                &*format!("{days}\ncolors = [\"red\", \"#123456\"]"),
                "color",
            ),
        ] {
            let text = format!("[[event]]\nname = \"One\"\n{wrong}");
            let told = read(&text).unwrap_err();
            assert!(told.contains(reason), "{told}");
        }
        let twice = format!("[[event]]\nname = \"One\"\n{days}\n").repeat(2);
        assert!(read(&twice).unwrap_err().contains("twice"));
    }

    #[test]
    fn changes_are_parts_of_the_usual() {
        let usual = Changes::default();
        assert_eq!((usual.wait(60_000), usual.fusion(50)), (60_000, 50));
        let more = Changes {
            births: 200,
            forge: 20,
            ..usual
        };
        assert_eq!((more.wait(60_000), more.fusion(65)), (30_000, 85));
        assert_eq!(more.fusion(95), 100);
        // Nobody is born all at once because of a mistake in a file.
        let none = Changes { births: 0, ..usual };
        assert_eq!(none.wait(1_000), 100_000);
    }

    #[test]
    fn different_changes_go_together_and_the_same_one_counts_once() {
        let of = |experience, forge| Changes {
            experience,
            forge,
            ..Changes::default()
        };
        let all = Changes::together(&[of(200, 20), of(150, 0), of(200, 20), of(100, 5)]);
        assert_eq!((all.experience, all.forge, all.loot), (250, 25, 100));
        let most = Changes::together(&[of(u16::MAX, 0), of(9_999, 0)]);
        assert_eq!(most.experience, u16::MAX);
        assert_eq!(Changes::together(&[]), Changes::default());
    }
}
