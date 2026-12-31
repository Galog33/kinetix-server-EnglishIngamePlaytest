// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What scripts sell in the store, and the catalog that comes with the
//! server.
#![allow(clippy::unwrap_used)]

mod common;

use std::{fs, sync::Arc};

use common::Game;
use kinetix_core::{Day, Position};
use kinetix_data::{
    catalog::{Catalog, Product, Service, Ware},
    items::ItemTypes,
    map::BaseMap,
    otbm::{RawItem, RawTile},
    pass::{PassBook, Track},
};
use kinetix_game::{Choice, Creature, CreatureKind, Player, PouchMode, World, slot};

const HERE: Position = Position::new(100, 100, 7);

fn catalog() -> Catalog {
    let folder = common::own_scripts().join("systems/store");
    let main = fs::read_to_string(folder.join("store.toml")).unwrap();
    let page = |name: &str| fs::read_to_string(folder.join(name)).map_err(|it| it.to_string());
    Catalog::read(&main, page).unwrap()
}

#[test]
fn a_script_refuses_and_gives_what_it_sells() {
    let world = World::new(BaseMap::default(), ItemTypes::default());
    let game = Game::new(world, HERE);
    let (engine, id) = (&game.engine, game.player);
    let script = r#"
        on.purchase({
            name = "title",
            refuses = function(player)
                return player:data("title") and "You already have it."
            end,
            run = function(player, count)
                if count > 1 then
                    return "Only one."
                end
                player:set_data("title", true)
            end,
        })
        on.purchase({ name = "wrong", refuses = function() error("a mistake") end, run = function() error("another") end })
    "#;
    engine.run("test", script).unwrap();
    assert!(engine.sells("title") && !engine.sells("other"));
    assert_eq!(engine.store_refusal(id, "title", 1), None);
    assert_eq!(engine.deliver(id, "title", 2, 1), Err("Only one.".into()));
    assert_eq!(engine.deliver(id, "title", 1, 1), Ok(()));
    let reason = engine.store_refusal(id, "title", 1);
    assert_eq!(reason.as_deref(), Some("You already have it."));
    // One with a mistake neither sells nor keeps the coins.
    assert!(engine.store_refusal(id, "wrong", 1).is_some());
    assert_eq!(engine.deliver(id, "wrong", 1, 1), Err(String::new()));

    let twice = r#"on.purchase({ name = "title", run = print })"#;
    assert!(engine.run("twice", twice).is_err());
    common::forgive_scripts();
}

#[test]
fn the_catalog_of_the_server_can_be_read() {
    let catalog = catalog();
    assert_eq!(catalog.offers.len(), 788);
    assert_eq!(catalog.banners.len(), 2);
    let bare = |product: &&Product| {
        let is_bare = product.description.is_empty() || product.ware == Ware::Nothing;
        is_bare && product.closed.is_none()
    };
    let bare: Vec<_> = catalog
        .products
        .iter()
        .filter(bare)
        .map(|it| &it.name)
        .collect();
    assert!(bare.is_empty(), "{bare:?}");
}

#[test]
fn the_pouch_is_sold_by_the_name_of_what_it_takes() {
    let mut world = World::new(BaseMap::default(), ItemTypes::default());
    world.catalog = Arc::new(catalog());
    let sold = |world: &World, name: &str| {
        let mut products = world.catalog.products.iter();
        let found = products.find(|product| &*product.name == name);
        found.map(|product| product.ware.clone())
    };
    let pouch = Some(Ware::Unique(23_721));
    assert_eq!(sold(&world, "Gold Pouch"), pouch);
    // Twice is as good as once.
    for _ in 0..2 {
        world.set_pouch_mode(PouchMode::Loot { most: 2000 });
        assert_eq!(sold(&world, "Loot Pouch"), pouch);
        assert_eq!(sold(&world, "Gold Pouch"), None);
    }
    world.set_pouch_mode(PouchMode::Gold);
    assert_eq!(sold(&world, "Gold Pouch"), pouch);
}

/// The first season of the battle pass, as if its owner had begun it.
fn first_season() -> PassBook {
    let folder = common::own_scripts().join("systems/battle-pass");
    let main = fs::read_to_string(folder.join("battle-pass.toml")).unwrap();
    let main = main.replace("enabled = false", "enabled = true");
    let season = folder.join("seasons/01-the-dragon-road.toml");
    let season = fs::read_to_string(season).unwrap();
    let season = season.replace("# first_day", "first_day");
    PassBook::read(&main, &[("1".into(), season)]).unwrap()
}

