// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Breaking things with weapons: alone in a small world, and on the real map,
//! which needs the content:
//!
//! `cargo test --release -p kinetix-lua --test breaking -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing, clippy::panic)]

mod common;

use common::{Game, own_scripts};
use kinetix_core::{Position, Spot, Tenant};
use kinetix_data::{
    gear::{Arm, FightSkill, Gear},
    houses::HousePlan,
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{HouseList, UseOn, World};
use kinetix_lua::Folders;

const GRASS: u16 = 100;
const STONE: u16 = 103;
const BACKPACK: u16 = 2854;
const SPLASH: u16 = 2886;
const SWORD: u16 = 3264;
const BOW: u16 = 3350;
const CROWBAR: u16 = 3304;
const DRAWERS: u16 = 2434;
const TRASH: u16 = 3136;
const CRATE: u16 = 116;
const AMPHORA: u16 = 2904;
const WEB: u16 = 185;
const TORN: u16 = 189;
const BARRIER: u16 = 25_798;
const HOUSE: u32 = 7;

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

/// Where the things to break are; the player stands beside.
const SPOT: Position = Position {
    x: 103,
    y: 103,
    z: 7,
};

fn game(thing: u16) -> Game {
    let loose = ItemType::default();
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..loose
    };
    types.insert(GRASS, ground);
    let chest = ItemType {
        capacity: 20,
        extra: Extra::Container,
        ..loose
    };
    let standing = ItemType {
        layer: Layer::Bottom,
        fixed: true,
        blocks: true,
        ..loose
    };
    let carried = ItemType {
        takeable: true,
        ..loose
    };
    let fluid = ItemType {
        extra: Extra::Fluid,
        ..loose
    };
    let worn = ItemType {
        wear: Some(Wear::Slot(3)),
        takeable: true,
        ..chest
    };
    let weapon = ItemType {
        aimed: true,
        ..carried
    };
    for (id, kind) in [
        (DRAWERS, chest),
        (BACKPACK, worn),
        (STONE, carried),
        (CRATE, carried),
        (TRASH, carried),
        (3137, carried),
        (AMPHORA, fluid),
        (SPLASH, fluid),
        (WEB, standing),
        (TORN, standing),
        (BARRIER, standing),
        (SWORD, weapon),
        (BOW, weapon),
        (CROWBAR, weapon),
    ] {
        types.insert(id, kind);
    }
    for (id, arm, attack) in [
        (SWORD, Arm::Melee(FightSkill::Sword), 14),
        (CROWBAR, Arm::Melee(FightSkill::Club), 5),
        (BOW, Arm::Thrown, 50),
    ] {
        let gear = Gear {
            arm,
            attack,
            ..Gear::default()
        };
        types.set_gear(id, gear);
    }
    // The map leaves out what lies loose in houses.
    let stands = types.get(thing).is_some_and(|kind| kind.fixed);
    let item = |type_id| RawItem {
        type_id,
        details: None,
    };
    let tiles: Vec<_> = (0..49)
        .map(|n| {
            let position = at(n % 7, n / 7);
            let mut items = vec![item(GRASS)];
            if position == SPOT && stands {
                items.push(item(thing));
            }
            RawTile {
                position,
                house_id: if position == SPOT { HOUSE } else { 0 },
                items,
                ..RawTile::default()
            }
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let game = Game::new(world, at(3, 2));
    let report = game.load(&Folders {
        own: own_scripts(),
        ported: None,
        festivals: false,
    });
    assert!(report.waiting.is_empty(), "{:?}", report.waiting);
    assert!(report.broken.is_empty(), "{:?}", report.broken);
    if !stands {
        game.lay(thing, 1, SPOT);
    }
    game
}

impl Game {
    fn strike(&mut self, weapon: u16, thing: u16) {
        self.work_on(weapon, SPOT, thing);
    }
}

#[test]
fn a_weapon_breaks_things_as_well_as_it_strikes() {
    let mut game = game(DRAWERS);
    let mut world = game.world.borrow_mut();
    let drawers = world.point_at(SPOT, 1).unwrap();
    let drawers = world.hold(&drawers).unwrap();
    let inside = world.item_of(drawers).unwrap().contents().unwrap();
    for _ in 0..3 {
        let stone = world.create_item(STONE, 1).unwrap();
        world.put_inside(inside, stone).unwrap();
    }
    drop(world);
    game.draw(15);
    game.strike(SWORD, DRAWERS);
    assert_eq!(game.types_at(SPOT), [GRASS, DRAWERS], "14 in 80");
    game.draw(14);
    game.strike(BOW, DRAWERS);
    assert_eq!(game.types_at(SPOT), [GRASS, DRAWERS], "it shoots");
    game.strike(SWORD, DRAWERS);
    let mut left = game.types_at(SPOT);
    left.sort_unstable();
    assert_eq!(left, [GRASS, STONE, STONE, STONE, TRASH]);
}

#[test]
fn tools_that_are_weapons_break_things_too() {
    let mut game = game(CRATE);
    game.draw(11);
    game.strike(CROWBAR, CRATE);
    assert_eq!(game.types_at(SPOT), [GRASS, CRATE]);
    game.draw(10);
    game.strike(CROWBAR, CRATE);
    assert_eq!(game.types_at(SPOT), [GRASS, TRASH], "at least 10 in 80");
}

#[test]
fn what_was_in_a_vase_spills() {
    let mut game = game(AMPHORA);
    game.draw(1);
    game.strike(SWORD, AMPHORA);
    let left = game.types_at(SPOT);
    assert!(left.contains(&SPLASH) && left.contains(&3137));
    assert!(!left.contains(&AMPHORA));
}

#[test]
fn webs_and_barriers_come_back_as_they_were() {
    let mut torn = game(WEB);
    torn.draw(1);
    torn.strike(SWORD, WEB);
    assert_eq!(torn.types_at(SPOT), [GRASS, TORN]);
    torn.live(59_000);
    assert_eq!(torn.types_at(SPOT), [GRASS, TORN]);
    torn.live(2_000);
    assert_eq!(torn.types_at(SPOT), [GRASS, WEB]);

    let mut open = game(BARRIER);
    open.draw(1);
    open.strike(SWORD, BARRIER);
    assert_eq!(open.types_at(SPOT), [GRASS]);
    open.live(18_000);
    assert_eq!(open.types_at(SPOT), [GRASS, BARRIER]);
}

#[test]
fn nothing_breaks_what_a_script_counts_on_or_what_is_carried() {
    let mut game = game(CRATE);
    game.draw(1);
    game.run(&format!(
        "world.tile(world.position(103, 103, 7)):item({CRATE}):set_attribute('action_id', 5)"
    ));
    game.strike(SWORD, CRATE);
    assert_eq!(game.types_at(SPOT), [GRASS, CRATE]);

    game.run(&format!(
        "local it = world.players()[1] assert(it:give({BACKPACK})) assert(it:give({CRATE}))"
    ));
    game.wait(2_000);
    game.use_from(Spot::Body(3), 0, BACKPACK, UseOn::Itself { window: 0 });
    game.told();
    let on = UseOn::Thing {
        spot: Spot::Window {
            window: 0,
            index: 0,
        },
        stack: 0,
        type_id: CRATE,
    };
    game.use_at(game.position(), SWORD, on);
    assert_eq!(game.carried(CRATE), 1);
    assert_eq!(game.told(), ["Sorry, not possible."]);
}

#[test]
fn guests_do_not_break_the_furniture_of_a_house() {
    let mut game = game(CRATE);
    game.draw(1);
    let mut world = game.world.borrow_mut();
    world.load_houses(vec![HousePlan {
        id: HOUSE,
        name: "Small Hut".into(),
        entry: at(0, 0),
        ..HousePlan::default()
    }]);
    let owner = Tenant {
        character: 99,
        account: 99,
        name: "Owner".into(),
    };
    world.set_house_owner(HOUSE, Some(owner));
    // Only with premium is one a guest.
    let creature = world.creature_mut(game.player).unwrap();
    creature.player_mut().unwrap().premium_until = u32::MAX;
    let name = creature.name.to_string();
    world.write_house_list(HOUSE, HouseList::Guests, &name);
    drop(world);
    game.strike(SWORD, CRATE);
    assert_eq!(game.types_at(SPOT), [GRASS, CRATE]);
    let mut world = game.world.borrow_mut();
    world.write_house_list(HOUSE, HouseList::Subowners, &name);
    drop(world);
    game.strike(SWORD, CRATE);
    assert_eq!(game.types_at(SPOT), [GRASS, TRASH]);
}

/// Quests and weapons of the real server.
#[test]
#[ignore = "needs the content and the map"]
fn weapons_work_on_the_real_map() {
    let (mut game, report) = Game::on_the_real_map();
    let ours = |text: &&String| {
        ["tools", "quests/", "register_actions", "goldenAxe"]
            .iter()
            .any(|part| text.contains(part))
    };
    assert_eq!(report.waiting.iter().find(ours), None);
    assert_eq!(report.broken.iter().find(ours), None);
    game.draw(1);

    // Webs and bars, each back as the same type. 660 is a fiery sword that the
    // older scripts did not know.
    let cult = Position::new(33_181, 31_869, 12);
    for (weapon, thing, torn, from, seconds) in [
        (660, 182, 188, cult, 60),
        (3264, 187, 189, cult, 60),
        (3308, 2293, 3145, Position::new(32_670, 32_900, 8), 120),
        (3330, 2294, 3145, Position::new(32_670, 32_900, 8), 120),
    ] {
        let place = game.reachable(thing, from, 40);
        game.stand_beside(place);
        game.work_on(weapon, place, thing);
        assert!(game.types_at(place).contains(&torn), "{thing}");
        game.live(seconds * 1000 + 1_000);
        assert!(game.types_at(place).contains(&thing), "{thing}");
    }

    // The barriers of Feyrist.
    let barrier = game.reachable(BARRIER, Position::new(33_580, 32_190, 8), 30);
    game.stand_beside(barrier);
    game.work_on(SWORD, barrier, BARRIER);
    assert!(!game.types_at(barrier).contains(&BARRIER));
    game.live(18_000);
    assert!(game.types_at(barrier).contains(&BARRIER));
}
