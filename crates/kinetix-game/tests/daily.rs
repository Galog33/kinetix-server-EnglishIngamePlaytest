// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The daily reward: once a day, in a row, and what jokers pay for.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::sync::Arc;

use kinetix_core::{Data, Day, Position};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile, Town},
    rewards::RewardRules,
};
use kinetix_game::{
    Creature, CreatureId, CreatureKind, GameEvent, Player, RewardNews, StreakState, World, slot,
};

const DAY: u64 = 86_400;
/// The save is at ten, and the world opens at noon of some day.
const NOON: u64 = 20_000 * DAY + 12 * 3_600;
const SHRINE: Position = Position::new(105, 105, 7);
const SCROLL: u16 = 25_718;
const INBOX: u16 = 23_396;
const TOKENS: &str = "storage.14901";
const JOKERS: &str = "storage.14903";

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
    let scroll = ItemType {
        takeable: true,
        weight: 100,
        ..ItemType::default()
    };
    types.insert(SCROLL, scroll);
    // A protection zone, with the temple of a town.
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: Position::new(100 + n % 20, 100 + n / 20, 7),
            flags: 1,
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut map = BaseMap::from_tiles(&tiles, &types).unwrap();
    map.towns.push(Town {
        id: 1,
        name: "Town".into(),
        temple: SHRINE,
    });
    let mut world = World::new(map, types);
    world.set_epoch(NOON);
    world.set_server_save(10 * 3_600);
    let rules = include_str!("../../../data/systems/daily-reward/daily-reward.toml");
    world.rewards = Arc::new(RewardRules::read(rules).unwrap());
    assert!(world.reward_problems().is_empty());
    world.renew_reward_day();
    world
}

fn hero(world: &mut World, change: impl FnOnce(&mut Player)) -> CreatureId {
    let mut player = Player::default();
    player.level = 8;
    player.premium_until = u32::MAX;
    player.stamina_minutes = 2_520;
    player.soul = 200;
    player.capacity = 1_000;
    change(&mut player);
    let mut creature = Creature::new("Hero", SHRINE, 150);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    world.equip(id, Vec::new());
    world.greet_with_reward(id);
    id
}

fn live_to(world: &mut World, until: u64) {
    while let Some(next) = world.next_due_at().filter(|&next| next <= until) {
        world.take_due(next);
    }
    world.set_time(until);
}

/// What the player was refused since the last time.
fn refused(world: &mut World) -> Option<&'static str> {
    let events = world.take_events().into_iter();
    let mut texts = events.filter_map(|event| match event {
        GameEvent::RewardNews {
            news: RewardNews::Refused(text),
            ..
        } => Some(text),
        _ => None,
    });
    texts.next()
}

/// How many of each thing are in the store inbox of a player.
fn delivered(world: &World, id: CreatureId) -> Vec<u16> {
    let inbox = world.worn_handle(id, slot::STORE_INBOX).unwrap();
    let inside = world.item_of(inbox).unwrap().contents().unwrap();
    let items = world.container(inside).unwrap().items();
    items.map(|item| item.look().count).collect()
}

fn claim(world: &mut World, id: CreatureId) -> Option<&'static str> {
    world.take_events();
    world.open_rewards(id, Some(SHRINE));
    world.take_reward(id);
    refused(world)
}

fn kept(world: &World, id: CreatureId, name: &str) -> i64 {
    let player = world.creature(id).unwrap().player().unwrap();
    player.data.get(name).and_then(Data::whole).unwrap_or(0)
}

#[test]
fn it_is_given_once_a_day() {
    let mut world = world();
    let id = hero(&mut world, |_| {});
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.is_taken, wall.day, wall.streak), (false, 0, 0));
    assert_eq!(wall.next_day, NOON + 22 * 3_600);
    assert_eq!(claim(&mut world, id), None);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.is_taken, wall.day, wall.streak), (true, 1, 1));
    assert_eq!(wall.cosmetic_tokens, 4);
    let again = "You have already collected your daily reward.";
    assert_eq!(claim(&mut world, id), Some(again));
    // The time of the save has not passed, so there is no other day.
    assert!(!world.renew_reward_day());
    assert_eq!(claim(&mut world, id), Some(again));
    assert_eq!(world.reward_wall(id).unwrap().cosmetic_tokens, 4);
    let history = world.reward_history(id);
    assert_eq!(history.len(), 1);
    assert_eq!(history[0].text, "Claimed reward no.1. Remaining Jokers: 1.");
}

#[test]
fn seven_days_give_each_reward_and_begin_again() {
    let mut world = world();
    let id = hero(&mut world, |player| player.premium_until = 0);
    for day in 0..8 {
        if day > 0 {
            live_to(&mut world, day * DAY * 1_000);
            assert!(world.renew_reward_day());
        }
        assert_eq!(claim(&mut world, id), None, "{day}");
    }
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.day, wall.streak), (1, 8));
    // Those of a free account: 2 + 3 and, on the eighth day, 2 again.
    assert_eq!(wall.cosmetic_tokens, 7);
    let player = world.creature(id).unwrap().player().unwrap();
    assert_eq!(player.boosts().daily, (20, 1_800));
    assert_eq!(delivered(&world, id), [1]);
}

