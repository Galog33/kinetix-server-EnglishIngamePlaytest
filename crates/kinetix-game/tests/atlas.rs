// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The map of the Cyclopedia: its points, what an area gives, the gold for
//! faster monsters and the raids it shows.
#![allow(
    clippy::unwrap_used,
    clippy::panic,
    clippy::field_reassign_with_default
)]

use std::{fmt::Write, sync::Arc};

use kinetix_core::{Data, Position};
use kinetix_data::{
    atlas::Atlas,
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
    spawns::Spawn,
};
use kinetix_game::{
    Achievement, Aim, Beast, Blow, Creature, CreatureId, CreatureKind, GameEvent, MapNews, MapRaid,
    MonsterKind, Occurrence, Player, Strike, Trigger, World,
};

const RULES: &str = r#"
points_to_find = 2
points_placed = 3
find_range = 1
speed = { first_area = 100, each_area = 5, most = 195 }
respawn = { price = 1000, other_area_chance = 0, donor_gold = 1500, donor_achievement = "Donor" }
raids = { area_notice = 60, part_notice = 15, stays = 30 }
[[message]]
areas = 1
text = "Go and find Charos."
"#;
const AREAS: &str = r#"
[[area]]
id = 1
name = "West"
achievement = "Western Woods"
parts = [{ id = 10, name = "Woods" }]
[[area]]
id = 2
name = "East"
parts = [{ id = 20, name = "Hills" }, { id = 21, name = "Shore" }]
"#;
const VORTEX: u16 = 193;
/// The server save is at ten, and the world opens at noon.
const NOON: u64 = 20_000 * 86_400 + 12 * 3_600;

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

/// West has the columns up to 19, Hills those up to 39 and Shore the rest.
fn atlas() -> Atlas {
    let mut ground = String::new();
    for y in 100..130 {
        writeln!(ground, "{y}: 100 20 10, 120 20 20, 140 20 21").unwrap();
    }
    let points = r#"
        10 = "105,120,7 110,120,7 115,120,7"
        20 = "125,120,7 130,120,7 135,120,7"
        21 = "145,120,7 150,120,7 155,120,7"
    "#;
    Atlas::read(|name| {
        Ok(match name {
            "map.toml" => RULES.into(),
            "areas.toml" => AREAS.into(),
            "points.toml" => points.into(),
            "passages.toml" => "passages = [[110, 110, 7, 10]]".into(),
            _ => ground.clone(),
        })
    })
    .unwrap()
}

fn achievement(id: u16, name: &str) -> Achievement {
    Achievement {
        id,
        name: name.into(),
        description: "".into(),
        grade: 1,
        points: 1,
        secret: false,
    }
}

fn has_achievement(world: &World, id: CreatureId, number: u16) -> bool {
    let owned = world.achievements_of(id);
    owned.iter().any(|(it, _)| it.id == number)
}

fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let tiles: Vec<_> = (0..60 * 30)
        .map(|n| RawTile {
            position: at(n % 60, n / 60),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.choose_luck(1);
    world.set_epoch(NOON);
    world.set_server_save(10 * 3_600);
    world.add_achievement(achievement(1, "Western Woods"));
    world.add_achievement(achievement(2, "Donor"));
    world.define_monster(MonsterKind {
        name: "Rat".into(),
        max_health: 10,
        attackable: true,
        beast: Some(Box::new(Beast {
            race: 21,
            stars: 1,
            steps: [1, 2, 3],
            ..Beast::default()
        })),
        ..MonsterKind::default()
    });
    world.atlas = Arc::new(atlas());
    world
}

fn explorer(world: &mut World, kept: &[(&str, &str)]) -> CreatureId {
    let mut player = Player::default();
    player.level = 8;
    for &(name, text) in kept {
        player.data.set(name, Some(Data::Text(text.into())));
    }
    let mut creature = Creature::new("Hero", at(10, 2), 150);
    creature.kind = CreatureKind::Player(Box::new(player.with_bank(5_000)));
    let id = world.add_creature(creature);
    world.greet_explorer(id);
    id
}

/// Time goes on until this moment, in milliseconds since the world opened.
fn live_to(world: &mut World, until: u64) {
    while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
        world.take_due(next);
    }
    world.set_time(until);
}

/// The day a world that opened now would keep.
fn first_day() -> i64 {
    let mut world = world();
    world.open_atlas();
    match world.data.get("cyclopedia-map.day") {
        Some(&Data::Whole(day)) => day,
        other => panic!("{other:?}"),
    }
}

fn go(world: &mut World, id: CreatureId, to: Position) {
    world.teleport(id, to).unwrap();
}

