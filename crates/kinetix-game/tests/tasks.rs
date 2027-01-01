// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The task board, from the choice of a creature to what the points buy.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::sync::Arc;

use kinetix_core::{Data, ItemPlace, Position, StoredItem};
use kinetix_data::{
    draws::{Draw, DrawRules},
    items::{Extra, ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile, Town},
    spawns::Spawn,
    tasks::{Delivery, TaskOffer, TaskPrize, TaskRules},
};
use kinetix_game::{
    Aim, Beast, Blow, Creature, CreatureId, CreatureKind, GameEvent, MonsterKind, OfferState,
    Player, Reroll, Stage, Strike, TaskBoard, TaskDone, TaskFund, TaskOrder, TaskWindow, World,
    experience_for_level,
};

const GRASS: u16 = 1;
const BAG: u16 = 2;
const HAM: u16 = 3;
const TALISMAN: u16 = 4;
const INBOX: u16 = 23396;
/// A Sunday, at midday.
const START: u64 = 1_798_372_800;
const DAY: u64 = 86_400;

fn at(x: u16) -> Position {
    Position::new(100 + x, 100, 7)
}

fn rules() -> TaskRules {
    let folder = concat!(
        env!("CARGO_MANIFEST_DIR"),
        "/../../data/systems/task-board/"
    );
    let file = |name: &str| std::fs::read_to_string(format!("{folder}{name}"));
    let mut rules = TaskRules::read(|name| file(name).map_err(|it| it.to_string())).unwrap();
    for difficulty in &mut rules.difficulties {
        difficulty.stars = (1, 1);
        difficulty.kills = (2, 2);
        difficulty.weekly_kills = (3, 3);
    }
    rules.weekly.any_creature = 4;
    rules.talisman.item = TALISMAN;
    rules.deliveries = vec![Delivery {
        item: HAM,
        amount: (30, 30),
    }];
    rules.offers = vec![TaskOffer {
        name: "ham".into(),
        description: "".into(),
        price: 100,
        prize: TaskPrize::Item(HAM),
    }];
    rules
}

fn world() -> World {
    let mut types = ItemTypes::default();
    let plain = ItemType::default();
    types.insert(
        GRASS,
        ItemType {
            layer: Layer::Ground,
            ground_speed: 150,
            ..plain
        },
    );
    for type_id in [BAG, INBOX] {
        types.insert(
            type_id,
            ItemType {
                extra: Extra::Container,
                capacity: 20,
                takeable: true,
                ..plain
            },
        );
    }
    types.insert(
        HAM,
        ItemType {
            takeable: true,
            extra: Extra::Count,
            ware: HAM,
            ..plain
        },
    );
    types.insert(
        TALISMAN,
        ItemType {
            takeable: true,
            ..plain
        },
    );
    let tiles: Vec<_> = (0..20)
        .map(|x| RawTile {
            position: at(x),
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
        temple: at(0),
    });
    let mut world = World::new(map, types);
    world.choose_luck(1);
    world.set_epoch(START);
    world.set_server_save(9 * 3_600);
    world.task_rules = Arc::new(rules());
    for race in 1..=12 {
        define(&mut world, race, false);
    }
    define(&mut world, 99, true);
    world
}

fn define(world: &mut World, race: u16, reward_boss: bool) {
    world.define_monster(MonsterKind {
        name: format!("Ogre {race}").into(),
        key: format!("ogre {race}").into(),
        max_health: 10,
        speed: 200,
        reward_boss,
        beast: Some(Box::new(Beast {
            race,
            stars: 1,
            ..Beast::default()
        })),
        ..MonsterKind::default()
    });
}

