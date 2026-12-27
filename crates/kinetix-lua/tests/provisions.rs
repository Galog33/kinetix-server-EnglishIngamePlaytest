// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Ladders, food and potions next to scripts: in a small world, and with all
//! the content on the real map:
//!
//! `cargo test --release -p kinetix-lua --test provisions -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{fs, fs::File};

use common::{Game, own_scripts};
use kinetix_core::{Position, Spot};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Role},
    map::BaseMap,
    otbm::{RawDetails, RawItem, RawTile},
};
use kinetix_game::{Ailment, UseOn, World};
use kinetix_lua::Folders;

const ITSELF: UseOn = UseOn::Itself { window: 0 };
const FLOOR: u16 = 100;
const LADDER: u16 = 101;
const HAM: u16 = 3582;
const CLOSED: u16 = 77;

fn at(x: u16, y: u16, z: u8) -> Position {
    Position::new(100 + x, 100 + y, z)
}

/// Two floors with a ladder at (2, 2) and one marked at (4, 2).
fn game() -> Game {
    let mut types = ItemTypes::default();
    types.insert(
        FLOOR,
        ItemType {
            layer: Layer::Ground,
            ground_speed: 150,
            ..ItemType::default()
        },
    );
    types.insert(
        LADDER,
        ItemType {
            layer: Layer::Bottom,
            role: Role::Ladder,
            ..ItemType::default()
        },
    );
    types.insert(
        HAM,
        ItemType {
            extra: Extra::Count,
            takeable: true,
            ..ItemType::default()
        },
    );
    let marked = RawDetails {
        action_id: CLOSED,
        ..RawDetails::default()
    };
    let mut tiles = Vec::new();
    for z in [6, 7] {
        for n in 0..49 {
            let here = (n % 7, n / 7);
            let plain = |type_id| RawItem {
                type_id,
                details: None,
            };
            let mut items = vec![plain(FLOOR)];
            if z == 7 && here == (2, 2) {
                items.push(plain(LADDER));
            }
            if z == 7 && here == (4, 2) {
                items.push(RawItem {
                    type_id: LADDER,
                    details: Some(Box::new(marked.clone())),
                });
            }
            tiles.push(RawTile {
                position: at(here.0, here.1, z),
                items,
                ..RawTile::default()
            });
        }
    }
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let ham = r#"<food id="3582" seconds="360" says="Chomp."/>"#;
    world.provisions.read_foods(ham).unwrap();
    Game::new(world, at(3, 3, 7))
}

#[test]
fn a_script_that_declines_is_obeyed() {
    let mut game = game();
    game.run(&format!(
        "on.use({{ action_id = {CLOSED}, run = function() return false end }})"
    ));
    game.use_at(at(4, 2, 7), LADDER, ITSELF);
    assert_eq!(game.position(), at(3, 3, 7));
    assert_eq!(game.told(), ["You cannot use this object."]);
    // The others are as usual.
    game.use_at(at(2, 2, 7), LADDER, ITSELF);
    assert_eq!(game.position(), at(2, 3, 6));
}

#[test]
fn a_script_about_a_food_is_asked_in_its_place() {
    let mut game = game();
    game.lay(HAM, 2, at(3, 3, 7));
    game.use_at(at(3, 3, 7), HAM, ITSELF);
    assert_eq!(game.world.borrow().food_left(game.player), 360);
    game.run(&format!(
        "on.use({{ type = {HAM}, run = function(use) use.player:refuse('Not now.') return true end }})"
    ));
    game.told();
    game.use_at(at(3, 3, 7), HAM, ITSELF);
    assert_eq!(game.told(), ["Not now."]);
    assert_eq!(game.world.borrow().food_left(game.player), 360);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_content_leaves_them_to_the_engine() {
    const GRATE: u16 = 435;
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let list = |path: &str| fs::read_to_string(own_scripts().join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(list("items/items.xml").as_bytes()).unwrap();
    let map = File::open(content.join("world/otservbr.otbm")).unwrap();
    let map = BaseMap::load(map, &types).unwrap();
    let mut ladders = Vec::new();
    for (position, tile) in map.tiles() {
        for item in tile.items() {
            let is_ladder = types.get(item.type_id).unwrap().role == Role::Ladder;
            // The marked ones have scripts of their own.
            let marked = item
                .details
                .is_some_and(|it| it.action_id | it.unique_id != 0);
            if (is_ladder || item.type_id == GRATE) && !marked {
                ladders.push((position, item.type_id));
            }
        }
    }
    let mut world = World::new(map, types);
    world.number_items_from(1_000);
    world
        .provisions
        .read_foods(&list("items/foods.xml"))
        .unwrap();
    world
        .provisions
        .read_potions(&list("items/potions.xml"))
        .unwrap();

    // Each one has somewhere to lead to.
    let ups = ladders.iter().copied().filter(|it| it.1 != GRATE);
    let (open, closed): (Vec<(Position, u16)>, Vec<_>) =
        ups.partition(|it| world.top_of_ladder(it.0).is_some());
    let south = open
        .iter()
        .filter(|it| world.top_of_ladder(it.0) == it.0.offset(0, 1, -1));
    println!(
        "{} ladders lead up, {} to the south; closed: {closed:?}",
        open.len(),
        south.count()
    );
    assert!(open.len() > 1_000 && closed.len() * 20 < open.len());

    let mut game = Game::new(world, Position::new(32_369, 32_241, 7));
    let report = game
        .engine
        .load(&Folders {
            own: own_scripts(),
            ported: Some(content.clone()),
            festivals: false,
        })
        .unwrap();
    assert!(report.broken.len() < 5, "{:#?}", report.broken);
    game.engine.startup(game.now);
    // The staff may drink everything.
    game.world
        .borrow_mut()
        .creature_mut(game.player)
        .unwrap()
        .player_mut()
        .unwrap()
        .rank = 6;
    game.run("assert(world.players()[1]:give(2854))");
    let (foods, potions): (Vec<_>, Vec<_>) = {
        let provisions = &game.world.borrow().provisions;
        (
            provisions.foods.keys().copied().collect(),
            provisions.potions.keys().copied().collect(),
        )
    };
    let mut kept = Vec::new();
    for type_id in foods.into_iter().chain(potions) {
        let aimed = {
            let mut world = game.world.borrow_mut();
            world.cure(game.player, Ailment::Regeneration);
            let kind = world.item_types().get(type_id);
            kind.unwrap_or_else(|| panic!("no item {type_id}")).aimed
        };
        let before = game.carried(type_id);
        game.run(&format!("assert(world.players()[1]:give({type_id}))"));
        let on = if aimed {
            UseOn::Creature(game.player)
        } else {
            ITSELF
        };
        game.now += 2_000;
        game.use_from(Spot::Body(0), 0, type_id, on);
        if game.carried(type_id) != before {
            kept.push((type_id, game.told()));
        }
        game.told();
    }
    assert!(kept.is_empty(), "{kept:#?}");

    let (ladder, type_id) = ladders.iter().copied().find(|it| it.1 != GRATE).unwrap();
    let top = game.world.borrow().top_of_ladder(ladder).unwrap();
    game.place(ladder);
    game.use_at(ladder, type_id, ITSELF);
    assert_eq!(game.position(), top);
}