#[test]
fn far_from_a_shrine_it_costs_a_token() {
    let mut world = world();
    let id = hero(&mut world, |player| {
        player.data.set(TOKENS, Some(Data::Whole(1)));
    });
    // It used one, and went away.
    world.open_rewards(id, Some(Position::new(115, 105, 7)));
    world.take_events();
    world.take_reward(id);
    assert_eq!(refused(&mut world), None);
    assert_eq!(kept(&world, id, TOKENS), 0);
    live_to(&mut world, DAY * 1_000);
    world.renew_reward_day();
    world.take_reward(id);
    let poor = "You do not have enough collection tokens to proceed.";
    assert_eq!(refused(&mut world), Some(poor));
    // Nor does a shrine used long ago help.
    world.open_rewards(id, Some(SHRINE));
    live_to(&mut world, (DAY + 16 * 60) * 1_000);
    world.take_events();
    world.take_reward(id);
    assert_eq!(refused(&mut world), Some(poor));
}

#[test]
fn without_room_nothing_is_taken() {
    let mut world = world();
    let id = hero(&mut world, |player| {
        player.data.set("storage.14897", Some(Data::Whole(2)));
        player.data.set(TOKENS, Some(Data::Whole(1)));
        player.capacity = 0;
    });
    world.take_events();
    world.take_reward(id);
    assert!(refused(&mut world).unwrap().contains("could not deliver"));
    assert_eq!(kept(&world, id, TOKENS), 1);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.is_taken, wall.day, wall.streak), (false, 2, 0));
}

/// Goes through the server saves of some days.
fn pass_days(world: &mut World, days: std::ops::RangeInclusive<u64>) {
    for day in days {
        live_to(world, day * DAY * 1_000);
        world.renew_reward_day();
    }
}

#[test]
fn jokers_are_spent_with_the_next_reward() {
    let mut world = world();
    let id = hero(&mut world, |player| {
        player.data.set(JOKERS, Some(Data::Whole(1)));
    });
    // One came with the month.
    assert_eq!(kept(&world, id, JOKERS), 2);
    assert_eq!(world.reward_wall(id).unwrap().state, StreakState::New);
    claim(&mut world, id);
    // Two days are missed: the second and the third.
    pass_days(&mut world, 1..=3);
    world.greet_with_reward(id);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.jokers, wall.streak), (2, 1));
    assert_eq!(wall.state, StreakState::Runs(2));
    assert_eq!(claim(&mut world, id), None);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.jokers, wall.streak), (0, 2));
    assert_eq!(wall.state, StreakState::Taken);
}

#[test]
fn too_few_jokers_stay_and_the_streak_begins_again() {
    let mut world = world();
    let id = hero(&mut world, |_| {});
    claim(&mut world, id);
    pass_days(&mut world, 1..=1);
    claim(&mut world, id);
    pass_days(&mut world, 2..=4);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.jokers, wall.streak), (1, 2));
    assert_eq!(wall.state, StreakState::Lost(2));
    claim(&mut world, id);
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.jokers, wall.streak), (1, 1));
}

#[test]
fn each_month_brings_a_joker_up_to_three() {
    let mut world = world();
    let id = hero(&mut world, |_| {});
    let mut after = |days: u64| {
        // The character was away; advance the date without simulating hundreds
        // of days of online creature ticks.
        world.set_epoch(NOON + days * DAY);
        world.greet_with_reward(id);
        world.greet_with_reward(id);
        kept(&world, id, JOKERS)
    };
    assert_eq!([after(1), after(32), after(400)], [1, 2, 3]);
}

#[test]
fn a_legacy_joker_month_does_not_grant_the_same_month_twice() {
    const JOKER_MONTH: &str = "storage.13414";
    let mut world = world();
    world.set_epoch(Day::read("2026-12-30").unwrap().at(12, 0, 0).unix());
    let id = hero(&mut world, |player| {
        player.data.set(JOKER_MONTH, Some(Data::Whole(12)));
        player.data.set(JOKERS, Some(Data::Whole(1)));
    });
    assert_eq!(kept(&world, id, JOKERS), 1);
    assert_eq!(kept(&world, id, JOKER_MONTH), 2026 * 12 + 12);
    world.set_epoch(Day::read("2027-01-02").unwrap().at(12, 0, 0).unix());
    world.greet_with_reward(id);
    assert_eq!(kept(&world, id, JOKERS), 2);
    world.greet_with_reward(id);
    assert_eq!(kept(&world, id, JOKERS), 2);
}

#[test]
fn a_server_closed_for_long_counts_one_day() {
    let mut world = world();
    let id = hero(&mut world, |_| {});
    claim(&mut world, id);
    live_to(&mut world, 30 * DAY * 1_000);
    assert!(world.renew_reward_day());
    assert!(!world.renew_reward_day());
    let wall = world.reward_wall(id).unwrap();
    assert_eq!((wall.is_taken, wall.streak), (false, 1));
}

#[test]
fn who_rests_with_premium_gets_stamina_and_soul() {
    let rested = |premium_until, vocation, soul| {
        let mut world = world();
        let id = hero(&mut world, |player| {
            player.premium_until = premium_until;
            player.stamina_minutes = 2_338;
            player.vocation = vocation;
            player.soul = soul;
        });
        live_to(&mut world, 13 * 60_000);
        let player = world.creature(id).unwrap().player().unwrap();
        (player.stamina_minutes, player.soul)
    };
    // Three minutes for each of the first two, and six for the next.
    assert_eq!(rested(u32::MAX, 8, 198), (2_341, 200));
    assert_eq!(rested(0, 8, 198), (2_338, 198));
    // Only who is promoted has more than a hundred points of soul.
    assert_eq!(rested(u32::MAX, 4, 99), (2_341, 100));
}
