// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Raids: what comes to a place, how often, for how long and with which
//! warnings. A file has those of a region.

use kinetix_core::{MAX_FLOOR, Position};
use serde::Deserialize;

const HOUR: u32 = 60 * 60;
pub const DAY: u32 = 24 * HOUR;
/// Most monsters of one kind in a wave, against a slip in a file.
const MOST: u32 = 1000;
const LONGEST_WAIT: u32 = 366;

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Raid {
    pub name: Box<str>,
    pub rhythm: Rhythm,
    /// Seconds from its start until the monsters still there go away.
    pub lasts: u32,
    /// The first ones first.
    pub steps: Vec<Step>,
}

/// How often a raid comes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Rhythm {
    /// Only when someone calls it.
    Called,
    /// From this many to this many days after it last came.
    Days { least: u32, most: u32 },
    /// Every so many hours, counted from the server save.
    Hours(u32),
}

impl Raid {
    /// Whether players are told about it. The others come in secret.
    #[must_use]
    pub fn is_announced(&self) -> bool {
        let mut steps = self.steps.iter();
        steps.any(|step| matches!(step.what, Happening::Warning { .. }))
    }
}

/// Something that happens in a raid.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Step {
    /// Seconds after the raid starts.
    pub after: u32,
    pub what: Happening,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Happening {
    /// Every player is told this.
    Warning(Box<str>),
    /// Monsters come together to one of the areas, which go from corner to
    /// corner.
    Wave {
        areas: Vec<(Position, Position)>,
        monsters: Vec<Band>,
    },
}

