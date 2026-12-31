// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Copies of a hunt for a few players alone.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::collections::HashSet;

use kinetix_core::{Direction, Position, Spot};
use kinetix_data::{
    instances::InstanceRules,
    items::{Extra, ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawDetails, RawItem, RawTile, Town},
    spawns::Spawn,
    zones::{Zone, ZoneKind},
};
use kinetix_game::{
    Aim, Blow, Creature, CreatureId, CreatureKind, InstanceGood, InstanceId, InstanceRefusal,
    MonsterKind, MoveOrder, Player, Strike, UseOn, UseOrder, World,
};

const GRASS: u16 = 1;
const BAG: u16 = 2;
const TELEPORT: u16 = 3;
const COIN: u16 = 4;
const SIZE: u16 = 60;
const RESPAWN: u32 = 60;

fn at(x: u16, y: u16) -> Position {
    Position::new(1000 + x, 1000 + y, 7)
}

/// Where the hunt is.
fn is_hunt(x: u16, y: u16) -> bool {
    (20..40).contains(&x) && (20..30).contains(&y)
}

/// A field with a hunt in the middle, three rats in it and one outside. One
/// teleport of the hunt leads to its other side and one leads out.
fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, ground);
    types.insert(
        BAG,
        ItemType {
            extra: Extra::Container,
            capacity: 20,
            ..ItemType::default()
        },
    );
    types.insert(TELEPORT, ItemType::default());
    types.insert(
        COIN,
        ItemType {
            takeable: true,
            extra: Extra::Count,
            ..ItemType::default()
        },
    );
    let teleport = |to| RawItem {
        type_id: TELEPORT,
        details: Some(Box::new(RawDetails {
            destination: Some(to),
            ..RawDetails::default()
        })),
    };
    let coins = |amount| RawItem {
        type_id: COIN,
        details: Some(Box::new(RawDetails {
            amount,
            ..RawDetails::default()
        })),
    };
    let tiles: Vec<_> = (0..SIZE * SIZE)
        .map(|n| {
            let (x, y) = (n % SIZE, n / SIZE);
            let mut items = vec![RawItem {
                type_id: GRASS,
                details: None,
            }];
            match (x, y) {
                (21, 21) => items.push(teleport(at(38, 28))),
                (22, 21) => items.push(teleport(at(5, 5))),
                (22, 28) => items.push(coins(3)),
                (24, 28) => items.push(RawItem {
                    type_id: BAG,
                    details: Some(Box::new(RawDetails {
                        contents: vec![coins(5)],
                        ..RawDetails::default()
                    })),
                }),
                _ => {}
            }
            RawTile {
                position: at(x, y),
                zones: if is_hunt(x, y) { vec![4] } else { Vec::new() },
                items,
                ..RawTile::default()
            }
        })
        .collect();
    let mut map = BaseMap::from_tiles(&tiles, &types).unwrap();
    map.towns.push(Town {
        id: 1,
        name: "Meadow".into(),
        temple: at(4, 4),
    });
    let mut world = World::new(map, types);
    world.choose_luck(1);
    world.define_monster(MonsterKind {
        name: "Rat".into(),
        max_health: 20,
        speed: 200,
        corpse: BAG,
        ..MonsterKind::default()
    });
    let zone = |number, name: &str, kind| Zone {
        number,
        name: name.into(),
        kind,
    };
    let empty = world.chart_instances(vec![
        zone(1, "Arena", ZoneKind::Common),
        zone(4, "Rats", ZoneKind::Hunt),
        zone(5, "Nowhere", ZoneKind::Boss),
    ]);
    assert_eq!(empty, ["Nowhere".into()]);
    let spawn = |position| Spawn {
        name: "Rat".into(),
        position,
        seconds: RESPAWN,
        others: Vec::new(),
    };
    world.populate(&[at(25, 25), at(39, 25), at(30, 29), at(10, 10)].map(spawn));
    world
}

