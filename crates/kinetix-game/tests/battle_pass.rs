// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The battle pass, from the first day of a season to its last one.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::sync::Arc;

use kinetix_core::{Data, Day, Position};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile, Town},
    pass::{PassBook, Rank, Track},
};
use kinetix_game::{
    Aim, BattlePass, Beast, Blow, Boss, BossRank, ContainerId, Creature, CreatureId, CreatureKind,
    ItemRef, MonsterKind, PassMission, Player, Strike, World, experience_for_level, slot,
};

const GRASS: u16 = 1;
const INBOX: u16 = 23_396;
const COIN: u16 = 10;
const SWORD: u16 = 11;
const AXE: u16 = 12;
const WAND: u16 = 15;
const DAY: u64 = 86_400;

/// One mission of each week and one of the day: rats for bronze, dragons for
/// silver, training for gold.
const MAIN: &str = r#"
enabled = true
daily = { points = 30, count = 1 }
bronze = { points = 100, count = 1 }
silver = { points = 200, count = 0 }
gold = { points = 300, count = 0 }
premium_daily = { count = 1 }
exchange = { prices = [0, 10] }
exercise.small = { charges = 500, sword = 11, axe = 12, club = 13, bow = 14, wand = 15, rod = 16, wraps = 17 }
exercise.big = { charges = 1800, sword = 11, axe = 12, club = 13, bow = 14, wand = 15, rod = 16, wraps = 17 }
already_owned = { exercise = "big" }
level_sale = { last_weeks = 1 }
"#;

const PRIZES: &str = r#"
[[prize]]
level = 1
free = { exercise = "small" }
premium = { mount = 7 }

[[prize]]
level = 2
free = { prey_wildcards = 5 }
premium = { item = { id = 10, count = 150 } }

[[prize]]
level = 3
free = { xp_boost_minutes = 30 }

[[shop]]
price = 40
gives = { mount = 7 }

[[shop]]
price = 30
gives = { prey_wildcards = 2 }
"#;

const SEASON: &str = r#"
number = 1
name = "Test"
first_day = "2027-02-01"
weeks = 2
levels = 5
level_points = 100
"#;

fn mission(rank: &str, key: &str, rest: &str) -> String {
    format!("[[mission]]\nrank = \"{rank}\"\nkey = \"{key}\"\nname = \"{key}\"\n{rest}\n")
}

/// The same with chests. Each kill of a dragon gives a level.
fn with_prizes() -> PassBook {
    let goal = "goal = \"kill\"\nclass = \"dragon\"\namount = 1";
    read(goal, PRIZES)
}

/// Rules where every mission is drawn from those that ask for the same.
fn rules(goal: &str) -> PassBook {
    read(goal, "")
}

fn read(goal: &str, prizes: &str) -> PassBook {
    let mut text = prizes.to_owned();
    for number in 1..=4 {
        text += &mission("bronze", &format!("b{number}"), goal);
        text += &mission(
            "daily",
            &format!("d{number}"),
            "goal = \"train\"\namount = 5",
        );
    }
    let first = SEASON.to_owned() + &text;
    let next = first
        .replace("number = 1", "number = 2")
        .replace("2027-02-01", "2027-02-20");
    let seasons = [("1".into(), first), ("2".into(), next)];
    PassBook::read(MAIN, &seasons).unwrap()
}

fn at(x: u16) -> Position {
    Position::new(100 + x, 100, 7)
}

/// At midday of a day of the season, from zero.
fn midday(day: i32) -> u64 {
    let first = Day::new(2027, 2, 1).unwrap();
    first.plus(day).at(12, 0, 0).unix()
}

