// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What has to be so for a character to be sold and what it is announced with.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use std::collections::BTreeMap;

use kinetix_core::{
    Data, GuildRank, GuildRecord, GuildSeat, HouseOffer, HouseRecord, HouseState, ItemPlace,
    MarketOffer, Position, StoredItem, Tenant,
};
use kinetix_data::{
    bazaar::BazaarRules,
    houses::HousePlan,
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Achievement, Affliction, Ailment, Creature, CreatureId, CreatureKind, Order, Player, Proposal,
    SellerFacts, Skull, World,
};

const DAY: u64 = 86_400;
const HOUR: u64 = 3_600;
/// The save is at ten, and the world opens at noon of some day.
const NOON: u64 = 20_000 * DAY + 12 * HOUR;
const START: u64 = 20_001 * DAY + 10 * HOUR;
const RULES: BazaarRules = BazaarRules {
    fee: 50,
    commission_percent: 12,
    minimum_bid: 57,
    minimum_days: 1,
    maximum_days: 28,
    minimum_level: 8,
    payment_days: 7,
};
const RICH: SellerFacts = SellerFacts {
    transferable_coins: 50,
    has_open_auction: false,
    is_leaving_for_good: false,
    applied_to_guild: false,
    awaits_purchase: false,
};
const HERO: u32 = 7;
const HOUSE: u32 = 4;
const BAG: u16 = 102;
const GOLD: u16 = 3031;
const CRYSTAL: u16 = 3043;
const SWORD: u16 = 109;
const INBOX: u16 = 23_396;
const LAMP: u16 = 110;

fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let thing = ItemType {
        takeable: true,
        weight: 1,
        ..ItemType::default()
    };
    let coin = ItemType {
        extra: Extra::Count,
        ..thing
    };
    types.insert(GOLD, coin);
    types.insert(CRYSTAL, coin);
    types.insert(SWORD, thing);
    types.insert(LAMP, thing);
    let bag = ItemType {
        extra: Extra::Container,
        capacity: 20,
        wear: Some(Wear::Slot(3)),
        ..thing
    };
    types.insert(BAG, bag);
    let inbox = ItemType {
        extra: Extra::Container,
        capacity: 20,
        ..ItemType::default()
    };
    types.insert(INBOX, inbox);
    // The first half is a protection zone. The last tile is a house.
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: Position::new(100 + n % 20, 100 + n / 20, 7),
            flags: u32::from(n < 200),
            house_id: if n == 399 { HOUSE } else { 0 },
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.load_houses(vec![HousePlan {
        id: HOUSE,
        name: "Hut".into(),
        entry: Position::new(118, 118, 7),
        ..HousePlan::default()
    }]);
    world.set_epoch(NOON);
    world.set_server_save(10 * HOUR);
    world
}

fn hero(world: &mut World) -> CreatureId {
    let mut player = Player::default().with_bank(1_000);
    player.character = HERO;
    player.level = 8;
    player.capacity = 10_000;
    player.magic.level = 3;
    player.skills.iter_mut().for_each(|skill| skill.level = 10);
    player.skills[2].level = 40;
    player.blessings = [1, 1, 0, 2, 0, 0, 0, 0];
    let mut creature = Creature::new("Hero", Position::new(105, 105, 7), 150);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    let item = |id, place, type_id, count| StoredItem {
        id,
        place,
        type_id,
        count,
        attributes: None,
    };
    let items = vec![
        item(1, ItemPlace::Body(3), BAG, 1),
        item(2, ItemPlace::Inside(1), GOLD, 50),
        item(3, ItemPlace::Inside(1), SWORD, 1),
        item(4, ItemPlace::Inside(1), SWORD, 1),
        item(5, ItemPlace::Inside(1), CRYSTAL, 2),
    ];
    assert_eq!(world.equip(id, items), 0);
    id
}

/// The conditions that are not met.
fn unmet(world: &World, id: CreatureId, facts: SellerFacts) -> Vec<String> {
    let all = world.sale_conditions(id, &RULES, facts);
    assert_eq!(all.len(), 20);
    let unmet = all.into_iter().filter(|(_, is_met)| !is_met);
    unmet.map(|(text, _)| text).collect()
}

