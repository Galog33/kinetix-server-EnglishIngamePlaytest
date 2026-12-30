// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Items that turn into others: all of it happens, or nothing does.
#![allow(clippy::unwrap_used)]

use kinetix_core::Position;
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Creature, CreatureId, CreatureKind, Overflow, Player, Refusal, World, slot};

const FLOOR: u16 = 1;
const BAG: u16 = 5;
const GOLD: u16 = 6;
const PLATINUM: u16 = 7;
const BOX: u16 = 8;
const ANVIL: u16 = 9;
const STATUE: u16 = 10;
const INBOX: u16 = 23_396;
const HERE: Position = Position::new(100, 100, 7);

/// Someone with a bag of two places.
fn start() -> (World, CreatureId) {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ..ItemType::default()
    };
    types.insert(FLOOR, ground);
    types.insert(STATUE, ItemType::default());
    let light = ItemType {
        takeable: true,
        weight: 1,
        ..ItemType::default()
    };
    let bag = ItemType {
        extra: Extra::Container,
        capacity: 2,
        wear: Some(Wear::Slot(3)),
        ..light
    };
    types.insert(BAG, bag);
    types.insert(INBOX, ItemType { wear: None, ..bag });
    types.insert(BOX, light);
    types.insert(
        ANVIL,
        ItemType {
            weight: 90_000,
            ..light
        },
    );
    for coin in [GOLD, PLATINUM] {
        let pile = ItemType {
            extra: Extra::Count,
            ..light
        };
        types.insert(coin, pile);
    }
    let tile = RawTile {
        position: HERE,
        items: vec![RawItem {
            type_id: FLOOR,
            details: None,
        }],
        ..RawTile::default()
    };
    let mut world = World::new(BaseMap::from_tiles(&[tile], &types).unwrap(), types);
    world.number_items_from(1_000);
    let mut player = Player::default();
    player.capacity = 1_000;
    let mut creature = Creature::new("Tester", HERE, 100);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    world.give(id, BAG, 1).unwrap();
    (world, id)
}

fn on_ground(world: &World, type_id: u16) -> u32 {
    let stack = world.stack(HERE).unwrap();
    stack
        .filter(|item| item.type_id() == type_id)
        .map(|item| u32::from(item.look().count))
        .sum()
}

#[test]
fn the_place_of_what_is_paid_is_there_for_what_is_given() {
    let (mut world, id) = start();
    let pile = world.give(id, GOLD, 100).unwrap();
    world.give(id, BOX, 1).unwrap();
    let paid = world.exchange(id, &[(pile, 100)], &[], &[(PLATINUM, 1)], Overflow::Feet);
    assert_eq!(paid, Ok(true));
    assert_eq!(world.count_carried(id, GOLD, None), 0);
    assert_eq!(world.count_carried(id, PLATINUM, None), 1);
}

#[test]
fn what_does_not_fit_is_not_lost() {
    let (mut world, id) = start();
    let present = world.give(id, BOX, 1).unwrap();
    world.give(id, GOLD, 5).unwrap();
    let gifts = [(ANVIL, 1), (BOX, 1), (PLATINUM, 250)];
    let paid = world.exchange(id, &[(present, 1)], &[], &gifts, Overflow::Feet);
    assert_eq!(paid, Ok(false));
    assert_eq!(on_ground(&world, ANVIL), 1);
    assert_eq!(world.count_carried(id, BOX, None), 1);
    assert_eq!(on_ground(&world, PLATINUM), 250);
}

#[test]
fn what_does_not_fit_may_go_to_the_store_inbox() {
    let (mut world, id) = start();
    world.equip(id, Vec::new());
    let present = world.give(id, BOX, 1).unwrap();
    let paid = world.exchange(
        id,
        &[(present, 1)],
        &[],
        &[(ANVIL, 1)],
        Overflow::StoreInbox,
    );
    assert_eq!(paid, Ok(false));
    assert_eq!(on_ground(&world, ANVIL), 0);
}

/// Amounts of a type in the store inbox.
fn kept(world: &World, id: CreatureId, type_id: u16) -> Vec<u16> {
    let inbox = world.worn_handle(id, slot::STORE_INBOX).unwrap();
    let inside = world.item_of(inbox).unwrap().contents().unwrap();
    let items = world.container(inside).unwrap().items();
    let items = items.filter(|item| item.look().type_id == type_id);
    items.map(|item| item.look().count).collect()
}

#[test]
fn what_is_bound_goes_to_the_store_inbox_and_joins_its_piles() {
    let (mut world, id) = start();
    world.equip(id, Vec::new());
    let mut pay = |count| {
        let paper = world.give(id, BOX, 1).unwrap();
        world.set_time(world.now() + 5_000);
        let gifts = [(PLATINUM, count)];
        let paid = world.exchange(id, &[(paper, 1)], &[], &gifts, Overflow::Bound);
        let left = world.count_carried(id, BOX, None);
        (paid, left, kept(&world, id, PLATINUM))
    };
    assert_eq!(pay(30), (Ok(false), 0, vec![30]));
    assert_eq!(pay(60), (Ok(false), 0, vec![90]));
    let (paid, left, mut piles) = pay(30);
    piles.sort_unstable();
    assert_eq!((paid, left, piles), (Ok(false), 0, vec![20, 100]));
    // The inbox has two places: nothing is paid if not all of it fits.
    let (paid, left, piles) = pay(81);
    assert_eq!((paid, left, piles.len()), (Err(Refusal::NoRoom), 1, 2));
}

#[test]
fn nothing_changes_when_something_is_missing() {
    let (mut world, id) = start();
    let pile = world.give(id, GOLD, 10).unwrap();
    let one = [(PLATINUM, 1)];
    let asked: [(&[_], &[_], &[_]); 8] = [
        (&[(pile, 11)], &[], &one),
        (&[(pile, 0)], &[], &one),
        (&[(pile, 5), (pile, 5)], &[], &one),
        (&[(pile, 5)], &[(GOLD, 5)], &one),
        (&[(pile, 5)], &[(BOX, 1)], &one),
        (&[(pile, 5)], &[], &[(STATUE, 1)]),
        (&[(pile, 5)], &[], &[(999, 1)]),
        (&[(pile, 5)], &[], &[(PLATINUM, 3_000)]),
    ];
    for (items, carried, gifts) in asked {
        let paid = world.exchange(id, items, carried, gifts, Overflow::Feet);
        assert_eq!(paid, Err(Refusal::NotPossible));
        assert_eq!(world.count_carried(id, GOLD, None), 10);
        assert_eq!(world.count_carried(id, PLATINUM, None), 0);
    }
}