fn world(passes: PassBook) -> World {
    let mut types = ItemTypes::default();
    types.insert(
        GRASS,
        ItemType {
            layer: Layer::Ground,
            ground_speed: 150,
            ..ItemType::default()
        },
    );
    let light = ItemType {
        takeable: true,
        weight: 10,
        ..ItemType::default()
    };
    let holder = ItemType {
        extra: Extra::Container,
        capacity: 4,
        ..light
    };
    types.insert(INBOX, holder);
    let coin = ItemType {
        extra: Extra::Count,
        ..light
    };
    types.insert(COIN, coin);
    for weapon in 11..=17 {
        let weapon_type = ItemType {
            extra: Extra::Charges,
            ..light
        };
        types.insert(weapon, weapon_type);
    }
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
    world.set_epoch(midday(0));
    // Eight hours before midday, wherever the test runs.
    world.set_server_save((midday(0) - 8 * 3_600) % DAY);
    world.passes = Arc::new(passes);
    for (name, class) in [("Rat", "Mammal"), ("Dragon", "Dragon")] {
        world.define_monster(MonsterKind {
            name: name.into(),
            max_health: 10,
            speed: 200,
            forgeable: true,
            beast: Some(Box::new(Beast {
                race: u16::try_from(name.len()).unwrap(),
                class: class.into(),
                ..Beast::default()
            })),
            ..MonsterKind::default()
        });
    }
    world
}

fn hero(world: &mut World, change: impl FnOnce(&mut Player)) -> CreatureId {
    let mut player = Player::default();
    player.character = 1;
    player.level = 60;
    player.experience = experience_for_level(60);
    player.vocation = 4;
    player.town = 1;
    player.stamina_minutes = 2_000;
    change(&mut player);
    let mut creature = Creature::new("Hero", at(1), 10_000);
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

fn pass(world: &mut World, id: CreatureId) -> BattlePass {
    world.battle_pass(id).unwrap().clone()
}

fn of_week(pass: &BattlePass, week: u8) -> Vec<PassMission> {
    let missions = pass.missions.iter().filter(|it| it.week == week);
    missions.cloned().collect()
}

fn kill(world: &mut World, by: CreatureId, name: &str) {
    let monster = world.create_monster(name, at(3), None, true).unwrap();
    strike(world, by, monster);
}

fn strike(world: &mut World, by: CreatureId, monster: CreatureId) {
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
}

const RATS: &str = "goal = \"kill\"\ncreatures = [\"rat\"]\namount = 2";
const DRAGONS: &str = "goal = \"kill\"\nclass = \"dragon\"\namount = 1";

/// Exchanges a mission for what it costs now.
fn exchange(world: &mut World, id: CreatureId, week: u8, key: &str) -> Result<(), &'static str> {
    let price = world.exchange_price(id).unwrap_or(0);
    world.exchange_mission(id, week, key, price)
}

#[test]
fn a_finished_mission_gives_its_points_once() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    let first = pass(&mut world, id);
    assert_eq!((first.missions.len(), first.points), (2, 0));
    assert_eq!(first.missions[1].rank, Rank::Daily);
    // Another creature does not count.
    kill(&mut world, id, "dragon");
    assert_eq!(pass(&mut world, id).missions, first.missions);
    kill(&mut world, id, "rat");
    let half = pass(&mut world, id);
    assert_eq!((half.missions[0].current, half.points), (1, 0));
    for _ in 0..4 {
        kill(&mut world, id, "rat");
    }
    let done = pass(&mut world, id);
    assert!(done.missions[0].done);
    assert_eq!((done.missions[0].current, done.points), (2, 100));
}

