// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The small window of OTClient for copies of a hunt or of the room of a boss,
//! and the line drawn around the hunt. Fields are separated by tabs.

use kinetix_core::Position;

use crate::{extended::extended, wire::Writer};

pub(crate) const INSTANCES: u8 = 235;

/// Rows of an area in one message: far from what a text may have.
const ROWS: usize = 1_500;

/// What the window asks for.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum InstanceRequest {
    Enter,
    Leave,
    /// All hours of the day, for the price it was told.
    Hours(u64),
    /// Full experience, for the price it was told.
    Experience(u64),
    /// What there is to know of its day, for the window of the sidebar.
    Day,
    /// Which room of a boss the team goes to: none, the common one or a copy.
    Room(Option<bool>),
}

impl InstanceRequest {
    pub(crate) fn read(text: &str) -> Option<Self> {
        let (verb, more) = text.split_once('\t').unwrap_or((text, ""));
        Some(match (verb, more) {
            ("enter", "") => Self::Enter,
            ("leave", "") => Self::Leave,
            ("day", "") => Self::Day,
            ("hours", price) => Self::Hours(price.parse().ok()?),
            ("experience", price) => Self::Experience(price.parse().ok()?),
            ("room", "") => Self::Room(None),
            ("room", "common") => Self::Room(Some(false)),
            ("room", "copy") => Self::Room(Some(true)),
            _ => return None,
        })
    }
}

/// What the window shows.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct InstanceWindow<'a> {
    pub is_inside: bool,
    /// Whether it has hours, as those of hunts do.
    pub has_hours: bool,
    /// The number of the area, whose tiles are told apart.
    pub area: u16,
    pub name: &'a str,
    /// In seconds.
    pub left: u32,
    pub whole: u32,
    /// Percent less experience now, and percent less loot.
    pub losses: (u8, u8),
    /// Seconds until it may go in, and why it may not, in words.
    pub wait: u32,
    pub problem: Option<&'a str>,
}

/// What a character has today for copies of hunts, wherever it is.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct InstanceDay {
    /// In seconds.
    pub left: u32,
    pub whole: u32,
    /// Percent less experience in the second half, and whether it is so now.
    pub loss: u8,
    /// Percent less loot, where a hunt does not say something else.
    pub loot_loss: u8,
    pub is_worse: bool,
    /// Hours and experience.
    pub goods: [InstanceOffer; 2],
    /// A bit for each blessing it has, and how many it needs.
    pub blessings: u8,
    pub needed: u8,
}

/// What is sold a few times a day, each time for another price.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct InstanceOffer {
    pub bought: u32,
    /// Gold for each level.
    pub prices: Vec<u32>,
    /// Whether it would help now.
    pub is_sold: bool,
}

/// Tells the time of a day and what is sold.
pub fn instance_day(writer: &mut Writer, day: &InstanceDay) {
    let mut text = format!(
        "day\t{}\t{}\t{}\t{}\t{}\t{}\t{}",
        day.left,
        day.whole,
        day.loss,
        day.loot_loss,
        u8::from(day.is_worse),
        day.blessings,
        day.needed
    );
    for good in &day.goods {
        let prices: Vec<_> = good.prices.iter().map(u32::to_string).collect();
        let (prices, is_sold) = (prices.join(","), u8::from(good.is_sold));
        text += &format!("\t{}\t{prices}\t{is_sold}", good.bought);
    }
    extended(writer, INSTANCES, &text);
}

/// A hunt that has copies, and a place in it to show on the map.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct InstanceHunt<'a> {
    pub name: &'a str,
    pub at: Position,
    pub loot_loss: u8,
}

/// Tells which hunts have copies.
pub fn instance_hunts<'a>(writer: &mut Writer, hunts: impl IntoIterator<Item = InstanceHunt<'a>>) {
    let mut text = "hunts".to_owned();
    for InstanceHunt {
        name,
        at,
        loot_loss,
    } in hunts
    {
        let name = name.replace(char::is_control, " ");
        text += &format!("\t{},{},{},{loot_loss},{name}", at.x, at.y, at.z);
    }
    extended(writer, INSTANCES, &text);
}