fn hunter(world: &mut World, vocation: u8, data: Vec<(String, Data)>) -> CreatureId {
    let mut player = Player::default();
    player.character = 1;
    player.level = 60;
    player.experience = experience_for_level(60);
    player.vocation = vocation;
    player.town = 1;
    player.stamina_minutes = 2_000;
    player.capacity = 1_000_000;
    player.data = kinetix_game::Store::loaded(data);
    let mut creature = Creature::new("Hero", at(1), 10_000);
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn player(world: &mut World, id: CreatureId) -> &mut Player {
    world.creature_mut(id).unwrap().player_mut().unwrap()
}

fn board(world: &World, id: CreatureId) -> TaskBoard {
    world.task_board(id).unwrap().clone()
}

fn kill(world: &mut World, by: CreatureId, race: u16) {
    let name = format!("ogre {race}");
    let monster = world.create_monster(&name, at(3), None, true).unwrap();
    let strike = Strike {
        blow: Blow {
            amount: Some((1_000, 1_000)),
            ..Blow::default()
        },
        ..Strike::default()
    };
    world.strike(Some(by), Aim::Creature(monster), &strike);
    let now = world.now();
    world.take_due(now);
    assert!(world.creature(monster).is_none_or(|it| it.health() == 0));
}

fn own(id: u64, place: ItemPlace, type_id: u16, count: u16) -> StoredItem {
    StoredItem {
        id,
        place,
        type_id,
        count,
        attributes: Default::default(),
    }
}

#[test]
fn who_has_no_vocation_has_no_board() {
    let mut world = world();
    let id = hunter(&mut world, 0, Vec::new());
    assert!(world.task_board(id).is_none());
    world.order_task(id, TaskOrder::Claim);
    assert!(player(&mut world, id).tasks.bounty.is_empty());
}

#[test]
fn a_bounty_is_hunted_and_paid_once() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    assert_eq!(board(&world, id).bounty.len(), 3);
    world.order_task(id, TaskOrder::Select(9));
    assert_eq!(board(&world, id).bounty.len(), 3, "there is no such task");
    world.order_task(id, TaskOrder::Select(1));
    let tasks = board(&world, id).bounty;
    let [task] = tasks[..] else {
        panic!("one is hunted")
    };
    assert_eq!(task.stage, Stage::Hunted);
    // Neither another race, nor one that is not finished, nor a boss counts.
    kill(&mut world, id, if task.race == 1 { 2 } else { 1 });
    kill(&mut world, id, 99);
    assert_eq!(board(&world, id).bounty[0].current, 0);
    world.order_task(id, TaskOrder::Claim);
    assert_eq!(board(&world, id).bounty_points, 0);
    world.take_events();
    kill(&mut world, id, task.race);
    kill(&mut world, id, task.race);
    assert_eq!(board(&world, id).bounty[0].stage, Stage::Done);
    let done = world.take_events().into_iter();
    let done = done.filter(|it| matches!(it, GameEvent::TaskDone { .. }));
    let expected = TaskDone::Bounty(task.race);
    let done: Vec<_> = done.collect();
    assert!(matches!(done[..], [GameEvent::TaskDone { done, .. }] if done == expected));
    // It cannot be thrown away, and gives its prize once.
    player(&mut world, id).tasks.rerolls = 1;
    world.order_task(id, TaskOrder::Reroll);
    assert_eq!(board(&world, id).rerolls, 1);
    let before = player(&mut world, id).experience;
    for _ in 0..3 {
        world.order_task(id, TaskOrder::Claim);
    }
    let now = board(&world, id);
    assert_eq!(now.bounty_points, u32::from(task.points));
    assert_eq!(now.rerolls, 2);
    assert_eq!(now.bounty.len(), 3);
    let gained = player(&mut world, id).experience - before;
    assert_eq!(gained, u64::from(task.experience));
}