#[test]
fn a_class_of_the_bestiary_counts() {
    let mut world = world(rules(DRAGONS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "rat");
    assert_eq!(pass(&mut world, id).points, 0);
    kill(&mut world, id, "dragon");
    assert_eq!(pass(&mut world, id).points, 100);
}

#[test]
fn bosses_and_influenced_ones_count_apart() {
    for (goal, name, stacks) in [
        ("kill-boss", "boss", None),
        ("kill-influenced", "dragon", Some(1)),
    ] {
        let mut world = world(rules(&format!("goal = \"{goal}\"\namount = 1")));
        world.define_monster(MonsterKind {
            name: "Boss".into(),
            max_health: 10,
            boss: Some(Boss {
                race: 900,
                rank: BossRank::Bane,
            }),
            ..MonsterKind::default()
        });
        let id = hero(&mut world, |_| {});
        kill(&mut world, id, "dragon");
        assert_eq!(pass(&mut world, id).points, 0, "{goal}");
        let monster = world.create_monster(name, at(3), None, true).unwrap();
        if stacks.is_some() {
            assert!(world.influence(monster, stacks));
        }
        strike(&mut world, id, monster);
        assert_eq!(pass(&mut world, id).points, 100, "{goal}");
    }
}

#[test]
fn what_others_kill_does_not_count() {
    let mut world = world(rules(DRAGONS));
    let id = hero(&mut world, |_| {});
    let friend = hero(&mut world, |player| player.character = 2);
    kill(&mut world, id, "dragon");
    assert_eq!(pass(&mut world, friend).points, 0);
}

#[test]
fn a_kill_counts_for_the_party_that_shares() {
    let mut world = world(rules("goal = \"kill\"\namount = 9"));
    let id = hero(&mut world, |_| {});
    let friend = hero(&mut world, |player| player.character = 2);
    world.invite(id, friend);
    world.join_party(friend, id);
    // Both have to take part in the hunt.
    for hunter in [id, friend] {
        kill(&mut world, hunter, "rat");
    }
    let count = |world: &mut World| pass(world, friend).missions[0].current;
    let before = count(&mut world);
    kill(&mut world, id, "rat");
    assert_eq!(count(&mut world), before + 1);
    // The leader could not do it in the middle of a fight.
    let party = world.party_of(id).unwrap();
    world.set_sharing(party, false);
    kill(&mut world, id, "rat");
    assert_eq!(count(&mut world), before + 1);
}

#[test]
fn charges_count_for_training() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    world.note_training(id, 4);
    assert_eq!(pass(&mut world, id).points, 0);
    world.note_training(id, u32::MAX);
    assert_eq!(pass(&mut world, id).points, 30);
}

#[test]
fn days_and_weeks_bring_their_missions() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "rat");
    let first = pass(&mut world, id);
    exchange(&mut world, id, 0, &first.missions[1].key).unwrap();
    let exchanged = of_week(&pass(&mut world, id), 0);
    world.set_epoch(midday(1));
    let second = pass(&mut world, id);
    // That of the week goes on; that of the day is another one.
    assert_eq!(of_week(&second, 1), of_week(&first, 1));
    assert_ne!(of_week(&second, 0)[0].key, exchanged[0].key);
    assert_eq!((second.exchanges, of_week(&second, 0).len()), (0, 1));
    world.set_epoch(midday(7));
    let later = pass(&mut world, id);
    assert_eq!(of_week(&later, 1), of_week(&first, 1));
    assert_eq!(of_week(&later, 2).len(), 1);
    assert_ne!(of_week(&later, 2)[0].key, of_week(&first, 1)[0].key);
}

#[test]
fn a_day_begins_with_the_server_save() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    let first = pass(&mut world, id);
    // Four in the morning is the server save.
    world.set_epoch(midday(1) - 9 * 3_600);
    assert_eq!(pass(&mut world, id), first);
    world.set_epoch(midday(1) - 7 * 3_600);
    assert_ne!(pass(&mut world, id), first);
}

#[test]
fn who_comes_late_gets_the_weeks_that_passed() {
    let mut world = world(rules(RATS));
    world.set_epoch(midday(8));
    let id = hero(&mut world, |_| {});
    let weeks: Vec<_> = pass(&mut world, id)
        .missions
        .iter()
        .map(|it| it.week)
        .collect();
    assert_eq!(weeks, [1, 2, 0]);
}

#[test]
fn a_deed_counts_once_for_the_same_mission_of_two_weeks() {
    let mut world = world(rules(RATS));
    let twice = |week| {
        let kept = [
            ("key", Data::Text("b1".into())),
            ("rank", Data::Whole(1)),
            ("week", Data::Whole(week)),
            ("current", Data::Whole(0)),
        ];
        Data::Map(kept.map(|(name, it)| (name.to_owned(), it)).into())
    };
    let kept = [
        ("season", Data::Whole(1)),
        ("day", Data::Whole(8)),
        ("missions", Data::List(vec![twice(1), twice(2)])),
    ];
    let kept = Data::Map(kept.map(|(name, it)| (name.to_owned(), it)).into());
    world.set_epoch(midday(8));
    let data = vec![("battle-pass".to_owned(), kept)];
    let id = hero(&mut world, |player| {
        player.data = kinetix_game::Store::loaded(data);
    });
    let counts = |world: &mut World| {
        let pass = pass(world, id);
        [pass.missions[0].current, pass.missions[1].current]
    };
    for expected in [[1, 0], [2, 0], [2, 1]] {
        kill(&mut world, id, "rat");
        assert_eq!(counts(&mut world), expected);
    }
}