fn player(world: &mut World, position: Position) -> CreatureId {
    let mut creature = Creature::new("Hero", position, 1_000_000);
    creature.speed = 220;
    let mut player = Player::default();
    player.level = 100;
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn rats_in(world: &World, copy: InstanceId) -> Vec<CreatureId> {
    let middle = world.place_in_instance(copy, at(30, 25)).unwrap();
    world
        .creatures_around(middle, 30, 7..=7)
        .filter(|&id| world.creature(id).unwrap().monster().is_some())
        .collect()
}

fn kill(world: &mut World, by: CreatureId, target: CreatureId) {
    let strike = Strike {
        blow: Blow {
            amount: Some((1_000, 1_000)),
            aggressive: true,
            ..Blow::default()
        },
        ..Strike::default()
    };
    while world.creature(target).is_some_and(|it| it.health() > 0) {
        world.strike(Some(by), Aim::Creature(target), &strike);
    }
    world.bury(target);
}

fn pass(world: &mut World, until: u64) {
    while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
        world.take_due(next);
        world.take_events();
    }
    world.set_time(until);
}

#[test]
fn a_copy_shows_the_map_and_has_its_own_monsters() {
    let mut world = world();
    assert_eq!(world.instance_grounds().len(), 1, "only what has tiles");
    let ground = &world.instance_grounds()[0];
    assert_eq!((&*ground.zone.name, ground.shape.len()), ("Rats", 200));

    let copy = world.open_instance(0).unwrap();
    let inside = world.place_in_instance(copy, at(25, 25)).unwrap();
    assert_eq!(world.true_place(inside), at(25, 25));
    assert_eq!(world.true_place(at(25, 25)), at(25, 25));
    assert_eq!(world.instance_at(inside), Some(copy));
    assert_eq!(world.instance_at(at(25, 25)), None);
    assert!(world.traits(inside).has_ground());
    // One tile past the line it is only scenery.
    let past = world.place_in_instance(copy, at(19, 25)).unwrap();
    assert!(world.traits(past).has_ground());
    assert!(world.is_inside_instance(inside) && !world.is_inside_instance(past));
    assert!(!world.is_inside_instance(at(25, 25)), "the map is no copy");

    assert_eq!(rats_in(&world, copy).len(), 3);
    assert_eq!(world.monster_count(), 7);
}

#[test]
fn what_happens_in_a_copy_stays_there() {
    let mut world = world();
    let [one, other] = [0; 2].map(|ground| world.open_instance(ground).unwrap());
    let here = world.place_in_instance(one, at(26, 25)).unwrap();
    let hero = player(&mut world, here);
    let rat = world.creatures_at(world.place_in_instance(one, at(25, 25)).unwrap());
    let rat = rat.last().unwrap();
    let died = world.creature(rat).unwrap().position();
    kill(&mut world, hero, rat);

    assert_eq!(world.stack(died).unwrap().count(), 2, "its corpse");
    assert_eq!(world.stack(at(25, 25)).unwrap().count(), 1);
    let there = world.place_in_instance(other, at(25, 25)).unwrap();
    assert_eq!(world.stack(there).unwrap().count(), 1);
    assert_eq!(rats_in(&world, other).len(), 3);
    assert_eq!(rats_in(&world, one).len(), 2);
    assert_eq!(world.players_in_instance(one), [hero]);
    assert!(world.players_in_instance(other).is_empty());
}

#[test]
fn monsters_return_and_never_pass_the_line() {
    let mut world = world();
    let copy = world.open_instance(0).unwrap();
    // Someone right outside, for them to come after.
    let outside = world.place_in_instance(copy, at(42, 25)).unwrap();
    let hero = player(&mut world, outside);
    let rat = rats_in(&world, copy)[0];
    kill(&mut world, hero, rat);
    assert_eq!(rats_in(&world, copy).len(), 2);
    for second in 1..=u64::from(RESPAWN) + 10 {
        pass(&mut world, second * 1000);
        for rat in rats_in(&world, copy) {
            let place = world.creature(rat).unwrap().position();
            assert!(world.is_inside_instance(place), "{place} after {second} s");
        }
    }
    assert_eq!(rats_in(&world, copy).len(), 3);
}

