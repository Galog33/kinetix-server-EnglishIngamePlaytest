// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Virtues, stances, party spells and item augments, by the scripts and items
//! the server runs:
//!
//! `cargo test -p kinetix-lua --test audit_monk_scripts -- --ignored`
#![allow(
    clippy::unwrap_used,
    clippy::indexing_slicing,
    clippy::field_reassign_with_default
)]

mod common;

use std::fs;

use common::Game;
use kinetix_core::{ItemPlace, Position, StoredItem};
use kinetix_data::{
    items::ItemTypes,
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Creature, CreatureKind, Player, World};
use kinetix_lua::Folders;

fn at(x: u16) -> Position {
    Position::new(1_000 + x, 1_005, 7)
}

fn hero(player: &mut Player, vocation: u8) {
    player.vocation = vocation;
    player.level = 600;
    player.premium_until = u32::MAX;
    player.capacity = 100_000_000;
    player.max_mana = 100_000;
    player.mana = 100_000;
    for skill in &mut player.skills {
        skill.level = 100;
    }
}

/// The player, of this vocation, on a strip of grass.
fn game(vocation: u8) -> Game {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let tiles: Vec<_> = (0..16)
        .map(|x| RawTile {
            position: at(x),
            items: vec![RawItem {
                type_id: 106,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    for list in ["outfits", "mounts", "familiars"] {
        let text = String::from_utf8(read(&format!("items/{list}.toml"))).unwrap();
        world.wardrobe.read(&text).unwrap();
    }
    let game = Game::new(world, at(5));
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap().player_mut();
        hero(player.unwrap(), vocation);
    }
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    let report = game.engine.load(&folders).unwrap();
    assert_eq!(report.broken, Vec::<String>::new());
    game
}

fn cast(game: &mut Game, words: &str) {
    game.live(40_000);
    assert!(
        game.engine.say(game.player, words, game.now),
        "{words}: {:?}",
        game.told()
    );
    game.engine.settle(game.now);
}

#[test]
#[ignore = "needs the content of the server"]
fn justice_follows_serenity_and_ends_with_another_virtue() {
    let mut game = game(10);
    let fist = |game: &Game| game.world.borrow().skill_level(game.player, 0);
    cast(&mut game, "utito virtu");
    assert_eq!(fist(&game), 116);
    cast(&mut game, "utura tio");
    assert_eq!(fist(&game), 100);
}

#[test]
#[ignore = "needs the content of the server"]
fn stances_count_all_of_the_skill() {
    let mut game = game(7);
    let distance = |game: &Game| game.world.borrow().skill_level(game.player, 4);
    cast(&mut game, "utori con");
    assert_eq!(distance(&game), 132);
    cast(&mut game, "utori con");
    assert_eq!(distance(&game), 100);
}

#[test]
#[ignore = "needs the content of the server"]
fn train_party_trains_the_fists_too() {
    let mut game = game(8);
    let monk = {
        let mut world = game.world.borrow_mut();
        let mut player = Player::default();
        hero(&mut player, 10);
        player.character = 8;
        let mut creature = Creature::new("Monk", at(6), 100);
        creature.kind = CreatureKind::Player(Box::new(player));
        let monk = world.add_creature(creature);
        world.invite(game.player, monk);
        world.join_party(monk, game.player);
        monk
    };
    cast(&mut game, "utito mas sio");
    assert_eq!(game.world.borrow().skill_level(monk, 0), 103);
}

#[test]
#[ignore = "needs the content of the server"]
fn sanguine_legs_augment_fierce_berserk() {
    let game = game(8);
    let mut world = game.world.borrow_mut();
    world.equip(
        game.player,
        vec![StoredItem {
            id: 1,
            place: ItemPlace::Body(7),
            type_id: 43_876,
            count: 1,
            attributes: None,
        }],
    );
    assert_eq!(
        world.equipment_spell_augment(game.player, "Fierce Berserk", "critical extra damage"),
        800
    );
}
