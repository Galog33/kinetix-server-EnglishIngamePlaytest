// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the owner of a server adds to the map as it opens.
#![allow(clippy::unwrap_used)]

use kinetix_core::{Attributes, Position};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Role},
    map::BaseMap,
    marks::{self, Marks, Sources},
    otbm::{RawItem, RawTile},
    quests::Numbers,
};
use kinetix_game::World;

const GRASS: u16 = 1;
const DOOR: u16 = 2;
const SHELF: u16 = 3;
const BOOK: u16 = 4;
const SIGN: u16 = 5;

/// One of each on the grass, in a row from the west.
const ROW: [u16; 3] = [DOOR, SHELF, SIGN];

fn at(x: u16) -> Position {
    Position::new(100 + x, 100, 7)
}

fn world() -> World {
    let mut types = ItemTypes::default();
    let grass = ItemType {
        layer: Layer::Ground,
        ..ItemType::default()
    };
    types.insert(GRASS, grass);
    let door = ItemType {
        fixed: true,
        role: Role::Door,
        ..ItemType::default()
    };
    types.insert(DOOR, door);
    let shelf = ItemType {
        fixed: true,
        extra: Extra::Container,
        capacity: 1,
        ..ItemType::default()
    };
    types.insert(SHELF, shelf);
    let book = ItemType {
        takeable: true,
        ..ItemType::default()
    };
    types.insert(BOOK, book);
    types.insert(SIGN, ItemType::default());
    let tiles = (0..).zip(ROW).map(|(x, thing)| {
        let items = [GRASS, thing].map(|type_id| RawItem {
            type_id,
            details: None,
        });
        RawTile {
            position: at(x),
            items: items.into(),
            ..RawTile::default()
        }
    });
    let tiles: Vec<_> = tiles.collect();
    World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types)
}

fn read(sources: &Sources<'_>) -> Marks {
    let numbers = Numbers::read("[quests]\nRing = 500").unwrap();
    let (marks, wrong) = marks::read(sources, &numbers);
    assert!(wrong.is_empty(), "{wrong:?}");
    marks
}

/// The number of an item of a tile, by its place from below.
fn number(world: &mut World, at: Position, index: usize, name: &str) -> i64 {
    let pointed = world.point_at(at, index).unwrap();
    let item = world.hold(&pointed).unwrap();
    let known = world.item_of(item).unwrap().attributes();
    known.and_then(|it| it.number(name)).unwrap_or(0)
}

#[test]
fn doors_and_places_get_their_numbers() {
    let mut world = world();
    let marks = read(&Sources {
        doors: "[quests]\nRing = [[100, 100, 7]]",
        marks: "actions = [{ id = 7, at = [[101, 100, 7]] }]\n\
                uniques = [{ id = 8, item = 5, at = [[102, 100, 7]] }]",
        ..Sources::default()
    });
    assert_eq!(world.mark_map(&marks), Vec::<String>::new());
    let action = Attributes::ACTION_ID;
    // Only the door of a tile, and not the ground below it.
    assert_eq!(number(&mut world, at(0), 0, action), 0);
    assert_eq!(number(&mut world, at(0), 1, action), 500);
    // Without a type, the ground too.
    assert_eq!(number(&mut world, at(1), 0, action), 7);
    assert_eq!(number(&mut world, at(1), 1, action), 7);
    assert_eq!(number(&mut world, at(2), 1, Attributes::UNIQUE_ID), 8);
}

#[test]
fn signs_books_and_items_are_there_from_the_start() {
    let mut world = world();
    let marks = read(&Sources {
        texts: "[[signs]]\nitem = 5\nat = [102, 100, 7]\ntext = 'Hail'\n\
                [[books]]\nitem = 4\ninside = 3\nat = [101, 100, 7]\ntext = 'Once'",
        items: "items = [{ item = 4, at = [[102, 100, 7]] }]",
        ..Sources::default()
    });
    assert_eq!(world.mark_map(&marks), Vec::<String>::new());
    // What was put there last lies between the ground and the sign.
    let mut lying = world.stack(at(2)).unwrap();
    let index = lying.position(|it| it.type_id() == SIGN).unwrap();
    drop(lying);
    let pointed = world.point_at(at(2), index).unwrap();
    let sign = world.hold(&pointed).unwrap();
    let known = world.item_of(sign).unwrap().attributes().unwrap();
    assert_eq!(known.text(Attributes::TEXT), Some("Hail"));
    let stack = |world: &World| world.stack(at(2)).unwrap().count();
    assert_eq!(stack(&world), 3);
    let shelf = world.point_at(at(1), 1).unwrap();
    let shelf = world.hold(&shelf).unwrap();
    let shelf = world.item_of(shelf).unwrap().contents().unwrap();
    assert_eq!(world.container(shelf).unwrap().items().len(), 1);
    // What lies there already is not put again.
    let items = read(&Sources {
        items: "items = [{ item = 4, at = [[102, 100, 7]] }]",
        ..Sources::default()
    });
    world.mark_map(&items);
    assert_eq!(stack(&world), 3);
}

#[test]
fn what_is_not_there_is_told_and_what_is_off_the_map_is_not() {
    let mut world = world();
    let marks = read(&Sources {
        doors: "[levels]\n20 = [[101, 100, 7], [500, 500, 7]]",
        marks: "actions = [{ id = 7, item = 99, at = [[102, 100, 7], [500, 500, 7]] }]",
        texts: "[[books]]\nitem = 4\ninside = 99\nat = [101, 100, 7]\ntext = 'x'",
        ..Sources::default()
    });
    let wrong = world.mark_map(&marks);
    assert_eq!(wrong.len(), 3, "{wrong:?}");
    assert!(wrong.iter().any(|it| it.contains("no door")), "{wrong:?}");
}