#[test]
fn teleports_lead_to_the_same_copy_when_it_has_the_place() {
    let mut world = world();
    let copy = world.open_instance(0).unwrap();
    let place = |world: &World, x, y| world.place_in_instance(copy, at(x, y)).unwrap();
    let start = place(&world, 21, 22);
    let hero = player(&mut world, start);
    world.follow_path(hero, [Direction::North], 1_000);
    let across = place(&world, 38, 28);
    assert_eq!(world.creature(hero).unwrap().position(), across);

    let start = place(&world, 22, 22);
    world.teleport(hero, start).unwrap();
    pass(&mut world, 10_000);
    world.follow_path(hero, [Direction::North], 10_000);
    assert_eq!(world.creature(hero).unwrap().position(), at(5, 5));
}

#[test]
fn a_closed_copy_leaves_nothing_behind() {
    let mut world = world();
    let copy = world.open_instance(0).unwrap();
    let here = world.place_in_instance(copy, at(26, 25)).unwrap();
    let hero = player(&mut world, here);
    let rat = rats_in(&world, copy)[0];
    kill(&mut world, hero, rat);
    assert!(!world.close_instance(copy), "someone is there");
    assert_eq!(world.instance_count(), 1);

    world.teleport(hero, at(5, 5)).unwrap();
    assert!(world.close_instance(copy));
    assert!(!world.close_instance(copy), "only once");
    assert_eq!((world.instance_count(), world.monster_count()), (0, 4));
    assert!(world.traits(here) == kinetix_data::map::TileTraits::default());
    assert_eq!(world.place_in_instance(copy, at(26, 25)), None);

    // The next one takes its place, whole again, and the one that was due to
    // return in the first does not come to the second.
    let next = world.open_instance(0).unwrap();
    assert_ne!(next, copy);
    assert_eq!(world.place_in_instance(next, at(26, 25)), Some(here));
    assert_eq!(rats_in(&world, next).len(), 3);
    assert_eq!(world.instance_at(here), Some(next));
    pass(&mut world, u64::from(RESPAWN) * 2000);
    assert_eq!(rats_in(&world, next).len(), 3);
    assert_eq!(world.monster_count(), 7);
}

#[test]
fn many_are_open_at_once_and_none_overlap() {
    let mut world = world();
    let copies: Vec<_> = (0..300).map(|_| world.open_instance(0).unwrap()).collect();
    let mut seen = HashSet::new();
    for &copy in &copies {
        for (x, y) in [(0, 0), (20, 20), (39, 29)] {
            let place = world.place_in_instance(copy, at(x, y)).unwrap();
            assert!(seen.insert(place));
            assert_eq!(world.instance_at(place), Some(copy));
            assert_eq!(world.true_place(place), at(x, y));
        }
    }
    assert_eq!(world.monster_count(), 4 + 300 * 3);
    assert!(copies.into_iter().all(|copy| world.close_instance(copy)));
    assert_eq!(world.monster_count(), 4);
    assert_eq!(world.open_instance(1), Err(InstanceRefusal::Unknown));
}

#[test]
fn only_as_many_as_the_rules_say_are_open() {
    let mut world = world();
    let rules = "hunt.maximum = 2\nboss.maximum = 1\n[[area]]\nname = \"Dragons\"\nmaximum = 1";
    world.instance_rules = InstanceRules::read(rules).unwrap();
    assert!(world.instance_problems()[0].contains("Dragons"));
    let first = world.open_instance(0).unwrap();
    world.open_instance(0).unwrap();
    assert_eq!(world.open_instance(0), Err(InstanceRefusal::Busy));
    assert_eq!(world.copies_of(0), 2);
    assert!(world.close_instance(first));
    assert!(world.open_instance(0).is_ok(), "one ended");
}

#[test]
fn birthplaces_of_copies_are_not_told() {
    let mut world = world();
    let before = world.birthplaces().count();
    world.open_instance(0).unwrap();
    assert_eq!(world.birthplaces().count(), before);
}

