// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quest log, whose words come from scripts.

use kinetix_game::{CreatureId, ShownMission};
use kinetix_protocol::{self as protocol, MissionLine};

use super::Game;

impl Game {
    pub(super) fn show_quest_log(&self, id: CreatureId) {
        let world = self.world.borrow();
        let quests = world.quest_log(id);
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| protocol::quest_log(writer, &quests));
        }
    }

    /// The world must not be held: scripts may look at it to tell the words.
    fn worded(&self, id: CreatureId, missions: Vec<ShownMission>) -> Vec<MissionLine> {
        let now = self.now();
        let line = |it: ShownMission| {
            let text = self.scripts.mission_text(id, it.at.quest, it.at.index, now);
            let quest_name = self.world.borrow().quest_name(it.at.quest).to_owned();
            let done = if it.is_done { " (completed)" } else { "" };
            MissionLine {
                number: it.number,
                quest: it.at.quest,
                quest_name,
                name: format!("{}{done}", it.name),
                text,
            }
        };
        missions.into_iter().map(line).collect()
    }

    pub(super) fn show_quest(&self, id: CreatureId, quest: u16) {
        let missions = self.world.borrow().quest_line(id, quest);
        let missions = self.worded(id, missions);
        if self.world.borrow().quest_name(quest).is_empty() {
            return;
        }
        if let Some(session) = self.clients.get().by_player.get_mut(&id) {
            session.write(|writer| protocol::quest_line(writer, quest, &missions));
        }
    }

    /// Shows again the missions in sight of those for whom they changed.
    pub(super) fn show_tracked_missions(&self) {
        let news = self.world.borrow_mut().take_quest_news();
        for id in news {
            let (free, missions) = self.world.borrow().tracked_missions(id);
            let missions = self.worded(id, missions);
            let free = u8::try_from(free).unwrap_or(u8::MAX);
            if let Some(session) = self.clients.get().by_player.get_mut(&id) {
                session.write(|writer| protocol::tracked_missions(writer, free, &missions));
            }
        }
    }
}
