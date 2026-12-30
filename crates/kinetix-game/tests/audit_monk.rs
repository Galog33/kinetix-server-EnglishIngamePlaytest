// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Harmony and virtues of monks, the skills of stances and what the wheel
//! teaches.
#![allow(clippy::unwrap_used, clippy::cast_possible_truncation)]

use kinetix_core::Position;
use kinetix_data::{
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Creature, CreatureId, CreatureKind, Player, Poise, Virtue, World};

fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let tiles: Vec<_> = (0..25)
        .map(|n| RawTile {
            position: Position::new(100 + n % 5, 100 + n / 5, 7),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let map = BaseMap::from_tiles(&tiles, &types).unwrap();
    let mut world = World::new(map, types);
    world.choose_luck(7);
    world
}

fn someone(world: &mut World, name: &str, vocation: u8, x: u16) -> CreatureId {
    let mut player = Player::default();
    player.level = 200;
    player.vocation = vocation;
    player.character = u32::from(x);
    for skill in &mut player.skills {
        skill.level = 100;
    }
    let mut creature = Creature::new(name, Position::new(x, 100, 7), 10_000);
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn health(world: &World, id: CreatureId) -> u32 {
    world.creature(id).unwrap().health()
}

#[test]
fn harmony_doubles_with_each_charge() {
    let mut world = world();
    let monk = someone(&mut world, "Monk", 10, 100);
    // At level 200 the base is 8%.
    for (charges, bonus) in [(1, 1.08), (1, 1.16), (1, 1.32), (1, 1.64), (1, 2.28)] {
        world.build_harmony(monk, charges);
        assert!((world.harmony_bonus(monk) - bonus).abs() < 1e-9);
    }
    // Serene, the virtue doubles it: 256% with all five.
    world.set_virtue(monk, Virtue::Harmony);
    assert!((world.harmony_bonus(monk) - 3.56).abs() < 1e-9);
}

#[test]
fn justice_and_stances_raise_all_of_a_skill() {
    let mut world = world();
    let monk = someone(&mut world, "Monk", 10, 100);
    let fist = world.skill_level(monk, 0);
    world.set_virtue(monk, Virtue::Justice);
    assert_eq!(world.skill_level(monk, 0), fist + fist * 16 / 100);
    world.set_virtue(monk, Virtue::Sustain);
    assert_eq!(world.skill_level(monk, 0), fist);

    let knight = someone(&mut world, "Knight", 8, 102);
    for (stance, skill, percent) in [
        (Poise::RAGES, 2, 25),
        (Poise::PROTECTS, 5, 30),
        (Poise::AIMS, 4, 32),
    ] {
        let before = world.skill_level(knight, skill);
        world.set_poise(knight, stance, true);
        assert_eq!(
            world.skill_level(knight, skill),
            before + before * percent / 100
        );
        world.set_poise(knight, stance, false);
        assert_eq!(world.skill_level(knight, skill), before);
    }
}

#[test]
fn harmony_heals_the_weakest_companion_too_and_sustain_adds_to_it() {
    let healed = |virtue| {
        let mut world = world();
        let monk = someone(&mut world, "Monk", 10, 100);
        let weak = someone(&mut world, "Weak", 8, 102);
        let strong = someone(&mut world, "Strong", 8, 103);
        for other in [weak, strong] {
            world.invite(monk, other);
            world.join_party(other, monk);
        }
        world.set_virtue(monk, virtue);
        world.set_health(monk, 5_000);
        world.set_health(weak, 1_000);
        world.set_health(strong, 8_000);
        world.build_harmony(monk, 1);
        assert_eq!(health(&world, strong), 8_000);
        (health(&world, monk) - 5_000, health(&world, weak) - 1_000)
    };
    let (own, friend) = healed(Virtue::None);
    assert!(own > 0);
    assert_eq!(own, friend);
    // Serene, as 6 and more are not around it: 70% more.
    let (sustained, _) = healed(Virtue::Sustain);
    assert_eq!(sustained, (own * 170 + 50) / 100);
}

#[test]
fn great_death_beam_is_not_a_lesson_of_the_wheel() {
    let mut world = world();
    let sorcerer = someone(&mut world, "Sorcerer", 5, 100);
    assert_eq!(world.taught_by_wheel(sorcerer, 260), None);
}
