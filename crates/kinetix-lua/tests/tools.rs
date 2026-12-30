// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The tools of the server's own scripts: alone in a small world, and with
//! the quests of Canary on the real map, which needs the content:
//!
//! `cargo test --release -p kinetix-lua --test tools -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing, clippy::panic)]

mod common;

use common::{Game, own_scripts};
use kinetix_core::{Data, Position, Spot};
use kinetix_data::{
    items::{Extra, FloorChange, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Creature, CreatureId, CreatureKind, GameEvent, ItemRef, Player, Tactics, UseOn, World,
};
use kinetix_lua::Folders;

const ITSELF: UseOn = UseOn::Itself { window: 0 };
const GRASS: u16 = 100;
const WALL: u16 = 101;
const BACKPACK: u16 = 2854;
const STONE: u16 = 103;
const SPOT: u16 = 386;
const PILE: u16 = 606;
const HOLE: u16 = 607;
const SAND: u16 = 231;
const COIN: u16 = 3042;
const ROPE: u16 = 3003;
const SHOVEL: u16 = 3457;
const PICK: u16 = 3456;
const GEM: u16 = 44602;
const FRAGMENT: u16 = 46625;
const CRUSHER: u16 = 46627;
const AMBER: u16 = 46628;
const AGENT: u16 = 9596;

fn at(x: u16, y: u16, z: u8) -> Position {
    Position::new(100 + x, 100 + y, z)
}

/// Two floors of grass, 7 by 7. `special` replaces the ground of some tiles,
/// or puts something on it.
fn game(special: &[(Position, u16)]) -> Game {
    game_with(special, &[])
}

/// The same, with some tiles in a protection zone.
fn game_with(special: &[(Position, u16)], safe: &[Position]) -> Game {
    let loose = ItemType::default();
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..loose
    };
    let hole = ItemType {
        floor_change: Some(FloorChange::Down),
        ..ground
    };
    for id in [GRASS, SPOT, PILE, SAND] {
        types.insert(id, ground);
    }
    for id in [HOLE, 615] {
        types.insert(id, hole);
    }
    types.insert(
        WALL,
        ItemType {
            layer: Layer::Bottom,
            fixed: true,
            blocks: true,
            ..loose
        },
    );
    let carried = ItemType {
        takeable: true,
        ..loose
    };
    types.insert(
        BACKPACK,
        ItemType {
            capacity: 20,
            extra: Extra::Container,
            wear: Some(Wear::Slot(3)),
            ..carried
        },
    );
    types.insert(STONE, carried);
    for id in [COIN, GEM, FRAGMENT] {
        let extra = Extra::Count;
        types.insert(id, ItemType { extra, ..carried });
    }
    for id in [ROPE, SHOVEL, PICK, AGENT, AGENT + 1, AMBER, CRUSHER] {
        let extra = if id == CRUSHER {
            Extra::Charges
        } else {
            Extra::Nothing
        };
        types.insert(
            id,
            ItemType {
                aimed: true,
                extra,
                ..carried
            },
        );
    }
    let tiles: Vec<_> = (0..98)
        .map(|n| {
            let position = at(n % 7, n / 7 % 7, if n < 49 { 7 } else { 8 });
            let here = special.iter().filter(|(place, _)| *place == position);
            let mut items = vec![GRASS];
            for &(_, id) in here {
                if types.get(id).unwrap().layer == Layer::Ground {
                    items[0] = id;
                } else {
                    items.push(id);
                }
            }
            let item = |type_id| RawItem {
                type_id,
                details: None,
            };
            RawTile {
                position,
                flags: u32::from(safe.contains(&position)),
                items: items.into_iter().map(item).collect(),
                ..RawTile::default()
            }
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    world.digging = common::digging();
    let game = Game::new(world, at(3, 2, 7));
    let report = game.load(&Folders {
        own: own_scripts(),
        ported: None,
    });
    assert!(report.waiting.is_empty());
    game
}

impl Game {
    fn friend(&self, at: Position) -> CreatureId {
        let mut creature = Creature::new("Friend", at, 100);
        let mut player = Player::default();
        player.character = 8;
        player.level = 20;
        creature.kind = CreatureKind::Player(Box::new(player));
        let id = self.world.borrow_mut().add_creature(creature);
        self.engine.settle(self.now);
        id
    }
}

#[test]
fn a_rope_climbs_and_pulls_up_people_and_items() {
    let hole = at(3, 3, 7);
    let mut game = game(&[(hole, 615), (at(3, 3, 8), SPOT)]);
    game.place(at(3, 3, 8));
    game.work(ROPE, at(3, 3, 8));
    assert_eq!(game.position(), at(3, 4, 7), "south of the hole");

    let friend = game.friend(at(3, 3, 8));
    game.lay(STONE, 1, at(3, 3, 8));
    game.work_on(ROPE, hole, 615);
    assert_eq!(game.place_of(friend), at(3, 4, 7));
    game.work_on(ROPE, hole, 615);
    assert!(game.types_at(at(3, 4, 7)).contains(&STONE));
    assert!(!game.types_at(at(3, 3, 8)).contains(&STONE));
    game.told();
    // The rope the player climbed with was left there, and comes last.
    game.work_on(ROPE, hole, 615);
    game.told();
    game.work_on(ROPE, hole, 615);
    assert_eq!(game.told(), ["Sorry, not possible."]);
}

#[test]
fn a_rope_goes_around_what_is_in_the_way() {
    let hole = at(3, 3, 7);
    let mut game = game(&[(hole, 615), (at(3, 4, 7), WALL), (at(3, 3, 8), SPOT)]);
    game.place(at(3, 3, 8));
    game.work(ROPE, at(3, 3, 8));
    assert_eq!(game.position(), at(3, 2, 7));
}

#[test]
fn a_rope_pulls_nobody_who_fought_into_safety() {
    let (hole, below, safe) = (at(3, 3, 7), at(3, 3, 8), at(3, 4, 7));
    let mut game = game_with(&[(hole, 615)], &[safe]);
    let friend = game.friend(below);
    let victim = game.friend(at(4, 3, 8));
    game.work_on(ROPE, hole, 615);
    assert_eq!(game.place_of(friend), safe, "it has not fought");

    let mut world = game.world.borrow_mut();
    world.teleport(friend, below).unwrap();
    world
        .creature_mut(victim)
        .unwrap()
        .player_mut()
        .unwrap()
        .character = 9;
    let tactics = Tactics {
        pvp: 3,
        ..Tactics::default()
    };
    world.set_tactics(friend, tactics);
    world.attack(friend, Some(victim));
    drop(world);
    game.live(5_000);
    assert!(
        game.world
            .borrow()
            .creature(friend)
            .unwrap()
            .player()
            .unwrap()
            .is_locked()
    );
    game.work_on(ROPE, hole, 615);
    assert_eq!(game.place_of(friend), below);
    common::forgive_scripts();
}

#[test]
fn a_shovel_takes_everyone_down_and_a_pick_nobody() {
    for (tool, hole) in [(SHOVEL, HOLE), (PICK, 615)] {
        let pile = at(3, 3, 7);
        let mut game = game(&[(pile, PILE)]);
        let friend = game.friend(pile);
        game.work_on(tool, pile, PILE);
        assert_eq!(game.types_at(pile), [hole]);
        let below = at(3, 3, 8);
        let fell = [game.position(), game.place_of(friend)] == [below; 2];
        let stayed = [game.position(), game.place_of(friend)] == [at(3, 2, 7), pile];
        assert!(if tool == SHOVEL { fell } else { stayed });
    }
}

#[test]
fn a_shovel_digs_under_who_is_clicked() {
    let pile = at(3, 3, 7);
    let mut game = game(&[(pile, PILE)]);
    let friend = game.friend(pile);
    let here = game.position();
    game.lay(SHOVEL, 1, here);
    game.lay(STONE, 1, pile);
    game.use_at(here, SHOVEL, UseOn::Creature(friend));
    assert!(game.types_at(pile).contains(&HOLE));
    assert_eq!(game.place_of(friend), at(3, 3, 8));
    assert_eq!(game.position(), at(3, 3, 8));
}

#[test]
fn sand_rests_after_something_was_found() {
    let sand = at(3, 3, 7);
    let mut game = game(&[(sand, SAND)]);
    // Every time something, and always a coin.
    let mut always = common::digging();
    let list = always.sands.get_mut(&SAND).unwrap();
    list.chance = 100;
    list.finds.truncate(1);
    game.world.borrow_mut().digging = always;
    let dig = |game: &mut Game| {
        game.now += 2_000;
        game.world.borrow_mut().set_time(game.now);
        game.work_on(SHOVEL, sand, SAND);
    };
    let sum = |game: &Game| {
        let world = game.world.borrow();
        let stack = world.stack(sand).into_iter().flatten();
        stack
            .map(|item| match item {
                ItemRef::Own(item) if item.type_id() == COIN => u32::from(item.count()),
                _ => 0,
            })
            .sum::<u32>()
    };
    dig(&mut game);
    assert_eq!(sum(&game), 1);
    dig(&mut game);
    assert_eq!(sum(&game), 1, "nothing more for an hour");
    game.wait(3_600_000);
    dig(&mut game);
    assert_eq!(sum(&game), 2);
}

#[test]
fn sand_the_map_marks_may_open_and_other_marks_are_for_scripts() {
    let (hollow, marked) = (at(3, 3, 7), at(2, 3, 7));
    let mut game = game(&[(hollow, SAND), (marked, SAND)]);
    let mut always = common::digging();
    let list = always.sands.get_mut(&SAND).unwrap();
    list.hollow.as_mut().unwrap().chance = 100;
    game.world.borrow_mut().digging = always;
    for (place, mark) in [("103, 103", 100), ("102, 103", 101)] {
        game.run(&format!(
            "world.tile(world.position({place}, 7)):item({SAND}):set_attribute('action_id', {mark})"
        ));
    }
    game.work_on(SHOVEL, marked, SAND);
    game.work_on(SHOVEL, hollow, SAND);
    assert_eq!(game.types_at(marked), [SAND]);
    assert_eq!(game.types_at(hollow), [615]);
    assert_eq!(game.position(), at(3, 2, 7), "nobody falls");
}

#[test]
fn a_rope_leaves_what_scripts_count_on() {
    let (hole, below) = (at(3, 3, 7), at(3, 3, 8));
    let mut game = game(&[(hole, 615)]);
    game.lay(STONE, 1, below);
    game.run(&format!(
        "world.tile(world.position(103, 103, 8)):item({STONE}):set_attribute('unique_id', 5000)"
    ));
    game.told();
    game.work_on(ROPE, hole, 615);
    assert_eq!(game.told(), ["You cannot move this object."]);
    assert!(game.types_at(below).contains(&STONE));
}

#[test]
fn crushers_break_gems_and_wear_out() {
    let mut game = game(&[]);
    game.draw(4);
    game.run(&format!(
        "local it = world.players()[1]; assert(it:give({BACKPACK})); assert(it:give({GEM}, 15))"
    ));
    let find = |game: &Game, type_id: u16| {
        let world = game.world.borrow();
        let bag = world.worn_handle(game.player, 3).unwrap();
        let bag = world.item_of(bag).unwrap().contents().unwrap();
        let mut inside = world.inside(bag);
        inside
            .position(|item| world.item_of(item).unwrap().type_id() == type_id)
            .map(|index| u8::try_from(index).unwrap())
    };
    game.use_from(Spot::Body(3), 0, BACKPACK, UseOn::Itself { window: 0 });
    let crush = |game: &mut Game, tool: u16| {
        let index = find(game, GEM).unwrap();
        let on = UseOn::Thing {
            spot: Spot::Window { window: 0, index },
            stack: 0,
            type_id: GEM,
        };
        let here = game.position();
        game.use_at(here, tool, on);
    };
    let here = game.position();
    game.lay(AMBER, 1, here);
    crush(&mut game, AMBER);
    assert_eq!((game.carried(GEM), game.carried(FRAGMENT)), (5, 40));
    crush(&mut game, AMBER);
    assert_eq!((game.carried(GEM), game.carried(FRAGMENT)), (0, 60));

    game.run(&format!("assert(world.players()[1]:give({GEM}, 3))"));
    game.lay(CRUSHER, 2, here);
    crush(&mut game, CRUSHER);
    crush(&mut game, CRUSHER);
    assert_eq!((game.carried(GEM), game.carried(FRAGMENT)), (1, 68));
    assert!(!game.types_at(here).contains(&CRUSHER), "it wore out");

    // Not from the ground.
    game.told();
    let place = at(3, 3, 7);
    game.lay(GEM, 2, place);
    game.work_on(AMBER, place, GEM);
    assert!(game.types_at(place).contains(&GEM));
    assert_eq!(game.told().len(), 1);
}

#[test]
fn a_tool_of_agents_jams() {
    let pile = at(3, 3, 7);
    let mut game = game(&[(pile, PILE)]);
    game.draw(1);
    game.work_on(AGENT, pile, PILE);
    let here = game.position();
    assert_eq!(game.types_at(pile), [PILE], "it did nothing");
    assert!(game.types_at(here).contains(&(AGENT + 1)));
    game.events();
    game.use_at(here, AGENT + 1, ITSELF);
    let said = |event: &GameEvent| matches!(event, GameEvent::Said { text, .. } if text.contains("jammed"));
    assert!(game.events().iter().any(said));

    game.draw(100);
    game.work_on(AGENT, pile, PILE);
    assert_eq!(game.position(), at(3, 3, 8), "another one digs");
}

/// The tools and the quests of Canary that want them, in one place.
#[test]
#[ignore = "needs the content and the map"]
fn tools_work_on_the_real_map() {
    let (mut game, report) = Game::on_the_real_map();
    let ours = |text: &&String| text.contains("tools");
    assert_eq!(report.waiting.iter().find(ours), None);
    assert_eq!(report.broken.iter().find(ours), None);
    game.run(&format!("assert(world.players()[1]:give({BACKPACK}))"));
    game.draw(50);
    let progress = |game: &Game, name: &str| {
        let world = game.world.borrow();
        let known = world.creature(game.player).unwrap().player().unwrap();
        let data = known.data.get(&format!("achievements.{name}-progress"));
        data.cloned()
    };

    // A pile opens, takes the player down and closes again.
    let pile = Position::new(32_584, 32_127, 7);
    game.stand_beside(pile);
    game.work_on(SHOVEL, pile, PILE);
    assert_eq!(game.position(), Position::new(pile.x, pile.y, 8));
    assert!(game.types_at(pile).contains(&HOLE));
    assert_eq!(progress(&game, "The Undertaker"), Some(Data::Whole(1)));
    game.stand_beside(pile);
    game.live(301_000);
    assert!(game.types_at(pile).contains(&PILE));

    // Weak ground opens again after it closed.
    let earth = Position::new(31_979, 31_564, 8);
    game.stand_beside(earth);
    game.work_on(PICK, earth, 372);
    assert!(game.types_at(earth).contains(&394));
    game.live(301_000);
    assert!(game.types_at(earth).contains(&354));
    game.work_on(PICK, earth, 354);
    assert!(game.types_at(earth).contains(&394));

    // Grass, and what it counts for.
    let grass = Position::new(32_630, 31_606, 7);
    game.stand_beside(grass);
    game.work_on(3330, grass, 3696);
    assert!(game.types_at(grass).contains(&3695));
    let count = progress(&game, "Nothing Can Stop Me");
    assert_eq!(count, Some(Data::Whole(1)));

    // Wheat, by a tool of agents.
    let wheat = Position::new(17_057, 16_902, 7);
    game.stand_beside(wheat);
    game.work_on(AGENT, wheat, 3653);
    assert!(game.types_at(wheat).contains(&3605));

    // A quest that wants a pick: this stone goes away and comes back.
    let stone = Position::new(32_648, 32_134, 10);
    game.stand_beside(stone);
    game.work_on(PICK, stone, 1772);
    assert!(!game.types_at(stone).contains(&1772));
    game.live(21_000);
    assert!(game.types_at(stone).contains(&1772));
    game.work_on(9598, stone, 1772);
    assert!(!game.types_at(stone).contains(&1772));

    game.told();
    let here = game.position();
    game.lay(2906, 1, here);
    game.use_at(here, 2906, ITSELF);
    assert!(game.told()[0].starts_with("The time is "));

    // A cake and its fruit.
    game.run("local it = world.players()[1]; assert(it:give(6277)); it:hand(3585)");
    game.lay(3585, 1, here);
    game.work_on(3469, here, 3585);
    assert_eq!((game.carried(6277), game.carried(6278)), (0, 1));
}

/// Ropes and shovels on everything the map has for them, and the spell.
#[test]
#[ignore = "needs the content and the map"]
fn holes_of_the_real_map_can_be_left() {
    let (mut game, _) = Game::on_the_real_map();
    let mut spots = Vec::new();
    {
        let world = game.world.borrow();
        let types = world.item_types();
        assert!(world.digging.types().all(|id| types.get(id).is_some()));
        let content = common::content().join("world/otservbr.otbm");
        let map = BaseMap::load(std::fs::File::open(content).unwrap(), types).unwrap();
        for (position, _) in map.tiles() {
            if world.is_rope_spot(position) {
                spots.push(position);
            }
        }
    }
    let mut closed = Vec::new();
    let mut world = game.world.borrow_mut();
    for &spot in &spots {
        world.teleport(game.player, spot).unwrap();
        if world.climb_rope(game.player, spot).is_err() {
            closed.push(spot);
        }
    }
    drop(world);
    println!("{} rope spots, closed: {closed:?}", spots.len());
    assert!(spots.len() > 500 && closed.len() * 20 < spots.len());

    let spot = *spots.iter().find(|spot| !closed.contains(spot)).unwrap();
    let mut world = game.world.borrow_mut();
    let player = world
        .creature_mut(game.player)
        .unwrap()
        .player_mut()
        .unwrap();
    (player.rank, player.mana, player.max_mana) = (6, 1_000, 1_000);
    drop(world);
    game.place(spot);
    game.now += 10_000;
    game.world.borrow_mut().set_time(game.now);
    assert!(game.engine.say(game.player, "exani tera", game.now));
    assert_eq!(game.position().z, spot.z - 1, "{:?}", game.told());
}

#[test]
fn a_script_may_remove_later_what_it_created() {
    let mut game = game(&[]);
    game.run(&format!(
        "local spot = world.create({STONE}, 1, world.position(103, 103, 7)) \
         local coins = world.create({COIN}, 3, world.position(102, 102, 7)) \
         local more = world.create({COIN}, 2, world.position(102, 102, 7)) \
         after(1000, function() assert(spot:remove()) assert(more:exists()) end)"
    ));
    assert!(game.types_at(at(3, 3, 7)).contains(&STONE));
    game.live(1_500);
    assert!(!game.types_at(at(3, 3, 7)).contains(&STONE));
}
