// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The pouch of the store, with coins only or with loot: nothing may be lost
//! or made, whatever the owner of the server chooses.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use kinetix_core::{Attribute, Attributes, ItemPlace, Position, Spot, StoredItem};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Role, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile, Town},
};
use kinetix_game::{
    Aim, Blow, Creature, CreatureId, CreatureKind, Deal, GameEvent, Good, MOST_IN_POUCH, MoveOrder,
    NpcKind, Player, PouchMode, Purpose, Refusal, Skull, Strike, Trigger, UseOn, UseOrder, World,
};

const GRASS: u16 = 1;
const ROPE: u16 = 3;
const FEATHER: u16 = 4;
const BACKPACK: u16 = 10;
const BAG: u16 = 2853;
const CORPSE: u16 = 15;
const MAN: u16 = 4240;
const AMULET_OF_LOSS: u16 = 3057;
const GOLD: u16 = 3031;
const PLATINUM: u16 = 3035;
const CRYSTAL: u16 = 3043;
const INBOX: u16 = 23396;
const POUCH: u16 = 23721;

const REST: u8 = 31;
const COINS: u8 = 30;
const LOOT: PouchMode = PouchMode::Loot { most: 2000 };
/// The numbers of the first things of every player here.
const OWN_POUCH: u64 = 900_002;

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