#[test]
fn there_is_no_pass_out_of_the_season_or_without_vocation() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "rat");
    for day in [-1, 14] {
        world.set_epoch(midday(day));
        assert!(world.battle_pass(id).is_none());
        kill(&mut world, id, "rat");
        assert!(exchange(&mut world, id, 1, "b1").is_err());
    }
    world.set_epoch(midday(13));
    assert_eq!(pass(&mut world, id).missions[0].current, 1);
    let rookie = hero(&mut world, |player| {
        player.character = 2;
        player.vocation = 0;
    });
    assert!(world.battle_pass(rookie).is_none());
    // It takes part from the moment it chooses one.
    let creature = world.creature_mut(rookie).unwrap();
    creature.player_mut().unwrap().vocation = 1;
    assert!(world.battle_pass(rookie).is_some());
}

#[test]
fn exchanges_cost_more_each_time_and_lose_what_was_done() {
    let mut world = world(rules(RATS));
    let id = hero(&mut world, |_| {});
    world.set_bank(id, 599);
    kill(&mut world, id, "rat");
    let key = |world: &mut World| pass(world, id).missions[0].key.clone();
    let before = key(&mut world);
    assert_eq!(world.exchange_price(id), Some(0));
    // Not for another price than the one it was told.
    assert!(world.exchange_mission(id, 1, &before, 1).is_err());
    exchange(&mut world, id, 1, &before).unwrap();
    let after = pass(&mut world, id);
    assert_ne!(after.missions[0].key, before);
    assert_eq!((after.missions[0].current, after.exchanges), (0, 1));
    // What is not there any more, or asked for with a wrong week.
    assert!(exchange(&mut world, id, 1, &before).is_err());
    assert!(exchange(&mut world, id, 2, &after.missions[0].key).is_err());
    // Ten for each of the 60 levels, and it has one less.
    assert_eq!(world.exchange_price(id), Some(600));
    let now = key(&mut world);
    assert!(exchange(&mut world, id, 1, &now).is_err());
    assert_eq!((world.bank(id), pass(&mut world, id)), (599, after));
    world.set_bank(id, 1_000);
    exchange(&mut world, id, 1, &now).unwrap();
    assert_eq!(world.bank(id), 400);
    // There are no more prices for today.
    let last = key(&mut world);
    assert!(exchange(&mut world, id, 1, &last).is_err());
    assert_eq!(world.bank(id), 400);
}