/// Lets a player go in: blessed, premium or not, and at the edge.
fn blessed(world: &mut World, character: u32, position: Position) -> CreatureId {
    let id = player(world, position);
    let creature = world.creature_mut(id).unwrap();
    let hero = creature.player_mut().unwrap();
    hero.character = character;
    hero.blessings[1..=5].fill(1);
    id
}

fn place(world: &World, id: CreatureId) -> Position {
    world.creature(id).unwrap().position()
}

fn settled() -> World {
    let mut world = world();
    world.instance_rules = InstanceRules::read(include_str!(
        "../../../data/systems/instances/instances.toml"
    ))
    .unwrap();
    assert!(world.settle_instances().unwrap().is_empty());
    world
}

#[test]
fn one_goes_in_and_out_at_the_edge() {
    let mut world = settled();
    assert_eq!(world.hunt_at_edge(at(20, 25)), Some(0));
    assert_eq!(world.hunt_at_edge(at(25, 25)), Some(0), "five steps");
    assert_eq!(world.hunt_at_edge(at(19, 25)), None, "outside");
    let hero = blessed(&mut world, 1, at(20, 26));
    let view = world.instance_view(hero).unwrap();
    assert!(!view.is_inside && view.refusal.is_none(), "{view:?}");
    assert_eq!((view.time.left, view.loot_loss), (7200, 20));

    let copy = world.enter_instance(hero).unwrap();
    assert_eq!(world.instance_at(place(&world, hero)), Some(copy));
    assert_eq!(world.true_place(place(&world, hero)), at(20, 26));
    assert!(world.instance_view(hero).unwrap().is_inside);

    // Past the line begins the map of everyone.
    world.follow_path(hero, [Direction::West], 0);
    pass(&mut world, 2_000);
    assert_eq!(place(&world, hero), at(19, 26));
    assert!(!world.is_in_instance(hero));

    // Not again at once, and to the same copy.
    world.teleport(hero, at(20, 26)).unwrap();
    let again = world.enter_instance(hero);
    assert!(matches!(again, Err(InstanceRefusal::Again(_))), "{again:?}");
    pass(&mut world, 13_000);
    assert_eq!(world.enter_instance(hero), Ok(copy));
    assert!(world.leave_instance(hero));
    assert_eq!(place(&world, hero), at(20, 26));
    assert!(!world.leave_instance(hero), "only once");
}

#[test]
fn who_is_not_ready_stays_out() {
    let mut world = settled();
    let hero = player(&mut world, at(20, 26));
    assert_eq!(
        world.enter_instance(hero),
        Err(InstanceRefusal::Blessings(5))
    );
    let other = blessed(&mut world, 2, at(20, 27));
    let set = |world: &mut World, change: fn(&mut Player)| {
        change(world.creature_mut(other).unwrap().player_mut().unwrap());
        world.enter_instance(other)
    };
    let red = set(&mut world, |it| it.skull = kinetix_game::Skull::Red);
    assert_eq!(red, Err(InstanceRefusal::Skull));
    assert!(set(&mut world, |it| it.skull = kinetix_game::Skull::None).is_ok());
    let fighter = blessed(&mut world, 4, at(21, 28));
    let blow = Strike {
        blow: Blow {
            amount: Some((1, 1)),
            aggressive: true,
            ..Blow::default()
        },
        ..Strike::default()
    };
    world.strike(Some(fighter), Aim::Creature(hero), &blow);
    let fights = world.enter_instance(fighter);
    assert_eq!(fights, Err(InstanceRefusal::Fighting));
    let far = blessed(&mut world, 3, at(5, 6));
    assert_eq!(world.enter_instance(far), Err(InstanceRefusal::TooFar));
}