/// Ogres 1 to 6 live on the map. Of them, 1 is never drawn and 2 is no prey;
/// 7 is drawn all the same, and 8 only as the creature of the day.
fn settle(world: &mut World) -> Vec<String> {
    let births = (1..=6).map(|race| Spawn {
        name: format!("Ogre {race}").into(),
        position: at(10 + race),
        seconds: 60,
        others: Vec::new(),
    });
    assert_eq!(world.populate(&births.collect::<Vec<_>>()).0, 6);
    let rules = "only_born_on_the_map = true
        [everywhere]
        never = [\"ogre 1\", \"Unicorn\"]
        always = [\"Ogre 7\"]
        [prey]
        never = [\"Ogre 2\"]
        [creature_of_the_day]
        always = [\"Ogre 8\"]";
    world.draw_rules = Arc::new(DrawRules::read(rules).unwrap());
    world.settle_draws()
}

#[test]
fn only_who_can_be_found_is_drawn() {
    let mut world = world();
    assert!(world.may_draw(Draw::Tasks, 12), "nobody took a place yet");
    assert_eq!(settle(&mut world), ["Unicorn"]);
    let world_now = &world;
    let drawn = |draw| (1..=12).filter(move |&race| world_now.may_draw(draw, race));
    assert!(drawn(Draw::Tasks).eq([2, 3, 4, 5, 6, 7]));
    assert!(drawn(Draw::Prey).eq([3, 4, 5, 6, 7]));
    assert!(drawn(Draw::CreatureOfTheDay).eq([2, 3, 4, 5, 6, 7, 8]));
    for _ in 0..20 {
        let id = hunter(&mut world, 4, Vec::new());
        let board = board(&world, id);
        assert_eq!(board.bounty.len(), 3);
        let races = board.bounty.iter().map(|it| it.race);
        let mut races = races.chain(board.week.kills.iter().map(|it| it.race));
        assert!(races.all(|race| (2..=7).contains(&race)));
    }
}

#[test]
fn a_world_without_monsters_leaves_nobody_out() {
    let mut world = world();
    let rules = DrawRules::read("only_born_on_the_map = true").unwrap();
    world.draw_rules = Arc::new(rules);
    assert!(world.settle_draws().is_empty());
    assert!((1..=12).all(|race| world.may_draw(Draw::Tasks, race)));
}

#[test]
fn a_task_nobody_can_do_is_changed_but_not_one_that_is_done() {
    for (stage, stays) in [(Stage::Hunted, false), (Stage::Done, true)] {
        let mut world = world();
        settle(&mut world);
        let id = hunter(&mut world, 4, Vec::new());
        let tasks = &mut player(&mut world, id).tasks;
        tasks.bounty.truncate(1);
        tasks.bounty[0].race = 12;
        tasks.bounty[0].stage = stage;
        // Any order looks at the whole board first.
        world.order_task(id, TaskOrder::ClaimReroll);
        let races: Vec<_> = board(&world, id).bounty.iter().map(|it| it.race).collect();
        assert_eq!(races == [12], stays, "{races:?}");
        assert_eq!(races.contains(&12), stays);
    }
}

#[test]
fn a_place_for_a_creature_no_task_asks_for_is_refused_aloud() {
    let mut world = world();
    settle(&mut world);
    let id = hunter(&mut world, 4, Vec::new());
    for (race, taken) in [(12, 0), (3, 3)] {
        world.take_events();
        let fill = TaskOrder::FillPlace {
            place: 0,
            race,
            liked: true,
        };
        world.order_task(id, fill);
        assert_eq!(board(&world, id).places[0].liked, taken);
        let told = world
            .take_events()
            .into_iter()
            .any(|it| format!("{it:?}").contains("No task asks"));
        assert_eq!(told, taken == 0);
    }
}

#[test]
fn a_reroll_is_given_once_a_day() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    world.order_task(id, TaskOrder::Reroll);
    assert_eq!(world.reroll_of_the_day(id), Reroll::Available);
    for _ in 0..2 {
        world.order_task(id, TaskOrder::ClaimReroll);
    }
    assert_eq!(board(&world, id).rerolls, 1);
    assert_eq!(world.reroll_of_the_day(id), Reroll::Claimed);
    world.set_epoch(START + DAY);
    assert_eq!(world.reroll_of_the_day(id), Reroll::Available);
    player(&mut world, id).tasks.rerolls = 10;
    assert_eq!(world.reroll_of_the_day(id), Reroll::Full);
}

#[test]
fn a_creature_is_in_one_place_and_the_unwanted_do_not_come() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    let fill = |place, race, liked| TaskOrder::FillPlace { place, race, liked };
    for (order, expected) in [
        (fill(1, 5, true), (0, 0)),
        (fill(0, 77, true), (0, 0)),
        (fill(0, 99, true), (0, 0)),
        (fill(0, 5, false), (0, 5)),
        (fill(0, 5, true), (0, 5)),
        (fill(0, 6, false), (0, 5)),
        (fill(0, 6, true), (6, 5)),
    ] {
        world.order_task(id, order);
        let place = board(&world, id).places[0];
        assert_eq!((place.liked, place.unwanted), expected, "{order:?}");
    }
    player(&mut world, id).tasks.rerolls = 100;
    let mut liked = 0;
    for _ in 0..100 {
        world.order_task(id, TaskOrder::Reroll);
        let tasks = board(&world, id).bounty;
        assert!(tasks.iter().all(|it| it.race != 5));
        liked += usize::from(tasks.iter().any(|it| it.race == 6));
    }
    assert!(liked > 50, "{liked}");
    // It leaves only for a price, and another place costs too.
    let clear = TaskOrder::ClearPlace {
        place: 0,
        liked: false,
    };
    world.order_task(id, clear);
    assert_eq!(board(&world, id).places[0].unwanted, 5);
    assert!(world.change_task_fund(id, TaskFund::Bounty, 310));
    world.order_task(id, clear);
    world.order_task(id, clear);
    world.order_task(id, TaskOrder::OpenPlace);
    world.order_task(id, TaskOrder::OpenPlace);
    let now = board(&world, id);
    assert_eq!((now.places[0].unwanted, now.bounty_points), (0, 0));
    assert!(now.places[1].open && !now.places[2].open);
}

#[test]
fn a_week_is_paid_on_monday() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    world.order_task(id, TaskOrder::ChooseWeek(3));
    assert!(!board(&world, id).week.began, "the level is too low");
    world.order_task(id, TaskOrder::ChooseWeek(1));
    world.order_task(id, TaskOrder::ChooseWeek(0));
    let week = board(&world, id).week;
    assert_eq!((week.difficulty, week.any.required), (1, 8));
    assert_eq!((week.kills.len(), week.deliveries.len()), (5, 1));
    let until = week.ends_at - START;
    assert!((1..=2 * DAY).contains(&until), "{until}");
    let race = week.kills[0].race;
    for _ in 0..5 {
        kill(&mut world, id, race);
    }
    let week = board(&world, id).week;
    assert_eq!((week.kills[0].current, week.any.current), (3, 5));
    assert_eq!((week.kills_done, week.points, week.soulseals), (1, 50, 1));
    assert_eq!(player(&mut world, id).task_points(), 0);
    // The expansion brings more at once.
    world.expand_tasks(id, true);
    assert_eq!(board(&world, id).week.kills.len(), 8);
    world.set_epoch(START + 2 * DAY);
    for _ in 0..2 {
        world.order_task(id, TaskOrder::Show(TaskWindow::Weekly));
    }
    let now = board(&world, id);
    assert_eq!((now.soulseals, now.week.began), (1, false));
    assert_eq!(now.week.kills_done, 1, "the window sums it up");
    assert_eq!(player(&mut world, id).task_points(), 50);
}

#[test]
fn a_delivery_takes_what_is_carried_and_then_the_stash() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    world.order_task(id, TaskOrder::ChooseWeek(0));
    world.equip(
        id,
        vec![
            own(1, ItemPlace::Body(3), BAG, 1),
            own(2, ItemPlace::Inside(1), HAM, 20),
        ],
    );
    assert!(world.add_stashed(id, HAM, 9));
    world.order_task(id, TaskOrder::Deliver(0));
    assert_eq!(world.at_hand(id, &[HAM]), [29], "one is missing");
    assert!(!board(&world, id).week.deliveries[0].done);
    assert!(world.add_stashed(id, HAM, 5));
    for _ in 0..2 {
        world.order_task(id, TaskOrder::Deliver(0));
    }
    let week = board(&world, id).week;
    assert!(week.deliveries[0].done);
    assert_eq!((week.deliveries_done, week.points), (1, 75));
    assert_eq!(world.count_carried(id, HAM, None), 0);
    assert_eq!(world.stashed(id, HAM), 4);
}

