// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia, as its window shows it.

use kinetix_game::{Creature, CreatureId, MapNews, World};
use kinetix_protocol::{self as protocol, AreaShare, Dweller, MapRequest};

use super::{Game, session::Session};

impl Game {
    pub(super) fn act_on_map(&mut self, id: CreatureId, request: MapRequest) {
        let mut world = self.world.borrow_mut();
        match request {
            MapRequest::Reset(part) => world.reset_part(id, part),
            MapRequest::Donate { area, gold } => world.donate(id, area, gold),
            MapRequest::Show(part) => world.show_part(id, part),
        }
    }
}

pub fn write_news(session: &mut Session, world: &World, id: CreatureId, news: &MapNews) {
    match *news {
        MapNews::Discovered => write_discovered(session, world, id),
        MapNews::Part(part) => {
            if let Some(view) = world.part_view(id, part) {
                session.write(|writer| {
                    protocol::map_part(writer, part, view.is_current, view.total, &view.found);
                });
            }
        }
        MapNews::Here(part) => session.write(|writer| protocol::map_here(writer, part)),
        MapNews::Speed => {
            let speed = world.explorer_speed(id);
            session.write(|writer| protocol::map_speed(writer, speed));
        }
        MapNews::Passages(area) => {
            for passage in &world.atlas.passages {
                if world.atlas.area_at(passage.place) == Some(area) {
                    session.write(|writer| {
                        protocol::map_passage(writer, passage.place, &passage.parts);
                    });
                }
            }
        }
        MapNews::Creatures(area) => write_creatures(session, world, id, area),
        MapNews::Met(race) => session.write(|writer| protocol::map_creature_met(writer, race)),
        MapNews::Donations => {
            let areas = world.atlas.explorable();
            let areas = areas.map(|(id, _)| (id, world.is_improved(id), world.donated(id)));
            let areas: Vec<_> = areas.collect();
            let price = world.atlas.rules.respawn.price;
            session.write(|writer| protocol::map_donations(writer, price, &areas));
        }
        MapNews::Raid { place, is_on } => {
            session.write(|writer| protocol::map_raid(writer, place, is_on));
        }
        MapNews::AreaRaids(area, count) => {
            session.write(|writer| protocol::area_raids(writer, area, count));
        }
        MapNews::PartRaids(part, count) => {
            session.write(|writer| protocol::part_raids(writer, part, count));
        }
    }
}

fn write_discovered(session: &mut Session, world: &World, id: CreatureId) {
    let areas = world.atlas.areas.keys().map(|&area| {
        let share = world.area_share(id, area);
        AreaShare {
            area,
            grade: World::area_grade(share),
            share,
        }
    });
    let areas: Vec<_> = areas.collect();
    let parts = world.atlas.parts.keys().copied();
    let parts = parts.filter(|&part| world.atlas.is_discoverable(part));
    let (done, left): (Vec<_>, Vec<_>) = parts.partition(|&part| world.has_discovered(id, part));
    session.write(|writer| protocol::map_discovered(writer, &areas, &done, &left));
}

fn write_creatures(session: &mut Session, world: &World, id: CreatureId, area: u16) {
    let Some(player) = world.creature(id).and_then(Creature::player) else {
        return;
    };
    let parts = world.atlas.areas.get(&area).map(|area| &area.to_discover);
    let parts = parts.into_iter().flatten().map(|&part| {
        let creatures = world.creatures_in(part).iter();
        let creatures = creatures.map(|&(race, occurrence)| Dweller {
            race,
            is_known: player.hunts.kills(race) > 0,
            occurrence: occurrence as u8,
        });
        (part, creatures.collect())
    });
    let parts: Vec<_> = parts.collect();
    session.write(|writer| protocol::map_creatures(writer, &parts));
}