/// Shows the window, or closes it.
pub fn instance_window(writer: &mut Writer, window: Option<InstanceWindow<'_>>) {
    let Some(it) = window else {
        return extended(writer, INSTANCES, "none");
    };
    let plain = |text: &str| text.replace(char::is_control, " ");
    let text = [
        if it.is_inside { "inside" } else { "edge" }.to_owned(),
        it.area.to_string(),
        plain(it.name),
        u8::from(it.has_hours).to_string(),
        it.left.to_string(),
        it.whole.to_string(),
        it.losses.0.to_string(),
        it.losses.1.to_string(),
        it.wait.to_string(),
        plain(it.problem.unwrap_or_default()),
    ];
    extended(writer, INSTANCES, &text.join("\t"));
}

/// Tells the tiles of an area, which come by floor, row and column, so that
/// the client can draw its line.
pub fn instance_area(writer: &mut Writer, area: u16, tiles: impl IntoIterator<Item = Position>) {
    // The floor, the row, and the first and the last column.
    let mut rows: Vec<(u8, u16, u16, u16)> = Vec::new();
    for at in tiles {
        match rows.last_mut() {
            Some((z, y, _, last)) if (*z, *y) == (at.z, at.y) && *last + 1 == at.x => *last = at.x,
            _ => rows.push((at.z, at.y, at.x, at.x)),
        }
    }
    let parts = rows.len().div_ceil(ROWS);
    for (part, rows) in (1..).zip(rows.chunks(ROWS)) {
        let rows = rows
            .iter()
            .map(|(z, y, first, last)| format!("{z},{y},{first},{last}"));
        let rows: Vec<_> = rows.collect();
        let text = format!("area\t{area}\t{part}\t{parts}\t{}", rows.join(";"));
        extended(writer, INSTANCES, &text);
    }
}

/// Plays the passage from one side to the other.
pub fn instance_crossed(writer: &mut Writer, is_inside: bool) {
    let text = if is_inside {
        "crossed\t1"
    } else {
        "crossed\t0"
    };
    extended(writer, INSTANCES, text);
}