fn news(world: &mut World) -> Vec<MapNews> {
    let events = world.take_events().into_iter();
    let news = events.filter_map(|event| match event {
        GameEvent::MapNews { news, .. } => Some(news),
        _ => None,
    });
    news.collect()
}

fn texts(world: &mut World) -> Vec<String> {
    let events = world.take_events().into_iter();
    let texts = events.filter_map(|event| match event {
        GameEvent::Told { text, .. } => Some(text.to_string()),
        _ => None,
    });
    texts.collect()
}

#[test]
fn the_files_agree_with_the_world() {
    let mut world = world();
    assert!(world.atlas_problems().is_empty());
    world.add_achievement(achievement(2, "Another"));
    assert_eq!(world.atlas_problems().len(), 1);
}

#[test]
fn points_are_seen_and_then_found() {
    let mut world = world();
    world.open_atlas();
    let id = explorer(&mut world, &[]);
    assert!(news(&mut world).contains(&MapNews::Here(10)));
    let part = world.part_view(id, 10).unwrap();
    assert_eq!(
        (part.is_current, part.total, part.found.len()),
        (true, 2, 0)
    );
    // One in sight is shown, and goes once out of it.
    go(&mut world, id, at(5, 16));
    let shown = |event: &GameEvent| matches!(event, GameEvent::Effect { effect: VORTEX, .. });
    let ended = |event: &GameEvent| matches!(event, GameEvent::EffectEnded { .. });
    let events = world.take_events();
    assert_eq!(events.iter().filter(|it| shown(it)).count(), 2);
    go(&mut world, id, at(5, 2));
    let events = world.take_events();
    assert_eq!(events.iter().filter(|it| ended(it)).count(), 2);
    go(&mut world, id, at(5, 19));
    assert_eq!(world.part_view(id, 10).unwrap().found, [at(5, 20)]);
    assert!(!world.has_discovered(id, 10));
    go(&mut world, id, at(5, 20));
    assert_eq!(world.part_view(id, 10).unwrap().found.len(), 1);
}

#[test]
fn a_whole_area_gives_its_rewards_once() {
    let mut world = world();
    world.open_atlas();
    let id = explorer(&mut world, &[]);
    let speed = |world: &World| world.creature(id).unwrap().pace();
    // Out of it first, for its pace to be known.
    go(&mut world, id, at(30, 2));
    go(&mut world, id, at(10, 2));
    let before = speed(&world);
    go(&mut world, id, at(5, 20));
    world.take_events();
    go(&mut world, id, at(10, 20));
    let told = texts(&mut world);
    assert!(
        told.iter().any(|it| it == "Go and find Charos."),
        "{told:?}"
    );
    assert_eq!(world.areas_discovered(id), 1);
    assert_eq!((world.area_share(id, 1), world.area_share(id, 2)), (100, 0));
    assert!(has_achievement(&world, id, 1));
    // It is faster there, and nowhere else.
    assert_eq!(world.explorer_speed(id), 100);
    assert_eq!(speed(&world), before + 100);
    go(&mut world, id, at(30, 2));
    assert_eq!(speed(&world), before);
    // A part of the next one is not all of it.
    go(&mut world, id, at(25, 20));
    go(&mut world, id, at(30, 20));
    assert_eq!(world.area_share(id, 2), 50);
    assert_eq!(world.areas_discovered(id), 1);
}

#[test]
fn what_was_found_is_kept() {
    let mut world = world();
    let kept = [
        ("cyclopedia-map.completed", "20,10,x,20"),
        (
            "cyclopedia-map.points-21",
            "145,120,7,1;150,120,7,0;155,120,7,0",
        ),
    ];
    let id = explorer(&mut world, &kept);
    assert_eq!(world.areas_discovered(id), 1);
    assert!(has_achievement(&world, id, 1));
    assert_eq!(world.part_view(id, 21).unwrap().found, [at(45, 20)]);
    go(&mut world, id, at(50, 20));
    assert!(world.has_discovered(id, 21));
    assert_eq!(world.explorer_speed(id), 105);
    let player = world.creature(id).unwrap().player().unwrap();
    let done = player.data.get("cyclopedia-map.completed");
    assert_eq!(done, Some(&Data::Text("10,20,21".into())));
    assert_eq!(player.data.get("cyclopedia-map.points-21"), None);
}

#[test]
fn a_part_can_begin_again_but_not_a_finished_one() {
    let mut world = world();
    let kept = [("cyclopedia-map.completed", "10")];
    let id = explorer(&mut world, &kept);
    go(&mut world, id, at(25, 20));
    assert_eq!(world.part_view(id, 20).unwrap().found.len(), 1);
    // From where none is near.
    go(&mut world, id, at(25, 2));
    world.reset_part(id, 20);
    assert_eq!(world.part_view(id, 20).unwrap().found.len(), 0);
    world.reset_part(id, 10);
    assert!(world.has_discovered(id, 10));
    // What does not exist changes nothing.
    world.reset_part(id, 999);
    world.donate(id, 999, 10);
    assert_eq!(world.part_view(id, 999), None);
}

