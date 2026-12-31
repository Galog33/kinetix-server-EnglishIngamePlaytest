// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year and the Anniversary Calendar.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::sync::Arc;

use kinetix_core::{Data, Day, Position};
use kinetix_data::{
    calendar::CalendarRules,
    festivals,
    items::{Extra, ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Achievement, Affliction, Ailment, Creature, CreatureId, CreatureKind, DayState, Favor,
    GameEvent, MountState, Player, TierPower, World, slot,
};

const PLACE: Position = Position::new(105, 105, 7);
const PRESENT: u16 = 3_599;
const INBOX: u16 = 23_396;
const DAY: u32 = 86_400;

fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let inbox = ItemType {
        extra: Extra::Container,
        capacity: 3,
        ..ItemType::default()
    };
    types.insert(INBOX, inbox);
    let present = ItemType {
        takeable: true,
        extra: Extra::Count,
        weight: 10,
        ..ItemType::default()
    };
    types.insert(PRESENT, present);
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: Position::new(100 + n % 20, 100 + n / 20, 7),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.set_server_save(day("2026-12-01").at(6, 0, 0).unix() % u64::from(DAY));
    world
}

fn day(text: &str) -> Day {
    Day::read(text).unwrap()
}

fn with_calendar() -> (World, CreatureId) {
    let mut world = world();
    let rules =
        include_str!("../../../data/systems/anniversary-calendar/anniversary-calendar.toml");
    world.calendar = Arc::new(CalendarRules::read(rules).unwrap());
    let mounts =
        "mount = [{ id = 237, look = 1500, name = 'Red Horse', speed = 20, from = 'quest' }]";
    world.wardrobe.read(mounts).unwrap();
    world.add_achievement(Achievement {
        id: 7,
        name: "Party in the Saddle".into(),
        description: "".into(),
        secret: false,
        grade: 1,
        points: 1,
    });
    noon(&mut world, "2026-12-02");
    let mut player = Player::default();
    player.level = 8;
    player.capacity = 1_000;
    player.stamina_minutes = 2_520;
    let mut creature = Creature::new("Hero", PLACE, 150);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    world.equip(id, Vec::new());
    (world, id)
}

/// How many of each thing are in the store inbox of a player.
fn delivered(world: &World, id: CreatureId) -> Vec<u16> {
    let inbox = world.worn_handle(id, slot::STORE_INBOX).unwrap();
    let inside = world.item_of(inbox).unwrap().contents().unwrap();
    let items = world.container(inside).unwrap().items();
    items.map(|item| item.look().count).collect()
}

fn noon(world: &mut World, of: &str) {
    let passed = world.now() / 1_000;
    world.set_epoch(day(of).at(12, 0, 0).unix() - passed);
}

fn player(world: &World, id: CreatureId) -> &Player {
    world.creature(id).unwrap().player().unwrap()
}

/// Takes the reward of a day and tells whether it was given.
fn take(world: &mut World, id: CreatureId, index: u8) -> bool {
    let claims = |world: &World| {
        let days = world.calendar_days(id).into_iter();
        days.filter(|day| day.state == DayState::Claimed).count()
    };
    let before = claims(world);
    world.take_events();
    world.take_calendar_reward(id, index);
    let shown = GameEvent::CalendarShown { id };
    assert!(world.take_events().contains(&shown), "{index}");
    claims(world) > before
}

#[test]
fn each_day_is_taken_once_and_waits_for_the_next_one() {
    let (mut world, id) = with_calendar();
    let states = |world: &World| {
        let days = world.calendar_days(id);
        [0, 1, 2, 3].map(|index: usize| days[index].state)
    };
    // It is noon, and each day begins at six in the morning.
    assert_eq!(
        states(&world),
        [
            DayState::Available(DAY * 3 / 4),
            DayState::Available(DAY * 7 / 4),
            DayState::Locked(DAY * 3 / 4),
            DayState::Locked(DAY * 7 / 4),
        ]
    );
    assert!(world.calendar_days(id)[1].is_today);
    // Those to come, and those there are not.
    for wrong in [2, 37, 38, 255] {
        assert!(!take(&mut world, id, wrong));
    }
    assert!(take(&mut world, id, 0));
    assert!(!take(&mut world, id, 0));
    assert_eq!(player(&world, id).cosmetic_tokens(), 5);
    assert_eq!(player(&world, id).boosts().calendar, 1);
    noon(&mut world, "2026-12-04");
    assert_eq!(states(&world)[..2], [DayState::Claimed, DayState::Missed]);
    assert!(!take(&mut world, id, 1));
    // The hour before the save is still of the day before.
    world.set_epoch(day("2026-12-05").at(5, 59, 0).unix());
    assert!(world.calendar_days(id)[3].is_today);
}

