// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Spells of knights and paladins, and the magic shield, cast through the own scripts.
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{fs, path::PathBuf};

use common::{Game, own_scripts};
use kinetix_core::{Direction, ItemPlace, Position, StoredItem};
use kinetix_data::{
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{CreatureId, MonsterKind, Player, World, experience_for_level};
use kinetix_lua::Folders;

const GRASS: u16 = 100;
const SWORD: u16 = 101;
const BOW: u16 = 102;
const HEALTH: u32 = 1_000_000;

const ITEMS: &str = r#"<items>
<item id="101" name="sword"><attribute key="weaponType" value="sword"/><attribute key="attack" value="50"/></item>
<item id="102" name="bow"><attribute key="weaponType" value="distance"/><attribute key="ammoType" value="arrow"/><attribute key="attack" value="10"/></item>
</items>"#;

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

/// The tester stands in the middle of a field, facing north.
fn game(vocation: u8, level: u32, weapon: Option<u16>) -> Game {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, ground);
    for id in [SWORD, BOW] {
        let weapon = ItemType {
            takeable: true,
            wear: Some(kinetix_data::items::Wear::Slot(6)),
            ..ItemType::default()
        };
        types.insert(id, weapon);
    }
    types.apply_xml(ITEMS.as_bytes()).unwrap();
    let tiles: Vec<_> = (0..81)
        .map(|n| RawTile {
            position: at(n % 9, n / 9),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    world.choose_luck(3);
    world.define_monster(MonsterKind {
        name: "Dummy".into(),
        max_health: HEALTH,
        ..MonsterKind::default()
    });
    let game = Game::new(world, at(4, 4));
    // The spells need the bridge, which starts only with a folder of Canary.
    let ported = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join("knight_paladin_spells");
    fs::create_dir_all(ported.join("monsters")).unwrap();
    fs::create_dir_all(ported.join("npcs/lib")).unwrap();
    fs::write(ported.join("npcs/lib/none.lua"), "").unwrap();
    fs::write(ported.join("settings.toml"), "houseBuyLevel = 100").unwrap();
    game.load(&Folders {
        own: own_scripts(),
        ported: Some(ported),
    });
    change(&game, |player| {
        player.vocation = vocation;
        player.level = level;
        player.experience = experience_for_level(level);
        player.premium_until = u32::MAX;
        player.magic.level = 30;
    });
    {
        let mut world = game.world.borrow_mut();
        let items = weapon.map(|type_id| StoredItem {
            id: 1,
            place: ItemPlace::Body(6),
            type_id,
            count: 1,
            attributes: None,
        });
        world.equip(game.player, items.into_iter().collect());
        world.refresh_limits(game.player);
        world.give_mana(game.player, 1_000_000, None);
        world.turn(game.player, Direction::North);
    }
    game.engine.settle(game.now);
    game.events();
    game
}

fn change(game: &Game, change: impl FnOnce(&mut Player)) {
    let mut world = game.world.borrow_mut();
    let creature = world.creature_mut(game.player).unwrap();
    change(creature.player_mut().unwrap());
}

fn dummy(game: &Game, position: Position) -> CreatureId {
    let mut world = game.world.borrow_mut();
    let id = world.create_monster("Dummy", position, None, true).unwrap();
    drop(world);
    game.engine.settle(game.now);
    id
}

fn lost(game: &Game, id: CreatureId) -> u32 {
    HEALTH - game.world.borrow().creature(id).unwrap().health()
}

fn say(game: &mut Game, words: &str) -> Vec<String> {
    game.now += 60_000;
    game.world.borrow_mut().set_time(game.now);
    game.events();
    assert!(game.engine.say(game.player, words, game.now));
    game.engine.settle(game.now);
    game.told()
}

fn mana(game: &Game) -> u32 {
    let world = game.world.borrow();
    world.creature(game.player).unwrap().player().unwrap().mana
}

#[test]
fn weapon_spells_ask_for_the_weapon_of_the_vocation() {
    for (words, vocation, weapon, cast) in [
        ("exori dir moe", 7, Some(BOW), true),
        ("exori dir moe", 7, Some(SWORD), false),
        ("exori dir moe", 7, None, false),
        ("exori", 8, Some(SWORD), true),
        ("exori", 8, Some(BOW), false),
    ] {
        let mut game = game(vocation, 200, weapon);
        let before = mana(&game);
        let told = say(&mut game, words);
        assert_eq!(mana(&game) < before, cast, "{words} {weapon:?}: {told:?}");
    }
}

#[test]
fn ethereal_spears_scale_with_distance_fighting_and_not_with_the_hand() {
    for words in ["exori infir con", "exori con", "exori gran con"] {
        for weapon in [None, Some(SWORD), Some(BOW)] {
            let mut game = game(7, 100, weapon);
            change(&game, |player| player.skills[4].level = 120);
            let target = dummy(&game, at(4, 2));
            game.world.borrow_mut().attack(game.player, Some(target));
            say(&mut game, words);
            // Skill 10, as the sword and the bare hands have, would not reach this.
            assert!(lost(&game, target) >= 55, "{words} {weapon:?}");
        }
    }
}

#[test]
fn the_augmented_front_sweep_reaches_the_tiles_beside() {
    // Every slice of the wheel filled.
    const FULL: [u16; 36] = [
        200, 150, 100, 100, 150, 200, 150, 100, 75, 75, 100, 150, 100, 75, 50, 50, 75, 100, 100,
        75, 50, 50, 75, 100, 150, 100, 75, 75, 100, 150, 200, 150, 100, 100, 150, 200,
    ];
    for augmented in [false, true] {
        let mut game = game(8, 5000, Some(SWORD));
        if augmented {
            game.world
                .borrow_mut()
                .apply_wheel(game.player, &FULL, [None; 8]);
            game.engine.settle(game.now);
        }
        let ahead = dummy(&game, at(3, 3));
        let beside = [dummy(&game, at(3, 4)), dummy(&game, at(5, 4))];
        let behind = dummy(&game, at(4, 5));
        let told = say(&mut game, "exori min");
        assert!(lost(&game, ahead) > 0, "{told:?}");
        for side in beside {
            assert_eq!(lost(&game, side) > 0, augmented, "{told:?}");
        }
        assert_eq!(lost(&game, behind), 0);
    }
}

#[test]
fn holy_flash_draws_its_hits_at_each_cast() {
    let mut game = game(7, 100, None);
    let mut seen = Vec::new();
    for which in [1, 5] {
        game.draw(which);
        let target = dummy(&game, at(4, 2));
        game.world.borrow_mut().attack(game.player, Some(target));
        say(&mut game, "utori san");
        let mut world = game.world.borrow_mut();
        // Only the spell is counted.
        world.attack(game.player, None);
        for _ in 0..40 {
            game.now += 3_000;
            world.set_time(game.now);
            while world.take_due(game.now) {}
        }
        drop(world);
        seen.push(lost(&game, target));
        game.world.borrow_mut().remove_creature(target);
    }
    assert_eq!(seen, [7 * 20, 11 * 20]);
}

#[test]
fn a_magic_shield_holds_as_much_as_level_and_magic_say() {
    for (level, holds) in [(100, 1270), (1000, 8210)] {
        let mut game = game(5, level, None);
        say(&mut game, "utamo vita");
        let world = game.world.borrow();
        let (_, whole) = world.magic_shield(game.player).unwrap();
        let most = world
            .creature(game.player)
            .unwrap()
            .player()
            .unwrap()
            .max_mana;
        assert_eq!(whole, holds.min(most), "level {level}, mana {most}");
    }
}