#[test]
fn a_finished_mission_is_not_exchanged() {
    let mut world = world(rules(DRAGONS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "dragon");
    let done = pass(&mut world, id);
    assert!(exchange(&mut world, id, 1, &done.missions[0].key).is_err());
    assert_eq!(pass(&mut world, id), done);
}

#[test]
fn it_is_kept_until_another_season() {
    let mut world = world(rules(DRAGONS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "dragon");
    let before = pass(&mut world, id);
    let player = world.creature_mut(id).unwrap().player_mut().unwrap();
    player.keep_pass();
    let data = player.data.clone();
    world.remove_creature(id);
    let back = data.clone();
    let id = hero(&mut world, |player| player.data = back);
    let after = pass(&mut world, id);
    assert_eq!((&after.missions, after.points), (&before.missions, 100));
    world.remove_creature(id);
    // The next one begins by itself on its day.
    world.set_epoch(midday(19));
    let id = hero(&mut world, |player| player.data = data);
    let new = pass(&mut world, id);
    assert_eq!((new.points, new.missions[0].done), (0, false));
}

#[test]
fn what_was_done_waits_while_the_pass_is_off() {
    let mut world = world(rules(DRAGONS));
    let id = hero(&mut world, |_| {});
    kill(&mut world, id, "dragon");
    let on = Arc::clone(&world.passes);
    let keep = |world: &mut World, id| {
        let player = world.creature_mut(id).unwrap().player_mut().unwrap();
        player.keep_pass();
        let data = player.data.clone();
        world.remove_creature(id);
        data
    };
    let data = keep(&mut world, id);
    world.passes = Arc::new(PassBook {
        enabled: false,
        ..PassBook::clone(&on)
    });
    let id = hero(&mut world, |player| player.data = data);
    assert!(world.battle_pass(id).is_none() && world.pass_news().is_none());
    kill(&mut world, id, "dragon");
    let data = keep(&mut world, id);
    world.passes = on;
    let id = hero(&mut world, |player| player.data = data);
    assert_eq!(pass(&mut world, id).points, 100);
}

#[test]
fn the_owner_is_told_which_season_it_is() {
    let mut world = world(rules(DRAGONS));
    for (day, told) in [
        (-1, "season 1, \"Test\" begins on 2027-02-01"),
        (7, "season 1, \"Test\", is in week 2 and ends on 2027-02-15"),
        (14, "season 2, \"Test\" begins on 2027-02-20"),
        (90, "it is on, but no season has a day to begin"),
    ] {
        world.set_epoch(midday(day));
        assert_eq!(world.pass_news().unwrap(), told);
    }
}

#[test]
fn what_nobody_could_finish_is_told() {
    let unknown = world(rules(
        "goal = \"kill\"\ncreatures = [\"Rat\", \"Cow\"]\namount = 1",
    ));
    let problems = unknown.pass_problems();
    // Four missions in each of the two seasons.
    assert_eq!(problems.len(), 8);
    assert!(problems[0].contains("Cow"));
    let class = world(rules("goal = \"kill\"\nclass = \"plant\"\namount = 1"));
    assert_eq!(class.pass_problems().len(), 8);
    assert!(world(rules(DRAGONS)).pass_problems().is_empty());
}

fn player(world: &mut World, id: CreatureId) -> &mut Player {
    world.creature_mut(id).unwrap().player_mut().unwrap()
}

/// One with a store inbox, who reached so many levels.
fn climber(world: &mut World, points: u32, change: impl FnOnce(&mut Player)) -> CreatureId {
    let id = hero(world, |it| {
        it.capacity = 1_000_000;
        change(it);
    });
    world.equip(id, Vec::new());
    player(world, id).pass.points = points;
    id
}

fn holder(world: &World, id: CreatureId) -> ContainerId {
    let inbox = world.worn_handle(id, slot::STORE_INBOX).unwrap();
    world.item_of(inbox).unwrap().contents().unwrap()
}

/// What is in the store inbox: the item and its count or charges.
fn inbox(world: &World, id: CreatureId) -> Vec<(u16, u16)> {
    let items = world.inside(holder(world, id));
    let items = items.map(|it| world.item_of(it).unwrap());
    let items = items.map(|it| ItemRef::Own(it).look());
    items.map(|it| (it.type_id, it.count)).collect()
}

/// The character leaves and comes back on another day.
fn come_back(world: &mut World, id: CreatureId, day: i32) -> CreatureId {
    let it = player(world, id);
    it.keep_pass();
    let data = it.data.clone();
    world.remove_creature(id);
    world.set_epoch(midday(day));
    let id = hero(world, |it| {
        it.capacity = 1_000_000;
        it.data = data;
    });
    world.equip(id, Vec::new());
    id
}

#[test]
fn a_chest_is_opened_once_and_only_when_reached() {
    let mut world = world(with_prizes());
    let id = climber(&mut world, 99, |_| {});
    let told = |it: Result<(), std::borrow::Cow<'static, str>>| it.unwrap_err().into_owned();
    assert!(told(world.open_chest(id, 1, Track::Free)).contains("reach level 1"));
    player(&mut world, id).pass.points = 100;
    assert!(told(world.open_chest(id, 1, Track::Premium)).contains("Premium"));
    assert!(told(world.open_chest(id, 4, Track::Free)).contains("no prize"));
    world.take_asked_saves();
    world.open_chest(id, 1, Track::Free).unwrap();
    assert_eq!(world.take_asked_saves(), [id]);
    assert!(told(world.open_chest(id, 1, Track::Free)).contains("already"));
    assert_eq!(inbox(&world, id), [(SWORD, 500)]);
    // Not even after it left and came back.
    let id = come_back(&mut world, id, 1);
    assert!(told(world.open_chest(id, 1, Track::Free)).contains("already"));
}

#[test]
fn each_vocation_gets_its_own_weapon() {
    for (vocation, axe, weapon) in [(4, 10, SWORD), (8, 90, AXE), (5, 90, WAND)] {
        let mut world = world(with_prizes());
        let id = climber(&mut world, 100, |it| {
            it.vocation = vocation;
            it.skills[2].level = 50;
            it.skills[3].level = axe;
        });
        world.open_chest(id, 1, Track::Free).unwrap();
        assert_eq!(inbox(&world, id), [(weapon, 500)]);
    }
}

#[test]
fn all_that_fits_is_opened_and_the_rest_waits() {
    let mut world = world(with_prizes());
    let id = climber(&mut world, 300, |it| it.preys.cards = 50);
    // Five more wildcards would be too many.
    assert_eq!(world.open_all_chests(id), Ok(2));
    assert_eq!(player(&mut world, id).boosts().store, (50, 1_800));
    assert_eq!(player(&mut world, id).preys.cards, 50);
    assert!(world.open_all_chests(id).unwrap_err().contains("wildcards"));
    player(&mut world, id).preys.cards = 10;
    assert_eq!(world.open_all_chests(id), Ok(1));
    assert_eq!(player(&mut world, id).preys.cards, 15);
    assert_eq!(world.open_all_chests(id), Ok(0));
}

#[test]
fn a_full_inbox_loses_nothing() {
    let mut world = world(with_prizes());
    let id = climber(&mut world, 200, |it| it.pass.premium = true);
    player(&mut world, id).pass.premium = true;
    let place = holder(&world, id);
    for _ in 0..3 {
        let item = world.create_item(COIN, 1).unwrap();
        world.put_inside(place, item).unwrap();
    }
    let before = inbox(&world, id);
    // Two piles, and room for one.
    assert!(world.open_chest(id, 2, Track::Premium).is_err());
    assert_eq!(inbox(&world, id), before);
    assert!(!pass(&mut world, id).has_taken(2, Track::Premium));
}

#[test]
fn who_has_the_mount_gets_something_else() {
    let mut world = world(with_prizes());
    let mounts = "mount = [{ id = 7, look = 70, name = 'Horse', speed = 20, from = 'store' }]";
    world.wardrobe.read(mounts).unwrap();
    assert!(
        world.pass_problems().is_empty(),
        "{:?}",
        world.pass_problems()
    );
    let id = climber(&mut world, 100, |_| {});
    player(&mut world, id).pass.premium = true;
    world.open_chest(id, 1, Track::Premium).unwrap();
    assert!(world.has_mount(id, 7) && inbox(&world, id).is_empty());
    let id = climber(&mut world, 100, |_| {});
    world.give_mount(id, 7);
    player(&mut world, id).pass.premium = true;
    world.open_chest(id, 1, Track::Premium).unwrap();
    assert_eq!(inbox(&world, id), [(SWORD, 1_800)]);
}

#[test]
fn a_prize_that_does_not_exist_is_told_and_not_taken() {
    let mut world = world(with_prizes());
    let mut problems = world.pass_problems();
    problems.retain(|it| it.contains("prize"));
    assert_eq!(problems.len(), 2, "one for each season");
    let id = climber(&mut world, 100, |_| {});
    player(&mut world, id).pass.premium = true;
    assert!(world.open_chest(id, 1, Track::Premium).is_err());
    assert!(!pass(&mut world, id).has_taken(1, Track::Premium));
}

#[test]
fn what_was_forgotten_comes_when_the_season_is_over() {
    // The first day after it, and in the middle of the next one.
    for day in [14, 20] {
        let mut world = world(with_prizes());
        let id = climber(&mut world, 350, |it| it.preys.cards = 50);
        world.open_chest(id, 1, Track::Free).unwrap();
        let id = come_back(&mut world, id, day);
        player(&mut world, id).preys.cards = 50;
        assert!(inbox(&world, id).is_empty());
        world.settle_prizes(id);
        let past = player(&mut world, id).pass.past.clone();
        assert_eq!(past.len(), 1);
        assert_eq!((past[0].season, past[0].points, past[0].level), (1, 350, 3));
        // The wildcards did not fit.
        assert_eq!(past[0].owed, [(2, Track::Free)]);
        assert_eq!(player(&mut world, id).boosts().store, (50, 1_800));
        player(&mut world, id).preys.cards = 0;
        world.settle_prizes(id);
        world.settle_prizes(id);
        assert_eq!(player(&mut world, id).preys.cards, 5);
        assert!(player(&mut world, id).pass.past[0].owed.is_empty());
        assert_eq!(player(&mut world, id).boosts().store, (50, 1_800));
        if day == 20 {
            let new = pass(&mut world, id);
            assert_eq!((new.points, new.premium), (0, false));
        }
    }
}

#[test]
fn a_season_that_goes_on_again_gives_back_what_was_there() {
    let mut world = world(with_prizes());
    let id = climber(&mut world, 200, |_| {});
    player(&mut world, id).pass.premium = true;
    world.open_chest(id, 1, Track::Free).unwrap();
    let id = come_back(&mut world, id, 14);
    assert_eq!(player(&mut world, id).pass.past.len(), 1);
    // The owner gives it another week.
    let mut book = PassBook::clone(&world.passes);
    let mut first = book.seasons[0].as_ref().clone();
    first.weeks = 3;
    book.seasons = vec![Arc::new(first)];
    world.passes = Arc::new(book);
    let id = come_back(&mut world, id, 15);
    let again = pass(&mut world, id);
    assert!(again.past.is_empty() && again.premium);
    assert_eq!(again.points, 200);
    assert!(again.has_taken(1, Track::Free) && !again.has_taken(2, Track::Free));
}

/// What one may spend in the shop.
fn purse(world: &mut World, id: CreatureId) -> u32 {
    let rules = world.pass_time(id).unwrap().rules;
    pass(world, id).purse(&rules)
}

#[test]
fn points_beyond_the_road_buy_in_the_shop() {
    let mut world = world(with_prizes());
    // What nobody could get is told to the owner, and not sold.
    let problems = world.pass_problems();
    assert!(problems.iter().any(|it| it.contains("shop, number 1")));
    let id = climber(&mut world, 600, |_| {});
    assert!(world.buy_with_points(id, 0, 40).is_err());
    assert_eq!(purse(&mut world, id), 100);
    let mounts = "mount = [{ id = 7, look = 70, name = 'Horse', speed = 20, from = 'store' }]";
    world.wardrobe.read(mounts).unwrap();
    let id = climber(&mut world, 500, |_| {});
    assert_eq!(purse(&mut world, id), 0);
    let refused = world.buy_with_points(id, 0, 40).unwrap_err();
    assert!(refused.contains("enough points"));
    player(&mut world, id).pass.points = 600;
    assert_eq!(purse(&mut world, id), 100);
    // Not for another price, nor what is not there.
    assert!(world.buy_with_points(id, 0, 1).is_err());
    assert!(world.buy_with_points(id, 2, 40).is_err());
    assert_eq!(world.buy_with_points(id, 0, 40), Ok(()));
    assert!(world.has_mount(id, 7));
    // Nobody pays twice for the same look.
    assert!(
        world
            .buy_with_points(id, 0, 40)
            .unwrap_err()
            .contains("already")
    );
    assert_eq!(world.buy_with_points(id, 1, 30), Ok(()));
    // What cannot be given costs nothing.
    player(&mut world, id).preys.cards = 51;
    assert!(world.buy_with_points(id, 1, 30).is_err());
    assert_eq!(purse(&mut world, id), 30);
    // The level stays.
    assert_eq!(pass(&mut world, id).points, 600);
}

#[test]
fn what_is_left_for_the_shop_goes_on_to_the_next_season() {
    let mut world = world(with_prizes());
    let id = climber(&mut world, 600, |_| {});
    world.buy_with_points(id, 1, 30).unwrap();
    // The season is over, and its owner gives it another week.
    let id = come_back(&mut world, id, 14);
    let mut book = PassBook::clone(&world.passes);
    let next = book.seasons[1].clone();
    let mut first = book.seasons[0].as_ref().clone();
    first.weeks = 3;
    book.seasons = vec![Arc::new(first)];
    world.passes = Arc::new(book.clone());
    let id = come_back(&mut world, id, 15);
    assert_eq!(pass(&mut world, id).points, 600);
    assert_eq!(purse(&mut world, id), 70);
    // It ends for good and another one begins.
    book.seasons = vec![book.seasons[0].clone(), {
        let mut next = next.as_ref().clone();
        next.first_day = book.seasons[0].end();
        Arc::new(next)
    }];
    world.passes = Arc::new(book);
    let id = come_back(&mut world, id, 22);
    assert_eq!(pass(&mut world, id).points, 0);
    assert_eq!(purse(&mut world, id), 70);
}
