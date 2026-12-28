// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Fights on a chosen difficulty, and in places that make them worse.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use kinetix_core::{Element, Position};
use kinetix_data::{
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Aim, Blight, Blow, Creature, CreatureId, CreatureKind, Heeds, MonsterKind, Player, Strike,
    Trial, Trigger, World,
};

const HEALTH: u32 = 1_000_000;

fn at(x: u16) -> Position {
    Position::new(100 + x, 100, 7)
}

/// A corridor whose second half is the room of a boss.
fn world() -> (World, usize) {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let tiles: Vec<_> = (0..20)
        .map(|x| RawTile {
            position: at(x),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.choose_luck(1);
    let room = world.add_region();
    world.region_mut(room).unwrap().mark(at(10), at(19), true);
    world.define_monster(MonsterKind {
        name: "Boss".into(),
        description: "a boss".into(),
        max_health: HEALTH,
        ..MonsterKind::default()
    });
    (world, room)
}

fn player(world: &mut World, name: &str, position: Position) -> CreatureId {
    let mut creature = Creature::new(name, position, HEALTH);
    let mut player = Player::default();
    player.level = 100;
    player.experience = kinetix_game::experience_for_level(100);
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn boss(world: &mut World, x: u16) -> CreatureId {
    world.create_monster("boss", at(x), None, true).unwrap()
}

fn health(world: &World, id: CreatureId) -> u32 {
    world.creature(id).unwrap().health()
}

fn hit(world: &mut World, by: CreatureId, on: CreatureId, element: Element) -> u32 {
    let strike = Strike {
        blow: Blow {
            amount: Some((100, 100)),
            element,
            ..Blow::default()
        },
        ..Strike::default()
    };
    let before = health(world, on);
    world.strike(Some(by), Aim::Creature(on), &strike);
    before - health(world, on)
}

const HARD: Trial = Trial {
    harm: 150,
    health: 200,
};

#[test]
fn monsters_hit_harder_only_in_the_room() {
    let (mut world, room) = world();
    let hero = player(&mut world, "Hero", at(12));
    let outside = player(&mut world, "Outside", at(2));
    let foe = boss(&mut world, 13);
    let usual = hit(&mut world, foe, hero, Element::Fire);
    world.set_trial(room, Some(HARD));
    assert_eq!(hit(&mut world, foe, hero, Element::Fire), usual * 3 / 2);
    assert_eq!(hit(&mut world, foe, outside, Element::Fire), usual);
    // The part of the health that agony takes is the same for everyone.
    assert_eq!(hit(&mut world, foe, hero, Element::Agony), usual);
    world.set_trial(room, None);
    assert_eq!(hit(&mut world, foe, hero, Element::Fire), usual);
}

#[test]
fn only_monsters_that_appear_there_are_tougher() {
    let (mut world, room) = world();
    let early = boss(&mut world, 11);
    world.set_trial(room, Some(HARD));
    let (late, outside) = (boss(&mut world, 14), boss(&mut world, 3));
    let hero = player(&mut world, "Hero", at(16));
    let helper = world
        .create_monster("boss", at(17), Some(hero), true)
        .unwrap();
    assert_eq!(health(&world, late), HEALTH * 2);
    assert_eq!(world.creature(late).unwrap().max_health(), HEALTH * 2);
    for id in [early, outside, helper] {
        assert_eq!(health(&world, id), HEALTH);
    }
    // Players do not get stronger against it.
    let easy = hit(&mut world, hero, outside, Element::Fire);
    assert_eq!(hit(&mut world, hero, late, Element::Fire), easy);
}

#[test]
fn a_blighted_player_suffers_more_from_all_but_players() {
    let (mut world, _) = world();
    let hero = player(&mut world, "Hero", at(2));
    let foe = boss(&mut world, 3);
    let usual = hit(&mut world, foe, hero, Element::Fire);
    let blight = Blight {
        name: "a taint".into(),
        experience: 0,
        again: 0,
        harm: 50,
    };
    world.set_blight(hero, Some(blight));
    assert_eq!(hit(&mut world, foe, hero, Element::Fire), usual * 3 / 2);
    assert_eq!(hit(&mut world, hero, foe, Element::Fire), usual);
    world.set_blight(hero, None);
    assert_eq!(hit(&mut world, foe, hero, Element::Fire), usual);
}

#[test]
fn sapping_takes_a_part_of_what_is_left_and_never_kills() {
    let (mut world, _) = world();
    let hero = player(&mut world, "Hero", at(2));
    world.sap(hero, 10);
    assert_eq!(health(&world, hero), HEALTH / 10 * 9);
    world.set_health(hero, 1);
    world.sap(hero, 100);
    assert_eq!(health(&world, hero), 1);
}

#[test]
fn only_creatures_that_are_followed_tell_each_step() {
    let (mut world, _) = world();
    let hero = player(&mut world, "Hero", at(2));
    let other = player(&mut world, "Other", at(6));
    let steps = |world: &mut World| {
        world.teleport(hero, at(4)).unwrap();
        world.teleport(other, at(8)).unwrap();
        let mut told = Vec::new();
        while let Some(trigger) = world.take_trigger() {
            if let Trigger::Stepped { id, from, to } = trigger {
                told.push((id, from, to));
            }
        }
        world.teleport(hero, at(2)).unwrap();
        world.teleport(other, at(6)).unwrap();
        while world.take_trigger().is_some() {}
        told
    };
    assert_eq!(steps(&mut world), []);
    world.heed(hero, Heeds::STEPS, true);
    assert_eq!(steps(&mut world), [(hero, at(2), at(4))]);
    world.heed(hero, Heeds::STEPS, false);
    assert_eq!(steps(&mut world), []);
}