fn world(mode: PouchMode) -> World {
    let plain = ItemType {
        takeable: true,
        weight: 100,
        ..ItemType::default()
    };
    let holder = ItemType {
        extra: Extra::Container,
        capacity: 20,
        ..plain
    };
    let pile = ItemType {
        extra: Extra::Count,
        weight: 10,
        ..plain
    };
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    let corpse = ItemType {
        role: Role::Corpse,
        takeable: false,
        ..holder
    };
    let backpack = ItemType {
        wear: Some(Wear::Slot(3)),
        ..holder
    };
    let amulet = ItemType {
        wear: Some(Wear::Slot(2)),
        ..plain
    };
    let pouch = ItemType {
        fixed: true,
        ..holder
    };
    let mut types = ItemTypes::default();
    for (id, item) in [
        (GRASS, ground),
        (ROPE, plain),
        (FEATHER, pile),
        (BACKPACK, backpack),
        (BAG, backpack),
        (CORPSE, corpse),
        (MAN, corpse),
        (AMULET_OF_LOSS, amulet),
        (GOLD, pile),
        (PLATINUM, pile),
        (CRYSTAL, pile),
        (INBOX, holder),
        (POUCH, pouch),
    ] {
        types.insert(id, item);
    }
    let tiles: Vec<_> = (0..100)
        .map(|n| RawTile {
            position: at(n % 10, n / 10),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut map = BaseMap::from_tiles(&tiles, &types).unwrap();
    map.towns.push(Town {
        id: 1,
        name: "Meadow".into(),
        temple: at(0, 0),
    });
    let mut world = World::new(map, types);
    world.number_items_from(1_000_000);
    world.choose_luck(1);
    world.set_time(10_000);
    world.set_pouch_mode(mode);
    world
}

fn stored(id: u64, place: ItemPlace, type_id: u16, count: u16) -> StoredItem {
    StoredItem {
        id,
        place,
        type_id,
        count,
        attributes: None,
    }
}

/// A backpack, the inbox of the store and a pouch in it with these things.
fn outfit(inside: &[(u16, u16)]) -> Vec<StoredItem> {
    let mut bought = Attributes::default();
    bought.set(Attributes::STORE_TIME, Attribute::Number(1));
    let mut items = vec![
        stored(900_000, ItemPlace::Body(3), BACKPACK, 1),
        stored(900_001, ItemPlace::Body(11), INBOX, 1),
        StoredItem {
            attributes: Some(Box::new(bought)),
            ..stored(OWN_POUCH, ItemPlace::Inside(900_001), POUCH, 1)
        },
    ];
    let inside = (1..).zip(inside);
    items.extend(inside.map(|(number, &(type_id, count))| {
        stored(number, ItemPlace::Inside(OWN_POUCH), type_id, count)
    }));
    items
}

fn hero(world: &mut World, name: &str, character: u32, place: Position) -> CreatureId {
    let mut creature = Creature::new(name, place, 100);
    let mut player = Player::default();
    player.character = character;
    player.level = 50;
    player.vocation = 4;
    player.town = 1;
    player.is_male = true;
    player.capacity = 10_000_000;
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn ana(world: &mut World, inside: &[(u16, u16)]) -> CreatureId {
    let id = hero(world, "Ana", 7, at(4, 4));
    assert_eq!(world.equip(id, outfit(inside)), 0);
    id
}

fn later(world: &mut World) -> u64 {
    let now = world.now() + 1000;
    world.set_time(now);
    now
}

/// Opens the backpack in window 0, the inbox in 1 and the pouch in 2.
fn open_all(world: &mut World, id: CreatureId) {
    let inbox = Spot::Window {
        window: 1,
        index: 0,
    };
    for (spot, type_id, window) in [
        (Spot::Body(3), BACKPACK, 0),
        (Spot::Body(11), INBOX, 1),
        (inbox, POUCH, 2),
    ] {
        later(world);
        let on = UseOn::Itself { window };
        world.use_by_default(
            id,
            UseOrder {
                spot,
                stack: 0,
                type_id,
                on,
            },
        );
        assert!(world.window(id, window).is_some());
    }
    world.take_events();
}

fn refusals(world: &mut World) -> Vec<Refusal> {
    let events = world.take_events().into_iter();
    let refused = events.filter_map(|event| match event {
        GameEvent::Refused { reason, .. } => Some(reason),
        _ => None,
    });
    refused.collect()
}

fn drag(world: &mut World, id: CreatureId, type_id: u16, count: u8, windows: (u8, u8)) {
    let now = later(world);
    let spot = |window, index| Spot::Window { window, index };
    let order = MoveOrder {
        from: spot(windows.0, 0),
        stack: 0,
        type_id,
        to: spot(windows.1, 19),
        count,
    };
    world.move_item(id, order, now);
}

fn choose(world: &mut World, id: CreatureId, category: u8, purpose: Purpose) {
    let pouch = Spot::Window {
        window: 1,
        index: 0,
    };
    world.choose_container(id, category, purpose, Some((pouch, 0, POUCH)));
}

/// What the pouch holds, the latest first.
fn kept(world: &World, id: CreatureId) -> Vec<(u16, u16)> {
    let items = world.belongings(id).into_iter();
    let items = items.filter(|item| item.place == ItemPlace::Inside(OWN_POUCH));
    items.map(|item| (item.type_id, item.count)).collect()
}

/// Leaves a corpse with these things beside the player and loots it.
fn loot(world: &mut World, id: CreatureId, things: &[(u16, u16)]) -> kinetix_game::ItemHandle {
    let corpse = world.create_item(CORPSE, 1).unwrap();
    let inside = world.item_of(corpse).unwrap().contents().unwrap();
    world.lay_down(at(5, 4), corpse).unwrap();
    for &(type_id, count) in things {
        let item = world.create_item(type_id, count).unwrap();
        world.put_inside(inside, item).unwrap();
    }
    let now = later(world);
    world.quick_loot(id, false, (Spot::Tile(at(5, 4)), 1, CORPSE), now);
    corpse
}

fn left(world: &World, corpse: kinetix_game::ItemHandle) -> Vec<(u16, u16)> {
    let inside = world.item_of(corpse).unwrap().contents().unwrap();
    let items = world.container(inside).unwrap().items();
    items
        .map(|item| (item.type_id(), item.look().count))
        .collect()
}

#[test]
fn a_gold_pouch_takes_coins_and_nothing_else() {
    let mut world = world(PouchMode::Gold);
    let id = ana(&mut world, &[]);
    world.give(id, ROPE, 1).unwrap();
    world.give(id, GOLD, 50).unwrap();
    open_all(&mut world, id);
    drag(&mut world, id, GOLD, 50, (0, 2));
    assert!(refusals(&mut world).is_empty());
    assert_eq!(kept(&world, id), [(GOLD, 50)]);
    drag(&mut world, id, ROPE, 1, (0, 2));
    assert_eq!(refusals(&mut world), [Refusal::NotPossible]);
    // Chosen for gold, and only for loot.
    choose(&mut world, id, COINS, Purpose::Obtain);
    choose(&mut world, id, REST, Purpose::Loot);
    assert_eq!(refusals(&mut world), [Refusal::NotPossible; 2]);
    choose(&mut world, id, COINS, Purpose::Loot);
    assert_eq!(world.chosen_containers(id), [(COINS, POUCH, 0)]);
    let corpse = loot(&mut world, id, &[(ROPE, 1), (GOLD, 70)]);
    assert_eq!(kept(&world, id), [(GOLD, 20), (GOLD, 100)]);
    assert_eq!(left(&world, corpse), [(ROPE, 1)]);
    // And out again.
    drag(&mut world, id, GOLD, 20, (2, 0));
    assert_eq!(kept(&world, id), [(GOLD, 100)]);
    assert_eq!(world.count_carried(id, GOLD, None), 20);
    assert_eq!(world.purse(id), 120);
}

#[test]
fn the_pouch_stays_first_in_the_store_inbox() {
    for mode in [PouchMode::Gold, PouchMode::Loot { most: 2000 }] {
        let mut world = world(mode);
        let id = ana(&mut world, &[]);
        open_all(&mut world, id);
        let inbox = world.window(id, 1).unwrap();
        for type_id in [ROPE, BAG] {
            let bought = world.create_item(type_id, 1).unwrap();
            world.put_inside(inbox, bought).unwrap();
            let shown = GameEvent::WindowShown { id, window: 1 };
            assert!(world.take_events().contains(&shown));
        }
        let items = world.container(inbox).unwrap().items();
        let types: Vec<_> = items.map(|item| item.type_id()).collect();
        assert_eq!(types, [POUCH, BAG, ROPE], "{mode:?}");
    }
}

#[test]
fn coins_in_the_pouch_pay_after_those_at_hand() {
    let mut world = world(PouchMode::Gold);
    let id = ana(&mut world, &[(GOLD, 100), (PLATINUM, 3)]);
    world.give(id, GOLD, 30).unwrap();
    assert_eq!(world.purse(id), 430);
    world.pay(id, 40, false).unwrap();
    assert_eq!(world.count_carried(id, GOLD, None), 0);
    assert_eq!(kept(&world, id), [(GOLD, 90), (PLATINUM, 3)]);
    assert_eq!(world.pay(id, 391, false), Err(Refusal::NotEnoughMoney));
    world.pay(id, 101, false).unwrap();
    assert_eq!(world.purse(id), 289);
    world.deposit(id, 289).unwrap();
    assert_eq!((world.purse(id), world.bank(id)), (0, 289));
}

#[test]
fn larger_coins_at_hand_pay_before_small_ones_in_the_pouch() {
    let mut world = world(PouchMode::Gold);
    let id = ana(&mut world, &[(GOLD, 100)]);
    world.give(id, PLATINUM, 2).unwrap();
    world.pay(id, 40, false).unwrap();
    // The change comes back to the backpack.
    assert_eq!(kept(&world, id), [(GOLD, 100)]);
    assert_eq!(world.count_carried(id, PLATINUM, None), 1);
    assert_eq!(world.count_carried(id, GOLD, None), 60);
    // Together they are only just enough.
    world.pay(id, 260, false).unwrap();
    assert_eq!((world.purse(id), world.bank(id)), (0, 0));
}

#[test]
fn a_loot_pouch_takes_loot_but_nothing_else_by_hand() {
    let mut world = world(LOOT);
    let id = ana(&mut world, &[]);
    world.give(id, ROPE, 1).unwrap();
    open_all(&mut world, id);
    drag(&mut world, id, ROPE, 1, (0, 2));
    assert_eq!(refusals(&mut world), [Refusal::NotPossible]);
    choose(&mut world, id, REST, Purpose::Obtain);
    assert_eq!(refusals(&mut world), [Refusal::NotPossible]);
    choose(&mut world, id, REST, Purpose::Loot);
    // A bag never goes in, nor what is in it with it.
    let corpse = loot(&mut world, id, &[(ROPE, 1), (BAG, 1), (FEATHER, 80)]);
    assert_eq!(left(&world, corpse), [(BAG, 1)]);
    loot(&mut world, id, &[(FEATHER, 80)]);
    assert_eq!(kept(&world, id), [(FEATHER, 60), (ROPE, 1), (FEATHER, 100)]);
    // Its contents weigh.
    assert_eq!(world.carried_weight(id), 7 * 100 - 2 * 100 + 160 * 10);
    drag(&mut world, id, FEATHER, 60, (2, 0));
    assert_eq!(world.count_carried(id, FEATHER, None), 60);
}

#[test]
fn a_full_pouch_still_completes_its_piles() {
    let mut world = world(PouchMode::Loot { most: 3 });
    let id = ana(&mut world, &[(ROPE, 1), (ROPE, 1), (FEATHER, 90)]);
    open_all(&mut world, id);
    choose(&mut world, id, REST, Purpose::Loot);
    let corpse = loot(&mut world, id, &[(ROPE, 1), (FEATHER, 30)]);
    assert_eq!(kept(&world, id), [(ROPE, 1), (ROPE, 1), (FEATHER, 100)]);
    let mut there = left(&world, corpse);
    there.sort_unstable();
    assert_eq!(there, [(ROPE, 1), (FEATHER, 20)]);
    // Who is too weak takes nothing either.
    world.set_pouch_mode(LOOT);
    let player = world.creature_mut(id).unwrap().player_mut().unwrap();
    player.capacity = 0;
    let now = later(&mut world);
    world.quick_loot(id, false, (Spot::Tile(at(5, 4)), 1, CORPSE), now);
    assert_eq!(left(&world, corpse).len(), 2);
}

#[test]
fn two_thousand_things_are_turned_page_by_page_and_saved() {
    let things: Vec<_> = (0..2000).map(|_| (ROPE, 1)).collect();
    let mut world = world(LOOT);
    let id = ana(&mut world, &things);
    open_all(&mut world, id);
    choose(&mut world, id, REST, Purpose::Loot);
    let corpse = loot(&mut world, id, &[(ROPE, 1)]);
    assert_eq!(left(&world, corpse).len(), 1, "it is full");
    world.turn_page(id, 2, 1980);
    assert_eq!(world.first_shown(id, 2), 1980);
    let saved = world.belongings(id);
    let mut again = self::world(LOOT);
    let id = hero(&mut again, "Ana", 7, at(4, 4));
    assert_eq!(again.equip(id, saved.clone()), 0);
    assert_eq!(again.belongings(id), saved);
}

#[test]
fn going_back_to_gold_leaves_the_loot_to_be_taken_out() {
    let mut world = world(LOOT);
    let id = ana(&mut world, &[(FEATHER, 50), (GOLD, 5)]);
    assert_eq!(world.item_types().name(POUCH), "loot pouch");
    open_all(&mut world, id);
    choose(&mut world, id, REST, Purpose::Loot);
    world.set_pouch_mode(PouchMode::Gold);
    assert_eq!(world.item_types().name(POUCH), "gold pouch");
    let corpse = loot(&mut world, id, &[(FEATHER, 10)]);
    assert_eq!(left(&world, corpse), [(FEATHER, 10)]);
    assert_eq!(kept(&world, id), [(FEATHER, 50), (GOLD, 5)]);
    drag(&mut world, id, FEATHER, 50, (2, 0));
    assert_eq!(kept(&world, id), [(GOLD, 5)]);
    assert_eq!(world.count_carried(id, FEATHER, None), 50);
}

fn good(type_id: u16, offer: u32) -> Good {
    Good {
        type_id,
        amount: 0,
        name: "".into(),
        price: 0,
        offer,
        needs: None,
    }
}

fn sell(world: &mut World, id: CreatureId, type_id: u16, count: u16) -> Result<(), Refusal> {
    later(world);
    let deal = Deal {
        type_id,
        amount: 0,
        count,
        option: false,
        in_bags: false,
    };
    world.sell(id, deal)
}

/// Someone who buys ropes in one list and feathers in another.
fn open_trade(world: &mut World, id: CreatureId) {
    let list = [good(ROPE, 8), good(POUCH, 1)];
    world.define_npc(NpcKind {
        name: "Al".into(),
        currency: GOLD,
        goods: list.iter().cloned().chain([good(FEATHER, 2)]).collect(),
        ..NpcKind::default()
    });
    let npc = world.create_npc("Al", at(4, 6)).unwrap();
    assert!(world.open_shop(npc, id, Some(list.to_vec())));
}

#[test]
fn everything_in_the_pouch_is_sold_at_once() {
    let mut world = world(LOOT);
    let mut own = outfit(&[(ROPE, 1), (FEATHER, 40), (CRYSTAL, 2), (ROPE, 1), (ROPE, 1)]);
    // One that was made better is not for sale.
    let mut better = Attributes::default();
    better.set(Attributes::TIER, Attribute::Number(1));
    own.last_mut().unwrap().attributes = Some(Box::new(better));
    let id = hero(&mut world, "Ana", 7, at(4, 4));
    world.equip(id, own);
    world.give(id, ROPE, 1).unwrap();
    open_trade(&mut world, id);
    assert_eq!(world.sellable_goods(id), [(ROPE, 3), (POUCH, 1)]);
    sell(&mut world, id, POUCH, 1).unwrap();
    assert_eq!(kept(&world, id), [(CRYSTAL, 2), (ROPE, 1)]);
    assert_eq!(world.wealth(id), 20_000 + 2 * 8 + 40 * 2);
    assert_eq!(world.count_carried(id, ROPE, None), 1, "it is at hand");
    let told = std::iter::from_fn(|| world.take_trigger()).find_map(|it| match it {
        Trigger::Sold { count, price, .. } => Some((count, price)),
        _ => None,
    });
    assert_eq!(told, Some((42, 96)));
    assert_eq!(world.sellable_goods(id), [(ROPE, 1)]);
    let again = sell(&mut world, id, POUCH, 1);
    assert_eq!(again, Err(Refusal::NothingToSell));
}

#[test]
fn a_single_type_is_sold_out_of_the_pouch_too() {
    let mut world = world(LOOT);
    let id = ana(&mut world, &[(ROPE, 1), (ROPE, 1)]);
    world.give(id, ROPE, 1).unwrap();
    open_trade(&mut world, id);
    sell(&mut world, id, ROPE, 2).unwrap();
    assert_eq!(world.count_carried(id, ROPE, None), 0);
    assert_eq!(kept(&world, id), [(ROPE, 1)]);
    assert_eq!(world.wealth(id), 16);
}

/// How a player with these things in the pouch dies: what is still in it,
/// and what lies in the corpse besides what was worn.
fn death(mode: PouchMode, prepare: impl Fn(&mut World, CreatureId)) -> (usize, usize, Option<u16>) {
    let mut world = world(mode);
    let things: Vec<_> = (0..300).map(|_| (ROPE, 1)).collect();
    let id = ana(&mut world, &things);
    let other = hero(&mut world, "Bia", 8, at(5, 4));
    prepare(&mut world, id);
    let blow = Blow {
        amount: Some((1_000_000, 1_000_000)),
        ..Blow::default()
    };
    let strike = Strike {
        blow,
        ..Strike::default()
    };
    world.strike(Some(other), Aim::Creature(id), &strike);
    for _ in 0..5 {
        while let Some(trigger) = world.take_trigger() {
            if let Trigger::Death { id, .. } = trigger {
                world.bury(id);
            }
        }
        later(&mut world);
    }
    assert_eq!(world.creature(id).unwrap().health(), 0);
    let corpse = world.stack(at(4, 4)).unwrap().find_map(|item| match item {
        kinetix_game::ItemRef::Own(item) if item.type_id() == MAN => item.contents(),
        _ => None,
    });
    let corpse = world.container(corpse.unwrap()).unwrap();
    let ropes = corpse.items().filter(|item| item.type_id() == ROPE).count();
    assert_eq!(corpse.has_pages(), ropes > 0);
    let saved = world.belongings(id);
    assert!(
        saved.iter().any(|item| item.type_id == POUCH),
        "it stays with who bought it"
    );
    let backpack = world.worn(id, 3).map(|look| look.type_id);
    (kept(&world, id).len(), ropes, backpack)
}

#[test]
fn what_a_loot_pouch_holds_falls_with_the_backpack() {
    let nothing = |_: &mut World, _| {};
    assert_eq!(death(LOOT, nothing), (0, 300, Some(BAG)));
    assert_eq!(death(PouchMode::Gold, nothing), (300, 0, Some(BAG)));
    // Blessings keep the backpack, and so the pouch.
    let blessed = |world: &mut World, id| {
        for blessing in 2..=8 {
            world.set_blessing(id, blessing, 1);
        }
    };
    assert_eq!(death(LOOT, blessed), (300, 0, Some(BACKPACK)));
    // With a red skull nothing keeps them.
    let marked = |world: &mut World, id| {
        blessed(world, id);
        world.creature_mut(id).unwrap().player_mut().unwrap().skull = Skull::Red;
    };
    assert_eq!(death(LOOT, marked), (0, 300, Some(BAG)));
    let amulet = |world: &mut World, id| {
        world.give(id, AMULET_OF_LOSS, 1).unwrap();
        let worn = world.worn(id, 2).map(|look| look.type_id);
        assert_eq!(worn, Some(AMULET_OF_LOSS));
    };
    assert_eq!(death(LOOT, amulet), (300, 0, Some(BACKPACK)));
    // Without a backpack the risk is the same.
    let bare = |world: &mut World, id| {
        let backpack = world.worn_handle(id, 3).unwrap();
        world.remove_item(backpack, None).unwrap();
    };
    assert_eq!(death(LOOT, bare), (0, 300, None));
}

#[test]
fn the_limit_leaves_room_for_the_rest_of_the_inbox() {
    let mut world = world(PouchMode::Loot { most: usize::MAX });
    let most = PouchMode::Loot {
        most: MOST_IN_POUCH,
    };
    assert_eq!(world.pouch_mode(), most);
    world.set_pouch_mode(PouchMode::Loot { most: 0 });
    assert_eq!(world.pouch_mode(), PouchMode::Loot { most: 1 });
}
