// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The quest log and the missions a player keeps in sight.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use kinetix_core::{Data, Position};
use kinetix_data::{items::ItemTypes, map::BaseMap, quests::Words};
use kinetix_game::{Creature, CreatureId, CreatureKind, Feat, GameEvent, Mission, Quest, World};

/// The numbers the quest below follows.
const START: i64 = 10;
const SEARCH: i64 = 11;
const FIGHT: i64 = 12;

fn mission(number: u16, name: &str, key: i64, to: i64) -> Mission {
    Mission {
        number,
        name: name.into(),
        key,
        from: 1,
        to,
        words: Words::default(),
    }
}

fn quests() -> Vec<Quest> {
    let search = [
        mission(1, "Search", SEARCH, 3),
        mission(2, "Fight", FIGHT, 1),
    ];
    let other = [mission(3, "Alone", 20, 2)];
    vec![
        Quest {
            name: "Lost Ring".into(),
            key: START,
            from: 1,
            missions: search.into(),
        },
        Quest {
            name: "Other".into(),
            key: 20,
            from: 1,
            missions: other.into(),
        },
    ]
}

fn start() -> (World, CreatureId) {
    let mut world = World::new(BaseMap::default(), ItemTypes::default());
    assert!(world.set_quests(quests()).is_empty());
    world.set_time(1_000);
    let mut creature = Creature::new("Hero", Position::new(100, 100, 7), 150);
    creature.kind = CreatureKind::Player(Box::default());
    let id = world.add_creature(creature);
    (world, id)
}

/// Sets one of the numbers as scripts do, and what the player heard.
fn set(world: &mut World, id: CreatureId, key: i64, value: i64) -> (usize, Vec<(String, bool)>) {
    let name = format!("storage.{key}");
    let player = world.creature_mut(id).unwrap().player_mut().unwrap();
    let before = player.data.get(&name).and_then(Data::whole).unwrap_or(-1);
    player.data.set(&name, Some(Data::Whole(value)));
    world.take_events();
    world.note_quest(id, key, before, (true, true));
    let (mut told, mut feats) = (0, Vec::new());
    for event in world.take_events() {
        match event {
            GameEvent::Feat {
                feat: Feat::Quest { name, is_done },
                ..
            } => feats.push((name.to_string(), is_done)),
            GameEvent::Told { text, .. } if text.contains("questlog") => told += 1,
            _ => {}
        }
    }
    (told, feats)
}

fn tracked(world: &World, id: CreatureId) -> Vec<u16> {
    let (_, missions) = world.tracked_missions(id);
    missions.iter().map(|it| it.number).collect()
}

#[test]
fn a_quest_begins_goes_on_and_ends() {
    let (mut world, id) = start();
    assert!(world.quest_log(id).is_empty());
    let begun = vec![("Lost Ring".to_owned(), false)];
    assert_eq!(set(&mut world, id, START, 1), (1, begun));
    assert_eq!(world.quest_log(id), [(1, "Lost Ring", false)]);
    assert!(world.quest_line(id, 1).is_empty());

    // Said once, however many numbers change at the same moment.
    assert_eq!(set(&mut world, id, SEARCH, 1), (0, vec![]));
    world.set_time(2_000);
    assert_eq!(set(&mut world, id, SEARCH, 2), (1, vec![]));
    let line = world.quest_line(id, 1);
    assert_eq!((line.len(), line[0].number, line[0].is_done), (1, 1, false));

    world.set_time(3_000);
    set(&mut world, id, SEARCH, 3);
    let ended = vec![("Lost Ring".to_owned(), true)];
    assert_eq!(set(&mut world, id, FIGHT, 1).1, ended);
    assert_eq!(world.quest_log(id), [(1, "Lost Ring", true)]);
    // The same value again is no news.
    world.set_time(4_000);
    assert_eq!(set(&mut world, id, FIGHT, 1), (0, vec![]));
}

#[test]
fn missions_enter_and_leave_the_sight_of_the_player() {
    let (mut world, id) = start();
    set(&mut world, id, START, 1);
    // Nothing that it does not know, whatever the client asks for.
    world.track_missions(id, &[1, 3, 999], true, true);
    assert!(tracked(&world, id).is_empty());
    set(&mut world, id, SEARCH, 1);
    assert_eq!(tracked(&world, id), [1]);
    set(&mut world, id, 20, 1);
    assert_eq!(tracked(&world, id), [1, 3]);

    // What was completed is seen for a while more.
    set(&mut world, id, SEARCH, 3);
    assert_eq!(tracked(&world, id), [3, 1]);
    let until = world.now() + 5_000;
    while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
        world.take_due(next);
    }
    assert_eq!(tracked(&world, id), [3]);

    world.track_missions(id, &[], false, false);
    set(&mut world, id, FIGHT, 1);
    assert!(tracked(&world, id).is_empty());
}

#[test]
fn a_mission_number_used_twice_is_noticed() {
    let mut twice = quests();
    twice[1].missions[0].number = 1;
    let mut world = World::new(BaseMap::default(), ItemTypes::default());
    assert_eq!(world.set_quests(twice).len(), 1);
}
