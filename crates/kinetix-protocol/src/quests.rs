// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quest log and the missions the client keeps in sight.

use crate::{
    Writer,
    wire::{Reader, WireError},
};

const QUEST_LOG: u8 = 0xF0;
const QUEST_LINE: u8 = 0xF1;
const QUEST_TRACKER: u8 = 0xD0;

/// What the client wants to keep in sight from now on.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TrackRequest {
    pub missions: Vec<u16>,
    pub track_new: bool,
    pub untrack_done: bool,
}

impl TrackRequest {
    pub(crate) fn read(reader: &mut Reader<'_>) -> Result<Self, WireError> {
        let count = reader.u8()?;
        let missions = (0..count).map(|_| reader.u16());
        Ok(Self {
            missions: missions.collect::<Result<_, _>>()?,
            track_new: reader.u8()? == 1,
            untrack_done: reader.u8()? == 1,
        })
    }
}

/// A mission with its words.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct MissionLine {
    pub number: u16,
    pub quest: u16,
    pub quest_name: String,
    pub name: String,
    pub text: String,
}

/// The quests that were started: number, name and whether each is completed.
pub fn quest_log(writer: &mut Writer, quests: &[(u16, &str, bool)]) {
    let count = u16::try_from(quests.len()).unwrap_or(u16::MAX);
    writer.u8(QUEST_LOG).u16(count);
    for &(number, name, is_done) in quests.iter().take(count.into()) {
        writer.u16(number).text(name).u8(is_done.into());
    }
}

fn few(lines: &[MissionLine]) -> (u8, &[MissionLine]) {
    let count = u8::try_from(lines.len()).unwrap_or(u8::MAX);
    (count, lines.get(..count.into()).unwrap_or_default())
}

pub fn quest_line(writer: &mut Writer, quest: u16, missions: &[MissionLine]) {
    let (count, missions) = few(missions);
    writer.u8(QUEST_LINE).u16(quest).u8(count);
    for it in missions {
        writer.u16(it.number).text(&it.name).text(&it.text);
    }
}

/// Every mission in sight, and how many more there could be.
pub fn tracked_missions(writer: &mut Writer, free: u8, missions: &[MissionLine]) {
    let (count, missions) = few(missions);
    writer.u8(QUEST_TRACKER).u8(1).u8(free).u8(count);
    for it in missions {
        // The mission goes first, as the 15.40 client reads it.
        writer.u16(it.number).u16(it.quest);
        writer.text(&it.quest_name).text(&it.name).text(&it.text);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn bytes(write: impl FnOnce(&mut Writer)) -> Vec<u8> {
        let mut writer = Writer::default();
        write(&mut writer);
        writer.into_bytes()
    }

    #[test]
    fn the_log_has_the_exact_bytes() {
        let line = MissionLine {
            number: 1058,
            quest: 6,
            quest_name: "q".into(),
            name: "m".into(),
            text: "t".into(),
        };
        let log = bytes(|it| quest_log(it, &[(6, "q", true)]));
        assert_eq!(log, [0xF0, 1, 0, 6, 0, 1, 0, b'q', 1]);
        let all = std::slice::from_ref(&line);
        let shown = bytes(|it| quest_line(it, 6, all));
        assert_eq!(shown, [0xF1, 6, 0, 1, 34, 4, 1, 0, b'm', 1, 0, b't']);
        let tracked = bytes(|it| tracked_missions(it, 4, all));
        let head = [0xD0, 1, 4, 1, 34, 4, 6, 0];
        assert_eq!(tracked[..8], head);
        assert_eq!(tracked[8..], [1, 0, b'q', 1, 0, b'm', 1, 0, b't']);
    }

    #[test]
    fn what_the_client_tracks_is_read() {
        let read = |bytes: &[u8]| TrackRequest::read(&mut Reader::new(bytes));
        let wanted = TrackRequest {
            missions: vec![1058],
            track_new: true,
            untrack_done: false,
        };
        assert_eq!(read(&[1, 34, 4, 1, 0]), Ok(wanted));
        assert!(read(&[9, 34, 4, 1, 0]).is_err());
    }
}