fn tenant(character: u32) -> Tenant {
    Tenant {
        character,
        account: character,
        name: "Someone".into(),
    }
}

fn house(world: &mut World, owner: Option<u32>, offer: Option<u32>) {
    let record = HouseRecord {
        id: HOUSE,
        owner: owner.map(tenant),
        offer: offer.map(|by| HouseOffer {
            by: tenant(by),
            ..HouseOffer::default()
        }),
        ..HouseRecord::default()
    };
    let items = Vec::new();
    world.furnish_houses(vec![HouseState { record, items }], Vec::new());
}

fn player(world: &mut World, id: CreatureId) -> &mut Player {
    world.creature_mut(id).unwrap().player_mut().unwrap()
}

type Change = fn(&mut World, CreatureId);

#[test]
fn each_condition_is_looked_at() {
    let changes: [(Change, &[&str]); 11] = [
        (|_, _| {}, &[]),
        (
            |world, id| player(world, id).level = 7,
            &["at least level 8"],
        ),
        (
            |world, _| house(world, Some(HERO), None),
            &["not own any houses"],
        ),
        (
            |world, _| house(world, None, Some(HERO)),
            &["not bid for a house"],
        ),
        (
            |world, _| house(world, Some(1), Some(HERO)),
            &["involved in a house transfer"],
        ),
        (
            |world, _| house(world, Some(HERO), Some(1)),
            &["not own any houses", "involved in a house transfer"],
        ),
        (|world, _| house(world, Some(1), Some(2)), &[]),
        (
            |world, id| player(world, id).skull = Skull::White,
            &["marked with a skull"],
        ),
        (
            |world, _| {
                let offer = MarketOffer {
                    key: kinetix_core::OfferKey::default(),
                    by: tenant(HERO),
                    sells: true,
                    type_id: SWORD,
                    tier: 0,
                    amount: 1,
                    price: 1,
                    anonymous: false,
                };
                world.open_the_market(vec![offer], Vec::new());
            },
            &["running offers in the Market"],
        ),
        (
            |world, id| {
                let coins = 1;
                let to = "Bia".into();
                assert!(world.order(id, Order::Give { to, coins }));
            },
            &["pending Store transaction"],
        ),
        (
            |world, id| {
                let fight = Affliction::simple(Ailment::InFight, Some(60_000));
                assert!(world.afflict(id, &fight, None));
            },
            &["logout block"],
        ),
    ];
    for (index, (change, expected)) in changes.into_iter().enumerate() {
        let mut world = world();
        let id = hero(&mut world);
        change(&mut world, id);
        let found = unmet(&world, id, RICH);
        assert_eq!(found.len(), expected.len(), "{index}: {found:?}");
        for (found, expected) in found.iter().zip(expected) {
            assert!(found.contains(expected), "{index}: {found}");
        }
    }
}

#[test]
fn guilds_places_and_what_the_databases_told_count() {
    let mut world = world();
    let id = hero(&mut world);
    let poor = SellerFacts {
        transferable_coins: 49,
        has_open_auction: true,
        is_leaving_for_good: true,
        applied_to_guild: true,
        awaits_purchase: true,
    };
    let found = unmet(&world, id, poor);
    for (found, expected) in found.iter().zip([
        "open character trade auctions",
        "enough transferable Tibia Coins",
        "applied to a guild",
        "scheduled for deletion",
        "all in sync",
    ]) {
        assert!(found.contains(expected), "{found}");
    }
    assert_eq!(found.len(), 5);

    let rank = GuildRank {
        id: 11,
        name: "Member".into(),
        level: 1,
    };
    let guild = GuildRecord {
        id: 1,
        name: "Knights".into(),
        ranks: vec![rank],
        ..GuildRecord::default()
    };
    world.load_guilds(vec![guild], Vec::new());
    let seat = GuildSeat {
        guild: 1,
        rank: 11,
        nick: "".into(),
    };
    world.set_guild(id, Some(seat));
    let found = unmet(&world, id, RICH);
    assert_eq!(found, ["The character may not be a member of a guild."]);

    let mut outside = self::world();
    let id = hero(&mut outside);
    outside.teleport(id, Position::new(105, 115, 7)).unwrap();
    let found = unmet(&outside, id, RICH);
    assert_eq!(found, ["The character must be in a protection zone."]);
}

