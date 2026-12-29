// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quests: under which number each part of them is kept with a character,
//! and what the quest log shows of them.

use std::{collections::BTreeMap, fmt::Write};

use hashbrown::HashMap;
use serde::Deserialize;
use toml::{Table, Value};

/// What a number is while it was never set.
pub const NOTHING: i64 = -1;

/// The numbers by the names scripts and data know them by.
#[derive(Debug, Default)]
pub struct Numbers {
    /// Of quests, as in `U7_2.TheQueenOfTheBanshees.FirstSeal`.
    quests: HashMap<Box<str>, i64>,
    /// Of what a character did apart from them.
    others: HashMap<Box<str>, i64>,
}

fn flatten(
    table: &Table,
    path: &mut String,
    into: &mut HashMap<Box<str>, i64>,
) -> Result<(), String> {
    for (name, value) in table {
        let length = path.len();
        path.push_str(name);
        match value {
            Value::Integer(number @ 0..) => {
                into.insert(path.as_str().into(), *number);
            }
            Value::Table(inner) => {
                path.push('.');
                flatten(inner, path, into)?;
            }
            _ => return Err(format!("{path} needs a number from 0")),
        }
        path.truncate(length);
    }
    Ok(())
}

impl Numbers {
    /// # Errors
    /// Fails with what is wrong in the text. Two names with one number would
    /// have players do one thing by doing another.
    pub fn read(text: &str) -> Result<Self, String> {
        #[derive(Deserialize)]
        #[serde(deny_unknown_fields)]
        struct Raw {
            quests: Table,
            #[serde(default)]
            others: Table,
        }
        let raw: Raw = toml::from_str(text).map_err(|error| error.to_string())?;
        let mut numbers = Self::default();
        flatten(&raw.quests, &mut String::new(), &mut numbers.quests)?;
        flatten(&raw.others, &mut String::new(), &mut numbers.others)?;
        let mut names = HashMap::new();
        for (name, number) in numbers.quests.iter().chain(&numbers.others) {
            if let Some(other) = names.insert(number, name) {
                let (one, two) = (name.min(other), name.max(other));
                return Err(format!("{one} and {two} are both {number}"));
            }
        }
        drop(names);
        Ok(numbers)
    }

    #[must_use]
    pub fn get(&self, name: &str) -> Option<i64> {
        self.quests
            .get(name)
            .or_else(|| self.others.get(name))
            .copied()
    }

    /// Those of quests, or the others, in no order.
    pub fn all(&self, of_quests: bool) -> impl Iterator<Item = (&str, i64)> {
        let list = if of_quests {
            &self.quests
        } else {
            &self.others
        };
        list.iter().map(|(name, &number)| (&**name, number))
    }

    fn need(&self, name: &str) -> Result<i64, String> {
        self.get(name)
            .ok_or_else(|| format!("there is no quest {name:?}"))
    }
}

/// What a text shows besides itself, asked for as it is told.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Told {
    /// The value of a number of the player.
    Number(i64),
    /// How many areas of the map the player discovered.
    Discovered,
    /// How many areas can be discovered.
    Areas,
    /// Which part of the map the player explores.
    Exploring,
}

/// The words of a mission, for each value from this one on. What they show
/// of the player is in braces, by number.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Words {
    by_value: Vec<(i64, Box<str>)>,
    /// For a value while another number has a value: value, number, its value
    /// and the text.
    instead: Vec<(i64, i64, i64, Box<str>)>,
}

impl Words {
    fn of(&self, value: i64, ask: &impl Fn(i64) -> i64) -> &str {
        let instead = self.instead.iter();
        let mut instead = instead.filter(|(at, ..)| *at == value);
        if let Some((.., text)) = instead.find(|(_, key, is, _)| ask(*key) == *is) {
            return text;
        }
        let after = self.by_value.partition_point(|(from, _)| *from <= value);
        let known = self.by_value.get(after.saturating_sub(1));
        known.map_or("", |(_, text)| text)
    }

    /// What to tell a player for whom the number of the mission has a value.
    /// `show` writes what the text asks for.
    pub fn tell(
        &self,
        value: i64,
        ask: &impl Fn(i64) -> i64,
        show: impl Fn(Told, &mut String),
    ) -> String {
        let mut rest = self.of(value, ask);
        let mut told = String::with_capacity(rest.len());
        while let Some((before, after)) = rest.split_once('{') {
            let (name, after) = after.split_once('}').unwrap_or((after, ""));
            told.push_str(before);
            if let Some(it) = Told::parse(name) {
                show(it, &mut told);
            }
            rest = after;
        }
        told.push_str(rest);
        told
    }
}

