// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Areas where monsters return faster until the next server save: the one that
//! got the most gold and, by chance, another. Neither can be picked again on
//! the next day, and the gold of the others waits for them.

use std::sync::Arc;

use kinetix_core::Data;

use super::MapNews;
use crate::{CreatureId, MessageKind, World};

const DAY: &str = "cyclopedia-map.day";
const IMPROVED: &str = "cyclopedia-map.improved";
const DONATED: &str = "cyclopedia-map.donated-";
/// Gold a player gave in all, up to what the achievement asks for.
const GIVEN: &str = "achievements.map-donations";

impl World {
    /// Gold an area has for monsters to return faster.
    #[must_use]
    pub fn donated(&self, area: u16) -> u64 {
        match self.data.get(&format!("{DONATED}{area}")) {
            Some(&Data::Whole(gold)) => u64::try_from(gold).unwrap_or(0),
            _ => 0,
        }
    }

    fn set_donated(&mut self, area: u16, gold: u64) {
        let gold = i64::try_from(gold).unwrap_or(i64::MAX);
        let kept = (gold > 0).then_some(Data::Whole(gold));
        self.data.set(&format!("{DONATED}{area}"), kept);
    }

    /// Whether monsters return faster in an area today.
    #[must_use]
    pub fn is_improved(&self, area: u16) -> bool {
        self.survey.improved.contains(&area)
    }

    /// Picks the areas of the day when it begins, and those of a day that goes
    /// on when the server starts.
    pub(super) fn renew_improved(&mut self) {
        let day = i64::from(self.server_day());
        let is_same = self.data.get(DAY) == Some(&Data::Whole(day));
        if is_same && self.survey.has_day {
            return;
        }
        self.survey.has_day = true;
        let kept = match self.data.get(IMPROVED) {
            Some(Data::Text(areas)) => areas.split(',').filter_map(|it| it.parse().ok()).collect(),
            _ => Vec::new(),
        };
        self.survey.improved = kept;
        if !is_same {
            self.survey.improved = self.pick_improved();
            let areas = self.survey.improved.iter().map(ToString::to_string);
            let areas = areas.collect::<Vec<_>>().join(",");
            self.data.set(IMPROVED, Some(Data::Text(areas)));
            self.data.set(DAY, Some(Data::Whole(day)));
        }
        self.hasten_births();
        self.show_donations();
    }

    fn pick_improved(&mut self) -> Vec<u16> {
        let areas = self.atlas.explorable().map(|(area, _)| area);
        let mut areas: Vec<_> = areas.filter(|&area| !self.is_improved(area)).collect();
        let price = self.atlas.rules.respawn.price;
        let gold = areas.iter().map(|&area| (self.donated(area), area));
        let paid = gold.filter(|&(gold, _)| gold > 0 && gold >= price);
        // The first one, if two have as much.
        let winner = paid.max_by_key(|&(gold, area)| (gold, std::cmp::Reverse(area)));
        let mut picked = Vec::new();
        if let Some((_, winner)) = winner {
            self.set_donated(winner, 0);
            areas.retain(|&area| area != winner);
            picked.push(winner);
        }
        if self
            .chance
            .percent(self.atlas.rules.respawn.other_area_chance)
        {
            picked.extend(self.chance.pick(&areas));
        }
        picked
    }

    fn show_donations(&mut self) {
        let players: Vec<_> = self.players().map(|(id, _)| id).collect();
        for id in players {
            self.map_news(id, MapNews::Donations);
        }
    }

    /// Gives gold of a player to an area.
    pub fn donate(&mut self, id: CreatureId, area: u16, gold: u32) {
        let atlas = Arc::clone(&self.atlas);
        if gold == 0 || !atlas.explorable().any(|(known, _)| known == area) {
            return;
        }
        if self.is_improved(area) {
            let text = "This area already has the Improved Respawn Rate.";
            return self.tell(id, MessageKind::Failure, text);
        }
        if self.pay(id, gold.into(), true).is_err() {
            return self.tell(id, MessageKind::Failure, "You do not have enough gold.");
        }
        let total = self.donated(area).saturating_add(gold.into());
        self.set_donated(area, total);
        let wanted = i64::from(atlas.rules.respawn.donor_gold);
        if let Some(player) = self.traveller(id) {
            let before = match player.data.get(GIVEN) {
                Some(&Data::Whole(given)) => given,
                _ => 0,
            };
            let given = before.saturating_add(gold.into()).min(wanted);
            player.data.set(GIVEN, Some(Data::Whole(given)));
            if given >= wanted {
                self.achieve_named(id, &atlas.rules.respawn.donor_achievement);
            }
        }
        self.show_donations();
    }
}