/// Some monsters of a kind.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Band {
    pub name: Box<str>,
    pub least: u32,
    pub most: u32,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawRaids {
    raid: Vec<RawRaid>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawRaid {
    name: Box<str>,
    every: Option<String>,
    lasts: String,
    #[serde(default)]
    warning: Vec<RawWarning>,
    #[serde(default)]
    wave: Vec<RawWave>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawWarning {
    at: String,
    text: Box<str>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawWave {
    at: String,
    areas: Vec<RawArea>,
    monsters: Vec<RawBand>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawArea {
    at: Option<(u16, u16, u8)>,
    radius: Option<u16>,
    from: Option<(u16, u16, u8)>,
    to: Option<(u16, u16, u8)>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RawBand {
    name: Box<str>,
    amount: Amount,
}

#[derive(Clone, Copy, Deserialize)]
#[serde(untagged, expecting = "an amount is like 5 or [2, 5]")]
enum Amount {
    Exactly(u32),
    Between(u32, u32),
}

/// Reads the raids of a file.
///
/// # Errors
/// Fails on malformed TOML, on what the server does not know and on a missing
/// or impossible value.
pub fn read(text: &str) -> Result<Vec<Raid>, String> {
    let raw: RawRaids = toml::from_str(text).map_err(|error| error.to_string())?;
    let raids = raw.raid.into_iter().map(|raw| {
        let name = raw.name.clone();
        raw.check().map_err(|reason| format!("{name:?}: {reason}"))
    });
    raids.collect()
}

impl RawRaid {
    fn check(self) -> Result<Raid, String> {
        if self.name.is_empty() {
            return Err("a raid needs a name".into());
        }
        let rhythm = match &self.every {
            None => Rhythm::Called,
            Some(text) => rhythm(text)
                .ok_or_else(|| format!("every is like \"15-30 days\" or \"3 hours\": {text:?}"))?,
        };
        let lasts = time(&self.lasts)?;
        let warnings = self.warning.into_iter().map(RawWarning::check);
        let waves = self.wave.into_iter().map(RawWave::check);
        let mut steps = warnings.chain(waves).collect::<Result<Vec<_>, _>>()?;
        // At the same time, warnings come first and the rest as it was written.
        steps.sort_by_key(|step| step.after);
        match steps.last() {
            Some(last) if last.after < lasts => Ok(Raid {
                name: self.name,
                rhythm,
                lasts,
                steps,
            }),
            Some(_) => Err("it ends before its last step".into()),
            None => Err("nothing happens in it".into()),
        }
    }
}

impl RawWarning {
    fn check(self) -> Result<Step, String> {
        Ok(Step {
            after: time(&self.at)?,
            what: Happening::Warning(self.text),
        })
    }
}

impl RawWave {
    fn check(self) -> Result<Step, String> {
        if self.areas.is_empty() || self.monsters.is_empty() {
            return Err("a wave needs an area and monsters".into());
        }
        let areas = self.areas.iter().map(RawArea::corners);
        let monsters = self.monsters.into_iter().map(RawBand::check);
        Ok(Step {
            after: time(&self.at)?,
            what: Happening::Wave {
                areas: areas.collect::<Result<_, _>>()?,
                monsters: monsters.collect::<Result<_, _>>()?,
            },
        })
    }
}

fn rhythm(text: &str) -> Option<Rhythm> {
    let (amount, unit) = text.trim().split_once(' ')?;
    match unit {
        "days" => {
            let (least, most) = amount.split_once('-').unwrap_or((amount, amount));
            let (least, most) = (least.parse().ok()?, most.parse().ok()?);
            (1 <= least && least <= most && most <= LONGEST_WAIT)
                .then_some(Rhythm::Days { least, most })
        }
        "hours" => {
            let hours = amount.parse().ok()?;
            (1..=24).contains(&hours).then_some(Rhythm::Hours(hours))
        }
        _ => None,
    }
}

/// Reads "minutes:seconds" or "hours:minutes:seconds".
fn time(text: &str) -> Result<u32, String> {
    let parts: Option<Vec<u32>> = text.split(':').map(|part| part.parse().ok()).collect();
    let seconds = match parts.as_deref() {
        Some(&[minutes, seconds @ 0..60]) => minutes.checked_mul(60).map(|it| it + seconds),
        Some(&[hours @ 0..=48, minutes @ 0..60, seconds @ 0..60]) => {
            Some(hours * HOUR + minutes * 60 + seconds)
        }
        _ => None,
    };
    seconds
        .filter(|&seconds| seconds <= 2 * DAY)
        .ok_or_else(|| format!("invalid time {text:?}"))
}

impl RawBand {
    fn check(self) -> Result<Band, String> {
        let (least, most) = match self.amount {
            Amount::Exactly(amount) => (amount, amount),
            Amount::Between(least, most) => (least, most),
        };
        if least > most || most > MOST {
            return Err(format!(
                "impossible amount of {}: {least} to {most}",
                self.name
            ));
        }
        Ok(Band {
            name: self.name,
            least,
            most,
        })
    }
}

impl RawArea {
    /// Either one place, or all around it, or all from one corner to another.
    fn corners(&self) -> Result<(Position, Position), String> {
        match (self.at, self.radius, self.from, self.to) {
            (Some(center), radius, None, None) => {
                let (center, radius) = (place(center)?, radius.unwrap_or(0));
                let near = |side: u16| side.saturating_sub(radius);
                let far = |side: u16| side.saturating_add(radius);
                Ok((
                    Position::new(near(center.x), near(center.y), center.z),
                    Position::new(far(center.x), far(center.y), center.z),
                ))
            }
            (None, None, Some(from), Some(to)) => {
                let (from, to) = (place(from)?, place(to)?);
                Ok((
                    Position::new(from.x.min(to.x), from.y.min(to.y), from.z.min(to.z)),
                    Position::new(from.x.max(to.x), from.y.max(to.y), from.z.max(to.z)),
                ))
            }
            _ => Err("an area has at, maybe with radius, or from and to".into()),
        }
    }
}

fn place((x, y, z): (u16, u16, u8)) -> Result<Position, String> {
    if z > MAX_FLOOR {
        return Err(format!("a place outside of the world: [{x}, {y}, {z}]"));
    }
    Ok(Position::new(x, y, z))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_raids() {
        let text = r#"
            [[raid]]
            name = "Rats"
            every = "15-30 days"
            lasts = "2:00:00"
            [[raid.wave]]
            at = "3:00"
            areas = [{ at = [100, 200, 7] }]
            monsters = [{ name = "Rat King", amount = 1 }]
            [[raid.warning]]
            at = "0:00"
            text = "Rats aren't nice."
            [[raid.wave]]
            at = "1:30"
            areas = [{ at = [5, 50, 7], radius = 10 }, { from = [9, 9, 8], to = [3, 20, 7] }]
            monsters = [{ name = "Rat", amount = 5 }, { name = "Cave Rat", amount = [1, 3] }]

            [[raid]]
            name = "Horses"
            every = "3 hours"
            lasts = "0:10"
            [[raid.wave]]
            at = "0:00"
            areas = [{ at = [1, 2, 3] }]
            monsters = [{ name = "Horse", amount = 1 }]

            [[raid]]
            name = "Old"
            lasts = "1:00"
            [[raid.warning]]
            at = "0:59"
            text = "Hi"
        "#;
        let band = |name: &str, least, most| Band {
            name: name.into(),
            least,
            most,
        };
        let raids = read(text).unwrap();
        let rhythms: Vec<_> = raids.iter().map(|it| (it.rhythm, it.lasts)).collect();
        assert_eq!(
            rhythms,
            [
                (
                    Rhythm::Days {
                        least: 15,
                        most: 30
                    },
                    2 * HOUR
                ),
                (Rhythm::Hours(3), 10),
                (Rhythm::Called, 60),
            ]
        );
        assert!(raids[0].is_announced() && !raids[1].is_announced());
        let king = Position::new(100, 200, 7);
        let step = |after, what| Step { after, what };
        assert_eq!(
            raids[0].steps,
            [
                step(0, Happening::Warning("Rats aren't nice.".into())),
                step(
                    90,
                    Happening::Wave {
                        areas: vec![
                            (Position::new(0, 40, 7), Position::new(15, 60, 7)),
                            (Position::new(3, 9, 7), Position::new(9, 20, 8)),
                        ],
                        monsters: vec![band("Rat", 5, 5), band("Cave Rat", 1, 3)],
                    }
                ),
                step(
                    180,
                    Happening::Wave {
                        areas: vec![(king, king)],
                        monsters: vec![band("Rat King", 1, 1)],
                    }
                ),
            ]
        );
    }

    #[test]
    fn refuses_what_it_does_not_understand() {
        let raid = |steps: &str| format!("[[raid]]\nname = 'A'\nlasts = '9:00'\n{steps}");
        let warning = |inside: &str| raid(&format!("warning = [{{ {inside} }}]"));
        let wave = |areas: &str, monsters: &str| {
            raid(&format!(
                "wave = [{{ at = '0:01', areas = [{areas}], monsters = [{monsters}] }}]"
            ))
        };
        let (area, rat) = ("{ at = [1, 1, 7] }", "{ name = 'Rat', amount = 1 }");
        assert!(read(&wave(area, rat)).is_ok());
        assert!(read(&warning("at = '0:01', text = 'hi'")).is_ok());
        for text in [
            raid(""),
            raid("dance = 1"),
            raid("wave = [{ at = '0:01' }]"),
            warning("at = '0:01'"),
            warning("text = 'hi'"),
            warning("at = '1:60', text = 'hi'"),
            warning("at = '9:00', text = 'too late'"),
            warning("at = '99999999999', text = 'hi'"),
            wave(area, ""),
            wave("", rat),
            wave("{ at = [1, 2, 70] }", rat),
            wave("{ at = [1, 2] }", rat),
            wave("{ radius = 3 }", rat),
            wave("{ from = [1, 2, 7] }", rat),
            wave("{ at = [1, 2, 7], to = [1, 2, 7] }", rat),
            wave(area, "{ name = 'Rat', amount = 1000000 }"),
            wave(area, "{ name = 'Rat', amount = [3, 2] }"),
            wave(area, "{ name = 'Rat', amount = '3-5' }"),
            "[[warning]]\nat = '0:01'\ntext = 'hi'".into(),
        ] {
            assert!(read(&text).is_err(), "{text}");
        }
        for every in [
            "", "days", "0-3 days", "9-3 days", "999 days", "0 hours", "3 weeks",
        ] {
            let text = warning("at = '0:00', text = 'hi'");
            let text = text.replace("lasts", &format!("every = '{every}'\nlasts"));
            assert!(read(&text).is_err(), "{text}");
        }
    }
}