impl Told {
    fn parse(name: &str) -> Option<Self> {
        Some(match name {
            "areas" => Self::Areas,
            "areas_discovered" => Self::Discovered,
            "exploring" => Self::Exploring,
            number => Self::Number(number.parse().ok()?),
        })
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Mission {
    /// What the client calls it.
    pub number: u16,
    pub name: Box<str>,
    /// The number it follows, and between which values it is on.
    pub key: i64,
    pub from: i64,
    pub to: i64,
    pub words: Words,
}

impl Mission {
    #[must_use]
    pub fn is_on(&self, value: i64) -> bool {
        (self.from..=self.to).contains(&value)
    }

    #[must_use]
    pub fn is_done(&self, value: i64) -> bool {
        value >= self.to && value != NOTHING
    }
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Quest {
    pub name: Box<str>,
    /// The number that starts it, and from which value.
    pub key: i64,
    pub from: i64,
    pub missions: Vec<Mission>,
}

impl Quest {
    pub fn is_started(&self, value: &impl Fn(i64) -> i64) -> bool {
        let now = value(self.key);
        now != NOTHING && now >= self.from
    }

    pub fn is_done(&self, value: &impl Fn(i64) -> i64) -> bool {
        !self.missions.is_empty() && self.missions.iter().all(|it| it.is_done(value(it.key)))
    }

    /// Whether a mission is what the player has to do now.
    pub fn asks_for(&self, mission: &Mission, value: &impl Fn(i64) -> i64) -> bool {
        let now = value(mission.key);
        self.is_started(value) && now != NOTHING && mission.is_on(now) && !mission.is_done(now)
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawQuest {
    name: String,
    starts: RawStart,
    #[serde(default)]
    missions: Vec<RawMission>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawStart {
    quest: String,
    at: i64,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawMission {
    number: u16,
    name: String,
    follows: String,
    from: i64,
    to: i64,
    text: Option<String>,
    #[serde(default)]
    texts: BTreeMap<String, String>,
    #[serde(default)]
    instead: Vec<RawInstead>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawInstead {
    value: i64,
    when: RawWhen,
    text: String,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawWhen {
    quest: String,
    is: i64,
}

/// Puts numbers and settings where a text has their names.
fn compile(
    text: &str,
    numbers: &Numbers,
    setting: &impl Fn(&str) -> Option<String>,
) -> Result<Box<str>, String> {
    let (mut rest, mut ready) = (text, String::with_capacity(text.len()));
    while let Some((before, after)) = rest.split_once('{') {
        let (name, after) = after
            .split_once('}')
            .ok_or("a text opens a brace and does not close it")?;
        ready.push_str(before);
        if let Some(name) = name.strip_prefix("setting.") {
            let value = setting(name).ok_or_else(|| format!("there is no setting {name:?}"))?;
            ready.push_str(&value);
        } else if matches!(Told::parse(name), Some(told) if !matches!(told, Told::Number(_))) {
            let _ = write!(ready, "{{{name}}}");
        } else {
            let _ = write!(ready, "{{{}}}", numbers.need(name)?);
        }
        rest = after;
    }
    ready.push_str(rest);
    Ok(ready.into())
}

impl RawMission {
    fn check(
        self,
        numbers: &Numbers,
        setting: &impl Fn(&str) -> Option<String>,
    ) -> Result<Mission, String> {
        if self.from > self.to {
            return Err("it ends before it begins".into());
        }
        let ready = |text: &str| compile(text, numbers, setting);
        let mut by_value = Vec::new();
        for (value, text) in &self.texts {
            let value: i64 = value
                .parse()
                .map_err(|_| format!("{value:?} is not a value"))?;
            by_value.push((value, ready(text)?));
        }
        match self.text {
            Some(text) if by_value.is_empty() => by_value.push((i64::MIN, ready(&text)?)),
            None if !by_value.is_empty() => by_value.sort_unstable_by_key(|(value, _)| *value),
            _ => return Err("it needs either 'text' or 'texts'".into()),
        }
        let instead = self.instead.iter().map(|it| {
            let key = numbers.need(&it.when.quest)?;
            Ok((it.value, key, it.when.is, ready(&it.text)?))
        });
        Ok(Mission {
            number: self.number,
            name: self.name.into(),
            key: numbers.need(&self.follows)?,
            from: self.from,
            to: self.to,
            words: Words {
                by_value,
                instead: instead.collect::<Result<_, String>>()?,
            },
        })
    }
}

/// Reads one quest of the log. `setting` tells what a setting of the server
/// is, for texts that show one.
///
/// # Errors
/// Fails with what is wrong in the text, and in which mission.
pub fn read(
    text: &str,
    numbers: &Numbers,
    setting: &impl Fn(&str) -> Option<String>,
) -> Result<Quest, String> {
    let raw: RawQuest = toml::from_str(text).map_err(|error| error.to_string())?;
    let missions = raw.missions.into_iter().map(|mission| {
        let name = mission.name.clone();
        let mission = mission.check(numbers, setting);
        mission.map_err(|reason| format!("{name}: {reason}"))
    });
    Ok(Quest {
        key: numbers.need(&raw.starts.quest)?,
        name: raw.name.into(),
        from: raw.starts.at,
        missions: missions.collect::<Result<_, _>>()?,
    })
}

#[cfg(test)]
#[allow(clippy::unwrap_used)]
mod tests {
    use super::*;

    const NUMBERS: &str = "
        [quests.U1_0.Ring]
        Step = 500
        Found = 501
        Mission.1 = 502
        [others]
        Fame = 7";

    fn quest(mission: &str) -> Result<Quest, String> {
        let numbers = Numbers::read(NUMBERS).unwrap();
        let text = format!(
            "name = 'Ring'\nstarts = {{ quest = 'U1_0.Ring.Step', at = 1 }}\n[[missions]]\n\
             number = 9\nname = 'Search'\nfollows = 'U1_0.Ring.Step'\nfrom = 1\nto = 3\n{mission}"
        );
        read(&text, &numbers, &|name| {
            (name == "rings").then(|| "12".into())
        })
    }

    fn told(quest: &Quest, value: i64, found: i64) -> String {
        let ask = |key| if key == 501 { found } else { NOTHING };
        let words = &quest.missions.first().unwrap().words;
        words.tell(value, &ask, |it, into| match it {
            Told::Number(key) => write!(into, "{}", ask(key).max(0)).unwrap(),
            other => write!(into, "{other:?}").unwrap(),
        })
    }

    #[test]
    fn names_have_numbers() {
        let numbers = Numbers::read(NUMBERS).unwrap();
        assert_eq!(numbers.get("U1_0.Ring.Step"), Some(500));
        assert_eq!(numbers.get("U1_0.Ring.Mission.1"), Some(502));
        assert_eq!(numbers.get("Fame"), Some(7));
        assert_eq!(numbers.get("U1_0.Ring"), None);
        assert_eq!(numbers.all(false).collect::<Vec<_>>(), [("Fame", 7)]);
    }

    #[test]
    fn a_number_is_of_one_name() {
        let reason = Numbers::read("[quests]\nA = 1\nB = 1").unwrap_err();
        assert_eq!(reason, "A and B are both 1");
        assert!(Numbers::read("[quests]\nA = 'one'").is_err());
        assert!(Numbers::read("[quests]\nA = -1").is_err());
    }

    #[test]
    fn words_follow_the_value() {
        let quest = quest("[missions.texts]\n1 = 'one'\n3 = 'three of {setting.rings}'").unwrap();
        for (value, text) in [(0, "one"), (1, "one"), (2, "one"), (3, "three of 12")] {
            assert_eq!(told(&quest, value, 0), text);
        }
    }

    #[test]
    fn words_show_what_the_player_did() {
        let quest = quest("text = '{U1_0.Ring.Found}/5 {areas}'").unwrap();
        assert_eq!(told(&quest, 1, 4), "4/5 Areas");
        assert_eq!(told(&quest, 1, NOTHING), "0/5 Areas");
    }

    #[test]
    fn another_number_may_change_the_words() {
        let quest = quest(
            "text = 'you lied'\n[[missions.instead]]\nvalue = 3\n\
             when = { quest = 'U1_0.Ring.Found', is = 1 }\ntext = 'you were honest'",
        )
        .unwrap();
        assert_eq!(told(&quest, 3, 1), "you were honest");
        assert_eq!(told(&quest, 3, 2), "you lied");
        assert_eq!(told(&quest, 2, 1), "you lied");
    }

    #[test]
    fn mistakes_are_told() {
        for (mission, reason) in [
            ("", "Search: it needs either 'text' or 'texts'"),
            (
                "text = 'a {U1_0.Rong} b'",
                "Search: there is no quest \"U1_0.Rong\"",
            ),
            ("text = '{setting.x}'", "Search: there is no setting \"x\""),
            (
                "text = 'a { b'",
                "Search: a text opens a brace and does not close it",
            ),
            ("[missions.texts]\na = 'x'", "Search: \"a\" is not a value"),
            (
                "text = 'a'\n[[missions]]\nnumber = 10\nname = 'Late'\n\
                 follows = 'U1_0.Ring.Step'\nfrom = 5\nto = 3\ntext = 'b'",
                "Late: it ends before it begins",
            ),
        ] {
            assert_eq!(quest(mission).unwrap_err(), reason);
        }
    }
}