/// Opens every chest there is.
fn climb_the_road(world: &mut World) {
    let id = newcomer(world);
    {
        let player = world.creature_mut(id).unwrap().player_mut().unwrap();
        player.pass.points = 6_000;
        player.pass.premium = true;
    }
    let mut opened = 0;
    let mut rounds = 0;
    // The inbox and the boosts have a limit: what does not fit waits.
    while opened < 90 && rounds < 20 {
        opened += world.open_all_chests(id).unwrap_or(0);
        rounds += 1;
        world.set_store_boost(id, None, Some(0));
        let player = world.creature_mut(id).unwrap().player_mut().unwrap();
        player.preys.cards = 0;
        let inbox = world.worn_handle(id, slot::STORE_INBOX).unwrap();
        let inside = world.item_of(inbox).unwrap().contents().unwrap();
        let items: Vec<_> = world.inside(inside).collect();
        eprintln!(
            "round {rounds}: {opened} open, {} in the inbox",
            items.len()
        );
        for item in items {
            world.remove_item(item, None).unwrap();
        }
    }
    assert_eq!(opened, 90);
    let shop = world.pass_time(id).unwrap().rules.shop.clone();
    let player = world.creature_mut(id).unwrap().player_mut().unwrap();
    player.pass.points = 12_000;
    for (place, ware) in shop.iter().enumerate() {
        assert_eq!(
            world.buy_with_points(id, place, ware.price),
            Ok(()),
            "{ware:?}"
        );
    }
    // The mount and the outfit are there.
    assert!(world.has_mount(id, 111));
    assert!(
        world
            .creature(id)
            .unwrap()
            .player()
            .unwrap()
            .pass
            .has_taken(60, Track::Premium)
    );
}

/// Somebody new, with everything that a character arrives with.
fn newcomer(world: &mut World) -> kinetix_game::CreatureId {
    let mut player = Player::default();
    player.is_male = true;
    player.level = 200;
    player.vocation = 4;
    player.capacity = 10_000_000;
    player.stamina_minutes = 2_520;
    player.town = 1;
    let mut creature = Creature::new("Buyer", HERE, 100);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    world.equip(id, Vec::new());
    id
}

#[test]
#[ignore = "needs the items of the client"]
fn everything_in_the_store_can_be_given() {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let tile = RawTile {
        position: HERE,
        items: vec![RawItem {
            type_id: 4526,
            details: None,
        }],
        // A protection zone.
        flags: 1,
        ..RawTile::default()
    };
    let mut world = World::new(BaseMap::from_tiles(&[tile], &types).unwrap(), types);
    world.number_items_from(1_000);
    for file in ["outfits", "mounts"] {
        let text = String::from_utf8(read(&format!("items/{file}.toml"))).unwrap();
        world.wardrobe.read(&text).unwrap();
    }
    let catalog = Arc::new(catalog());
    world.catalog = Arc::clone(&catalog);
    assert_eq!(world.catalog_problems(), Vec::<String>::new());
    world.passes = Arc::new(first_season());
    // Midday of the last day of the season.
    let last = Day::new(2027, 3, 28).unwrap();
    world.set_epoch(last.at(12, 0, 0).unix());
    // There are no creatures here for the missions.
    let mut problems = world.pass_problems();
    problems.retain(|it| !it.contains("mission"));
    assert!(problems.is_empty(), "{problems:?}");
    climb_the_road(&mut world);
    let mut refused = Vec::new();
    for offer in &catalog.offers {
        let product = catalog.product_of(offer).unwrap();
        let choice = match product.ware {
            Ware::Service(Service::Hireling) => Choice::Hire {
                name: "Bob".into(),
                is_male: true,
            },
            _ => Choice::None,
        };
        let id = newcomer(&mut world);
        if let Err(problem) = world.deliver_offer(id, offer, &choice) {
            refused.push(format!("{} x{}: {problem}", product.name, offer.count));
        }
    }
    let others: Vec<_> = refused
        .iter()
        .filter(|it| !EXPECTED.iter().any(|known| it.contains(known)))
        .collect();
    assert!(others.is_empty(), "{others:#?}");
}

/// What somebody new cannot have, and why.
const EXPECTED: [&str; 6] = [
    "There is no recent death",
    "You need to have a hireling",
    "This game world is not available",
    "you can't buy the addon",
    "This product is currently not available.",
    // The town of the test has no temple.
    "Temple Teleport",
];