#[test]
fn time_runs_out_and_may_be_bought_back() {
    let mut world = settled();
    let rules = "hunt.maximum = 1\nboss.maximum = 1\n[time]\nfree_minutes = 2\npremium_minutes = 3\nexperience_loss = 30\n\
                 [prices]\nhours = [100, 150]\nexperience = [75, 100]";
    world.instance_rules = InstanceRules::read(rules).unwrap();
    let hero = blessed(&mut world, 1, at(20, 26));
    world.set_bank(hero, 1_000_000);
    world.enter_instance(hero).unwrap();
    assert_eq!(
        world.instance_price(hero, InstanceGood::Hours),
        None,
        "it is whole"
    );
    pass(&mut world, 60_500);
    let time = world.instance_time(hero);
    assert_eq!((time.left, time.is_worse), (60, true));

    let price = world
        .instance_price(hero, InstanceGood::Experience)
        .unwrap();
    assert_eq!(price, 7_500, "for each level");
    assert!(
        world
            .buy_in_instance(hero, InstanceGood::Experience, 1)
            .is_err()
    );
    world
        .buy_in_instance(hero, InstanceGood::Experience, price)
        .unwrap();
    assert!(!world.instance_time(hero).is_worse);
    world
        .buy_in_instance(hero, InstanceGood::Hours, 10_000)
        .unwrap();
    assert_eq!(world.instance_time(hero).left, 120);
    pass(&mut world, 121_500);
    assert!(world.instance_time(hero).is_worse, "of the new hours");
    world
        .buy_in_instance(hero, InstanceGood::Hours, 15_000)
        .unwrap();
    assert_eq!(world.bank(hero), 1_000_000 - 7_500 - 10_000 - 15_000);
    pass(&mut world, 250_000);
    assert_eq!(world.instance_time(hero).left, 0);
    assert!(!world.is_in_instance(hero), "time is over");
    assert_eq!(place(&world, hero), at(20, 26));
    assert_eq!(
        world.instance_price(hero, InstanceGood::Hours),
        None,
        "two a day"
    );
    pass(&mut world, 280_000);
    assert_eq!(world.enter_instance(hero), Err(InstanceRefusal::NoTime));
}

#[test]
fn who_leaves_the_game_finds_its_place_for_a_while() {
    let mut world = settled();
    let hero = blessed(&mut world, 7, at(20, 26));
    let copy = world.enter_instance(hero).unwrap();
    let deep = world.place_in_instance(copy, at(33, 27)).unwrap();
    world.teleport(hero, deep).unwrap();
    // Saved at the closest way out, and not among the monsters.
    let edge = world.return_place(hero).unwrap();
    assert_eq!(world.instance_at(edge), None);
    assert!(is_hunt(edge.x - 1000, edge.y - 1000));
    world.remove_creature(hero);
    assert_eq!(world.kept_place(7), Some(deep));
    assert_eq!(world.kept_place(8), None);
    pass(&mut world, 500_000);
    assert_eq!(world.kept_place(7), Some(deep));
    pass(&mut world, 602_000);
    assert_eq!((world.kept_place(7), world.instance_count()), (None, 0));
}

#[test]
fn who_dies_in_a_copy_goes_to_the_temple_and_keeps_no_place() {
    let mut world = settled();
    let hero = blessed(&mut world, 7, at(20, 26));
    world.creature_mut(hero).unwrap().player_mut().unwrap().town = 1;
    let copy = world.enter_instance(hero).unwrap();
    let rat = rats_in(&world, copy)[0];
    kill(&mut world, rat, hero);
    assert_eq!(world.take_fallen(), [hero]);
    assert_eq!(world.return_place(hero), Some(at(4, 4)), "the temple");
    world.remove_creature(hero);
    assert_eq!(world.kept_place(7), None);
}