#[test]
fn the_area_with_most_gold_is_faster_until_the_next_day() {
    let mut world = world();
    let births = |x| Spawn {
        name: "Rat".into(),
        position: at(x, 5),
        seconds: 60,
        others: Vec::new(),
    };
    world.populate(&[births(5), births(35)]);
    world.open_atlas();
    let id = explorer(&mut world, &[]);
    go(&mut world, id, at(58, 28));
    let bank = |world: &World| world.bank(id);
    world.donate(id, 1, 0);
    world.donate(id, 1, 900);
    world.donate(id, 2, 1_100);
    assert_eq!((bank(&world), world.donated(2)), (3_000, 1_100));
    assert!(has_achievement(&world, id, 2));
    world.donate(id, 2, 9_000);
    assert_eq!((bank(&world), world.donated(2)), (3_000, 1_100));
    assert!(!world.is_improved(2));
    // Over the server save of the next morning.
    live_to(&mut world, 23 * 3_600_000);
    assert!(world.is_improved(2) && !world.is_improved(1));
    assert_eq!((world.donated(1), world.donated(2)), (900, 0));
    world.donate(id, 2, 100);
    assert_eq!(bank(&world), 3_000);
    // Monsters return sooner there, as nobody is near.
    for x in [5, 35] {
        let rat = world.creatures_at(at(x, 5)).next().unwrap();
        let strike = Strike {
            blow: Blow {
                amount: Some((500, 500)),
                ..Blow::default()
            },
            ..Strike::default()
        };
        world.strike(None, Aim::Creature(rat), &strike);
    }
    while let Some(trigger) = world.take_trigger() {
        if let Trigger::Death { id, .. } = trigger {
            world.bury(id);
        }
    }
    let count = |world: &World| [5, 35].map(|x| world.creatures_at(at(x, 5)).count());
    assert_eq!(count(&world), [0, 0]);
    live_to(&mut world, 23 * 3_600_000 + 45_000);
    assert_eq!(count(&world), [0, 1]);
}

#[test]
fn the_day_goes_on_after_the_server_opens_again() {
    let mut world = world();
    let day = first_day();
    world.data.set("cyclopedia-map.day", Some(Data::Whole(day)));
    let areas = Data::Text("2".into());
    world.data.set("cyclopedia-map.improved", Some(areas));
    world.open_atlas();
    assert!(world.is_improved(2) && !world.is_improved(1));
}

#[test]
fn creatures_are_common_or_rare() {
    let mut world = world();
    let births = |x| Spawn {
        name: "Rat".into(),
        position: at(x, 5),
        seconds: 60,
        others: Vec::new(),
    };
    world.populate(&[births(2), births(5), births(35)]);
    world.open_atlas();
    assert_eq!(world.creatures_in(10), [(21, Occurrence::Common)]);
    assert_eq!(world.creatures_in(20), [(21, Occurrence::Rare)]);
    assert!(world.creatures_in(21).is_empty());
}

#[test]
fn raids_are_told_to_who_discovered_the_area() {
    let mut world = world();
    world.open_atlas();
    let id = explorer(&mut world, &[("cyclopedia-map.completed", "10")]);
    news(&mut world);
    let raid = |x, starts_at| MapRaid {
        place: at(x, 5),
        is_running: false,
        starts_at: Some(NOON + starts_at),
    };
    world.set_map_raid("near", Some(raid(5, 30 * 60)));
    world.set_map_raid("far", Some(raid(35, 30 * 60)));
    live_to(&mut world, 10_000);
    assert_eq!(news(&mut world), [MapNews::AreaRaids(1, 1)]);
    live_to(&mut world, 20 * 60_000);
    assert_eq!(news(&mut world), [MapNews::PartRaids(10, 1)]);
    // Everyone sees one that goes on.
    let on = MapRaid {
        is_running: true,
        ..raid(35, 0)
    };
    world.set_map_raid("near", None);
    world.set_map_raid("far", Some(on));
    live_to(&mut world, 20 * 60_000 + 10_000);
    let place = at(35, 5);
    assert_eq!(
        news(&mut world),
        [
            MapNews::Raid { place, is_on: true },
            MapNews::AreaRaids(1, 0),
            MapNews::PartRaids(10, 0)
        ]
    );
    world.set_map_raid("far", None);
    live_to(&mut world, 60 * 60_000);
    assert_eq!(
        news(&mut world),
        [MapNews::Raid {
            place,
            is_on: false
        }]
    );
    assert!(world.creature(id).is_some());
}