#[test]
fn points_buy_and_never_go_below_zero() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    world.order_task(id, TaskOrder::Buy(1));
    world.order_task(id, TaskOrder::Buy(77));
    assert_eq!(board(&world, id).wheel, 0);
    world.give_task_points(id, 350, false);
    assert!(world.change_task_fund(id, TaskFund::Elite, 2_600));
    assert!(!world.change_task_fund(id, TaskFund::Elite, -2_601));
    let before = world.wheel_points(id).1;
    for index in [1, 1, 1, 2, 3, 4, 3] {
        world.order_task(id, TaskOrder::Buy(index));
    }
    let now = board(&world, id);
    assert_eq!((now.wheel, now.elite_wheel), (2, 1));
    assert_eq!(world.wheel_points(id).1, before + 3);
    assert!(now.weekly_talisman && !now.more_rerolls);
    assert_eq!(now.elite_points, 0);
    assert_eq!(player(&mut world, id).task_points(), 50);
    let stall = world.task_stall(id).unwrap();
    assert_eq!(stall.offers[0].1, OfferState::TooExpensive);
    assert_eq!(stall.talisman.1, OfferState::Bought);
}

#[test]
fn what_was_kept_before_goes_on() {
    let mut world = world();
    let kept = |name: &str, value| (format!("task-board.{name}"), value);
    let id = hunter(
        &mut world,
        4,
        vec![
            kept("general.bounty-points", Data::Whole(40)),
            kept("bounty.task-count", Data::Whole(1)),
            kept("bounty.task-0.race-id", Data::Whole(7)),
            kept("bounty.task-0.required", Data::Whole(5)),
            kept("bounty.task-0.current", Data::Whole(4)),
            kept("bounty.task-0.state", Data::Whole(1)),
        ],
    );
    kill(&mut world, id, 7);
    let now = board(&world, id);
    assert_eq!((now.bounty_points, now.bounty[0].stage), (40, Stage::Done));
    let player = player(&mut world, id);
    player.keep_tasks();
    let current = player.data.get("task-board.bounty.task-0.current");
    assert_eq!(current, Some(&Data::Whole(5)));
}