#[test]
fn a_party_shares_a_copy_and_strangers_have_another() {
    let mut world = settled();
    let ids = [1, 2, 3].map(|n| blessed(&mut world, n, at(20, 25 + u16::try_from(n).unwrap())));
    let [one, two, three] = ids;
    world.invite(one, two);
    world.join_party(two, one);
    let copy = world.enter_instance(one).unwrap();
    assert_eq!(world.enter_instance(two), Ok(copy));
    assert_ne!(world.enter_instance(three), Ok(copy));
    assert_eq!(world.instance_count(), 2);

    world.leave_party(two).unwrap();
    pass(&mut world, 30_000);
    assert_eq!(
        world.instance_at(place(&world, two)),
        Some(copy),
        "it was warned"
    );
    pass(&mut world, 70_000);
    let inside = [one, two].map(|id| world.is_in_instance(id));
    assert_eq!(inside.iter().filter(|it| **it).count(), 1, "{inside:?}");
}

#[test]
fn a_party_made_outside_goes_back_to_the_copy_of_one_of_them() {
    let mut world = settled();
    let ids = [1, 2].map(|n| blessed(&mut world, n, at(20, 25 + u16::try_from(n).unwrap())));
    let [one, two] = ids;
    let copy = world.enter_instance(one).unwrap();
    world.leave_instance(one);
    world.invite(one, two);
    world.join_party(two, one);
    // Even if who made it comes later.
    assert_eq!(world.enter_instance(two), Ok(copy));
    pass(&mut world, 11_000);
    assert_eq!(world.enter_instance(one), Ok(copy));
    pass(&mut world, 90_000);
    let inside = ids.map(|id| world.is_in_instance(id));
    assert_eq!(inside, [true; 2], "both belong there");

    // The party ends with nobody inside: the copy is again of who made it.
    world.leave_instance(one);
    world.leave_instance(two);
    world.leave_party(two).unwrap();
    pass(&mut world, 101_000);
    assert_eq!(world.enter_instance(one), Ok(copy));
}

#[test]
fn what_was_left_in_a_copy_goes_to_the_map() {
    let mut world = settled();
    let hero = blessed(&mut world, 1, at(20, 26));
    let copy = world.enter_instance(hero).unwrap();
    let here = world.place_in_instance(copy, at(22, 26)).unwrap();
    let coin = world.create_item(COIN, 7).unwrap();
    world.lay_down(here, coin).unwrap();
    world.leave_instance(hero);
    assert!(world.close_instance(copy));
    let coins = world.stack(at(22, 26)).unwrap().last().unwrap().look();
    assert_eq!((coins.type_id, coins.count), (COIN, 7));
}

/// Each new copy would bring them again.
#[test]
fn what_lies_on_the_map_cannot_be_taken_in_a_copy() {
    let mut world = settled();
    let hero = blessed(&mut world, 1, at(23, 27));
    let grab = |world: &mut World, from: Spot, stack, to| {
        let order = MoveOrder {
            from,
            stack,
            type_id: COIN,
            to: Spot::Tile(to),
            count: 1,
        };
        let now = world.now() + 2_000;
        world.set_time(now);
        world.move_item(hero, order, now);
        world.stack(to).unwrap().count() > 1
    };
    let look_in_bag = |world: &mut World, bag| {
        let order = UseOrder {
            spot: Spot::Tile(bag),
            stack: 1,
            type_id: BAG,
            on: UseOn::Itself { window: 0 },
        };
        let now = world.now() + 2_000;
        world.set_time(now);
        world.use_by_default(hero, order);
    };
    let inside_bag = Spot::Window {
        window: 0,
        index: 0,
    };

    let copy = world.enter_instance(hero).unwrap();
    let there = |world: &World, x, y| world.place_in_instance(copy, at(x, y)).unwrap();
    let (coin, bag) = (there(&world, 22, 28), there(&world, 24, 28));
    let (one, other) = (there(&world, 23, 26), there(&world, 22, 26));
    assert!(!grab(&mut world, Spot::Tile(coin), 1, one));
    look_in_bag(&mut world, bag);
    assert!(!grab(&mut world, inside_bag, 0, other));

    world.leave_instance(hero);
    assert!(grab(&mut world, Spot::Tile(at(22, 28)), 1, at(23, 26)));
    look_in_bag(&mut world, at(24, 28));
    assert!(grab(&mut world, inside_bag, 0, at(22, 26)));
}