#[test]
fn a_favor_lasts_while_fighting_and_a_new_one_takes_its_place() {
    let (mut world, id) = with_calendar();
    assert!(take(&mut world, id, 1));
    assert!((world.favor(id, Favor::Mastery) - 100.0).abs() < 0.01);
    noon(&mut world, "2026-12-04");
    assert!(world.calendar_days(id)[3].replaces && !world.calendar_days(id)[2].replaces);
    assert!(take(&mut world, id, 3));
    assert!(world.favor(id, Favor::Mastery).abs() < 0.01);
    let seconds = |world: &World| {
        let kept = player(world, id)
            .data
            .get("anniversary-calendar.buff-seconds");
        kept.and_then(Data::whole).unwrap_or(0)
    };
    assert_eq!(seconds(&world), 7_200);
    // Nothing passes in peace.
    let live = |world: &mut World, seconds: u64| {
        let until = world.now() + seconds * 1_000;
        while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
            world.take_due(next);
        }
        world.set_time(until);
    };
    live(&mut world, 30);
    assert_eq!(seconds(&world), 7_200);
    let left = Data::Whole(3);
    let hero = world.creature_mut(id).unwrap().player_mut().unwrap();
    hero.data
        .set("anniversary-calendar.buff-seconds", Some(left));
    let fight = Affliction::simple(Ailment::InFight, Some(60_000));
    assert!(world.afflict(id, &fight, None));
    live(&mut world, 5);
    assert_eq!(seconds(&world), 0);
    let power = Favor::Tier(TierPower::Transcendence);
    assert!(world.favor(id, power).abs() < 0.01);
}

#[test]
fn a_full_inbox_keeps_the_day_to_take_later() {
    let (mut world, id) = with_calendar();
    noon(&mut world, "2026-12-06");
    let hero = world.creature_mut(id).unwrap().player_mut().unwrap();
    hero.capacity = 0;
    assert!(!take(&mut world, id, 5));
    assert_eq!(player(&world, id).boosts().calendar, 0);
    let hero = world.creature_mut(id).unwrap().player_mut().unwrap();
    hero.capacity = 1_000;
    assert!(take(&mut world, id, 5));
    assert_eq!(delivered(&world, id), [2]);
}

#[test]
fn thirty_rewards_give_one_mount() {
    let (mut world, id) = with_calendar();
    noon(&mut world, "2026-12-01");
    let first = day("2026-12-01");
    for index in 0..30_u8 {
        assert_eq!(world.calendar_mount(id), Some(MountState::Claims(index)));
        let today = first.plus(index.into()).at(12, 0, 0).unix();
        world.set_epoch(today);
        assert!(take(&mut world, id, index));
    }
    assert_eq!(player(&world, id).boosts().calendar, 30);
    assert_eq!(world.calendar_mount(id), Some(MountState::Waits));
    assert!(!world.choose_calendar_mount(id, "horse", "red"));
    noon(&mut world, "2027-01-08");
    assert!(!world.choose_calendar_mount(id, "horse", "golden"));
    assert!(!world.choose_calendar_mount(id, "dog", "red"));
    // There is no such mount in this world: nothing is lost.
    assert!(!world.choose_calendar_mount(id, "spider", "red"));
    assert!(world.choose_calendar_mount(id, "horse", "red"));
    assert!(!world.choose_calendar_mount(id, "horse", "red"));
    assert_eq!(world.calendar_mount(id), Some(MountState::Chosen));
    assert_eq!(world.achievements_of(id).len(), 1);
    // It is over, with what it added to the experience.
    noon(&mut world, "2027-01-15");
    assert!(!world.calendar_is_on());
    assert_eq!(world.calendar_experience(id), 0);
    // The one of another year begins again.
    let mut next = CalendarRules::clone(&world.calendar);
    (next.first, next.until) = (day("2027-12-01"), day("2028-01-15"));
    world.calendar = Arc::new(next);
    noon(&mut world, "2027-12-01");
    assert_eq!(world.calendar_mount(id), Some(MountState::Claims(0)));
    assert!(take(&mut world, id, 0));
    assert_eq!(player(&world, id).boosts().calendar, 1);
}

#[test]
fn events_of_the_year_begin_and_end_at_the_server_save() {
    let mut world = world();
    let year = include_str!("../../../data/systems/events/events.toml");
    world.festivals = Arc::new(festivals::read(year).unwrap());
    let mut at = |of: &str, hour| {
        world.set_epoch(day(of).at(hour, 0, 0).unix());
        world.renew_festivals();
        let now = world.festivity();
        (now.experience, now.skill, now.loot, now.births)
    };
    assert_eq!(at("2026-12-04", 5), (100, 100, 100, 100));
    assert_eq!(at("2026-12-04", 6), (100, 100, 100, 200));
    assert_eq!(at("2026-12-07", 5), (100, 100, 100, 200));
    assert_eq!(at("2026-12-07", 6), (100, 100, 100, 100));
    assert_eq!(at("2026-12-20", 12), (100, 100, 200, 100));
    assert_eq!(at("2026-12-24", 12), (200, 200, 100, 100));
    // The last day is the one of the server save that ends it.
    for (name, last) in [
        ("Demon's Lullaby", "2027-05-14"),
        ("Bewitched", "2027-06-25"),
        ("Halloween", "2027-11-03"),
        ("The Lightbearer", "2027-11-15"),
    ] {
        // Server-save time is configured as a UTC offset. The local civil
        // hour can change across daylight saving time.
        let save_at = day("2026-12-01").at(6, 0, 0).unix() % u64::from(DAY);
        let midday = day(last).at(12, 0, 0).unix();
        let boundary = midday - (midday - save_at) % u64::from(DAY);
        world.set_epoch(boundary - 1);
        assert!(world.has_festival(name), "{name}");
        world.set_epoch(boundary);
        assert!(!world.has_festival(name), "{name}");
    }
    world.set_epoch(day("2027-01-16").at(12, 0, 0).unix());
    world.renew_festivals();
    assert_eq!(world.festivity().forge, 20);
    assert!(world.has_festival("Forge Time") && !world.has_festival("Christmas"));
    let changed = |it: &GameEvent| *it == GameEvent::FestivalsChanged;
    assert_eq!(
        world.take_events().iter().filter(|it| changed(it)).count(),
        5
    );
}