#[test]
fn the_soulpit_is_let_choose_once() {
    let mut world = world();
    let id = hunter(&mut world, 4, Vec::new());
    assert!(world.pit_price(id, 7).is_err());
    assert!(world.change_task_fund(id, TaskFund::Soulseals, 20));
    assert!(world.open_pit(id));
    assert_eq!(world.pit_price(id, 7), Ok(20));
    assert!(world.pit_price(id, 7).is_err());
    world.open_pit(id);
    assert!(world.pit_price(id, 777).is_err());
}

#[test]
fn finished_tasks_count_for_the_battle_pass() {
    let main = include_str!("../../../data/systems/battle-pass/battle-pass.toml")
        .replace("enabled = false", "enabled = true")
        .replace("count = 2", "count = 1");
    let mission = |goal: &str, rank: &str, number: u8| {
        format!(
            "[[mission]]\nrank = \"{rank}\"\nkey = \"{goal}-{number}\"\n\
             name = \"x\"\ngoal = \"{goal}\"\namount = 1\n"
        )
    };
    let of_all = |number| {
        mission("finish-bounty", "bronze", number)
            + &mission("finish-weekly-task", "silver", number)
            + &mission("kill-boss", "gold", number)
            + &mission("train", "daily", number)
    };
    let missions: String = (0..4).map(of_all).collect();
    let season = "number = 1\nname = \"x\"\nfirst_day = \"2026-12-27\"\n\
                  weeks = 8\nlevels = 9\nlevel_points = 100\n";
    let seasons = [("1".to_owned(), season.to_owned() + &missions)];
    let passes = kinetix_data::pass::PassBook::read(&main, &seasons).unwrap();
    let mut world = world();
    world.passes = Arc::new(passes);
    let id = hunter(&mut world, 4, Vec::new());
    let points = |world: &mut World| world.battle_pass(id).unwrap().points;
    world.order_task(id, TaskOrder::Select(1));
    let race = board(&world, id).bounty[0].race;
    kill(&mut world, id, race);
    assert_eq!(points(&mut world), 0);
    kill(&mut world, id, race);
    assert_eq!(points(&mut world), 100);
    // Taking the prize is not finishing it again.
    world.order_task(id, TaskOrder::Claim);
    assert_eq!(points(&mut world), 100);
    world.order_task(id, TaskOrder::ChooseWeek(0));
    assert!(world.stock_deliveries(id) > 0);
    world.order_task(id, TaskOrder::Deliver(0));
    assert_eq!(points(&mut world), 300);
}