/// Asks who leads a team which room of a boss it goes to, or no longer asks. A
/// problem is why the common room or a copy may not be chosen now.
pub fn instance_rooms(
    writer: &mut Writer,
    boss: Option<&str>,
    problems: [Option<&str>; 2],
    has_difficulty: bool,
) {
    let plain = |text: &str| text.replace(char::is_control, " ");
    let [common, copy] = problems.map(|it| plain(it.unwrap_or_default()));
    let text = match boss {
        Some(boss) => {
            let difficulty = u8::from(has_difficulty);
            format!("rooms\t{}\t{common}\t{copy}\t{difficulty}", plain(boss))
        }
        None => "rooms".to_owned(),
    };
    extended(writer, INSTANCES, &text);
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{ClientMessage, ExtendedRequest};

    fn told(write: impl FnOnce(&mut Writer)) -> Vec<String> {
        let mut writer = Writer::default();
        write(&mut writer);
        let bytes = writer.into_bytes();
        let mut texts = Vec::new();
        let mut rest = &bytes[..];
        while let [0x32, 235, low, high, more @ ..] = rest {
            let (text, after) = more.split_at(u16::from_le_bytes([*low, *high]).into());
            texts.push(String::from_utf8(text.to_vec()).unwrap());
            rest = after;
        }
        assert!(rest.is_empty());
        texts
    }

    #[test]
    fn the_window_asks_for_what_it_may() {
        use InstanceRequest::{Day, Enter, Experience, Hours, Leave, Room};
        let asked = |text: &str| {
            let length = u16::try_from(text.len()).unwrap().to_le_bytes();
            let bytes = [&[0x32, 235], &length[..], text.as_bytes()].concat();
            match ClientMessage::parse(&bytes).unwrap() {
                ClientMessage::Extended(ExtendedRequest::Instance(request)) => Some(request),
                _ => None,
            }
        };
        assert_eq!(asked("enter"), Some(Enter));
        assert_eq!(asked("leave"), Some(Leave));
        assert_eq!(asked("day"), Some(Day));
        assert_eq!(asked("hours\t3000000"), Some(Hours(3_000_000)));
        assert_eq!(asked("experience\t7"), Some(Experience(7)));
        assert_eq!(asked("room\tcopy"), Some(Room(Some(true))));
        assert_eq!(asked("room\tcommon"), Some(Room(Some(false))));
        assert_eq!(asked("room"), Some(Room(None)));
        for wrong in ["", "enter\t1", "hours", "hours\t-1", "room\tx", "fly"] {
            assert_eq!(asked(wrong), None, "{wrong:?}");
        }
    }

    #[test]
    fn the_window_is_told_in_fields() {
        assert_eq!(told(|writer| instance_window(writer, None)), ["none"]);
        let window = InstanceWindow {
            is_inside: false,
            has_hours: true,
            area: 2,
            name: "Cyclops\tThais",
            left: 60,
            whole: 7200,
            losses: (30, 20),
            wait: 9,
            problem: Some("Wait."),
        };
        let texts = told(|writer| instance_window(writer, Some(window)));
        assert_eq!(
            texts,
            ["edge\t2\tCyclops Thais\t1\t60\t7200\t30\t20\t9\tWait."]
        );
    }

    #[test]
    fn a_day_is_told_with_what_is_sold() {
        let offer = |bought, prices: &[u32], is_sold| InstanceOffer {
            bought,
            prices: prices.to_vec(),
            is_sold,
        };
        let day = InstanceDay {
            left: 60,
            whole: 7200,
            loss: 30,
            loot_loss: 20,
            is_worse: true,
            goods: [offer(1, &[10, 15], true), offer(0, &[], false)],
            blessings: 0b101,
            needed: 5,
        };
        assert_eq!(
            told(|writer| instance_day(writer, &day)),
            ["day\t60\t7200\t30\t20\t1\t5\t5\t1\t10,15\t1\t0\t\t0"]
        );
    }

    #[test]
    fn the_hunts_are_told_with_their_places() {
        let hunt = InstanceHunt {
            name: "Rats,\tdeep",
            at: Position { x: 5, y: 6, z: 7 },
            loot_loss: 20,
        };
        assert_eq!(
            told(|writer| instance_hunts(writer, [hunt.clone(), hunt])),
            ["hunts\t5,6,7,20,Rats, deep\t5,6,7,20,Rats, deep"]
        );
    }

    #[test]
    fn the_rooms_of_a_boss_are_told_and_taken_back() {
        let ask = |boss| told(|writer| instance_rooms(writer, boss, [None, Some("Full.")], true));
        assert_eq!(ask(Some("Ahau")), ["rooms\tAhau\t\tFull.\t1"]);
        assert_eq!(ask(None), ["rooms"]);
    }

    #[test]
    fn an_area_is_told_by_rows_in_as_many_parts_as_needed() {
        let at = |x, y| Position::new(x, y, 7);
        let tiles = [at(1, 1), at(2, 1), at(4, 1), at(1, 2)];
        let texts = told(|writer| instance_area(writer, 3, tiles));
        assert_eq!(texts, ["area\t3\t1\t1\t7,1,1,2;7,1,4,4;7,2,1,1"]);
        let tall = (0..1_501).map(|y| at(5, y));
        let texts = told(|writer| instance_area(writer, 3, tall));
        assert_eq!(texts.len(), 2);
        assert_eq!(texts[1], "area\t3\t2\t2\t7,1500,5,5");
    }
}