#[test]
fn a_character_is_announced_with_what_it_has() {
    let mut world = world();
    for id in [5, 6] {
        world.add_achievement(Achievement {
            id,
            name: format!("Deed {id}").into(),
            description: "".into(),
            secret: false,
            grade: 1,
            points: 2,
        });
    }
    let id = hero(&mut world);
    // The one with the smaller number came last.
    for (name, value) in [
        ("achievements.unlocked.Deed 5", 200),
        ("achievements.unlocked.Deed 6", 100),
        ("achievements.points", 4),
    ] {
        let data = &mut player(&mut world, id).data;
        assert!(data.set(name, Some(Data::Whole(value))));
    }
    let [items, store] = world.sale_items(id);
    assert!(items.contains(&(SWORD, 0, 2)) && items.contains(&(GOLD, 0, 50)));
    assert_eq!(store, []);
    let groups = world.sale_arguments(id);
    let texts: Vec<_> = groups
        .iter()
        .flat_map(|group| group.all.iter().map(|it| (it.id, &*it.text)))
        .collect();
    assert_eq!(
        texts,
        [
            (0, "3 Magic Level (Loyalty bonus not included)"),
            (3, "40 Sword Fighting (Loyalty bonus not included)"),
            (0x0100, "21050 Gold total in bank, inventory and depot"),
            (0x0200, "4 Achievement Points"),
            (0x0201, "Achievement \"Deed 6\" accomplished"),
            (0x0202, "Achievement \"Deed 5\" accomplished"),
            (0x0300, "Blessings active: 2/7, Twist of Fate active: yes"),
        ]
    );

    let good = Proposal {
        start_bid: 57,
        end_at: START + DAY,
        items: vec![(SWORD, 0)],
        store_items: vec![],
        arguments: vec![0x0201, 3],
    };
    let announced = world.weigh_proposal(id, &RULES, &good).unwrap();
    assert_eq!(announced.items, [(SWORD, 0, 2)]);
    assert_eq!(
        announced.arguments[0].text,
        "Achievement \"Deed 6\" accomplished"
    );
    let wrong = |change: fn(&mut Proposal)| {
        let mut proposal = good.clone();
        change(&mut proposal);
        world
            .weigh_proposal(id, &RULES, &proposal)
            .err()
            .map_or(0, |all| all.len())
    };
    assert_eq!(wrong(|it| it.end_at = START + 28 * DAY), 0);
    assert_eq!(wrong(|it| it.start_bid = 999_999_999), 0);
    for (index, change) in [
        (|it| it.start_bid = 56) as fn(&mut Proposal),
        |it| it.start_bid = u32::MAX,
        |it| it.end_at = START + DAY - 1,
        |it| it.end_at = START + 28 * DAY + 1,
        |it| it.items = vec![(SWORD, 1)],
        |it| it.items = vec![(SWORD, 0), (SWORD, 0)],
        |it| it.store_items = vec![SWORD],
        |it| it.arguments = vec![0x0203],
        |it| it.arguments = vec![0, 0],
    ]
    .into_iter()
    .enumerate()
    {
        assert_eq!(wrong(change), 1, "{index}");
    }
    // Too many of them, and not all are there.
    assert_eq!(wrong(|it| it.items = (0..5).map(|n| (n, 0)).collect()), 2);
    assert_eq!(wrong(|it| it.arguments = (0..6).collect()), 2);
}

#[test]
fn who_is_sold_is_married_no_more() {
    let mut world = world();
    let to = |spouse: i64| Data::Map(BTreeMap::from([("spouse".into(), Data::Whole(spouse))]));
    for (name, spouse) in [("wedding.7", 8), ("wedding.8", 7), ("wedding.9", 70)] {
        assert!(world.data.set(name, Some(to(spouse))));
    }
    world.divorce(HERO);
    let left: Vec<_> = world.data.names("wedding.").collect();
    assert_eq!(left, ["wedding.9"]);
}
