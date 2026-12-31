// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Ladders, food and potions, without any script.
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

use kinetix_core::{Data, Element, Position, Spot};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Role, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Affliction, Ailment, Creature, CreatureId, CreatureKind, GameEvent, Mark, Overflow, Player,
    Refusal, Trigger, UseOn, UseOrder, World,
};

/// Where a ladder leads to is a protection zone.
const SAFE: u32 = 1;
const FLOOR: u16 = 1;
const WALL: u16 = 2;
const LADDER: u16 = 3;
const GRATE: u16 = 435;
const BAG: u16 = 5;
const HAM: u16 = 6;
const PILL: u16 = 7;
const MANA: u16 = 10;
const GREAT: u16 = 11;
const ANTIDOTE: u16 = 12;
const SHIELD: u16 = 13;
const BERSERK: u16 = 14;
const BLOOD: u16 = 15;
const FLASK: u16 = 20;
const STORE_INBOX: u16 = 23_396;

const FOODS: &str = r#"food = [
    { id = 6, seconds = 360, says = "Chomp." },
    { id = 7, seconds = 0, says = "Phew!" },
]"#;
const POTIONS: &str = r#"potion = [
    { id = 10, health = [10, 20], mana = [100, 100], flask = 20 },
    { id = 11, level = 80, vocations = ["knight"], health = [425, 575], flask = 20 },
    { id = 12, cures = "poison", flask = 20 },
    { id = 13, shield = 180 },
    { id = 14, vocations = ["knight"], skills = { sword = 5, shielding = -10 }, seconds = 600, says = "You feel stronger." },
    { id = 15, becomes = [10, 11] },
]"#;
const ITSELF: UseOn = UseOn::Itself { window: 0 };

fn at(x: u16, y: u16, z: u8) -> Position {
    Position::new(100 + x, 100 + y, z)
}

struct Game {
    world: World,
    now: u64,
}

impl Game {
    /// Two floors of ten by ten, with a ladder at (5, 5) and a grate at
    /// (7, 5) of the lower one. Walls stand where told on the upper one.
    fn new(walls: &[(u16, u16)]) -> Self {
        let mut types = ItemTypes::default();
        let ground = ItemType {
            layer: Layer::Ground,
            ground_speed: 150,
            ..ItemType::default()
        };
        types.insert(FLOOR, ground);
        types.insert(
            WALL,
            ItemType {
                blocks: true,
                layer: Layer::Bottom,
                ..ItemType::default()
            },
        );
        let ladder = ItemType {
            role: Role::Ladder,
            layer: Layer::Bottom,
            ..ItemType::default()
        };
        types.insert(LADDER, ladder);
        types.insert(
            GRATE,
            ItemType {
                role: Role::None,
                ..ladder
            },
        );
        let light = ItemType {
            takeable: true,
            weight: 10,
            ..ItemType::default()
        };
        let bag = ItemType {
            extra: Extra::Container,
            capacity: 8,
            wear: Some(Wear::Slot(3)),
            ..light
        };
        types.insert(BAG, bag);
        types.insert(STORE_INBOX, ItemType { wear: None, ..bag });
        let pile = ItemType {
            extra: Extra::Count,
            ..light
        };
        for id in [HAM, PILL, SHIELD, BERSERK, BLOOD, FLASK] {
            types.insert(id, pile);
        }
        for id in [MANA, GREAT, ANTIDOTE] {
            types.insert(
                id,
                ItemType {
                    aimed: true,
                    ..pile
                },
            );
        }
        let mut tiles = Vec::new();
        for z in [6, 7, 8] {
            for n in 0..100 {
                let here = (n % 10, n / 10);
                let mut items = vec![FLOOR];
                match (z, here) {
                    (6, _) if walls.contains(&here) => items.push(WALL),
                    (7, (5, 5)) => items.push(LADDER),
                    (7, (7, 5)) => items.push(GRATE),
                    _ => {}
                }
                let items = items.into_iter().map(|type_id| RawItem {
                    type_id,
                    details: None,
                });
                tiles.push(RawTile {
                    position: at(here.0, here.1, z),
                    items: items.collect(),
                    flags: if (z, here) == (6, (5, 6)) { SAFE } else { 0 },
                    ..RawTile::default()
                });
            }
        }
        let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
        world.number_items_from(1_000);
        world.choose_luck(1);
        world.provisions.read_foods(FOODS).unwrap();
        world.provisions.read_potions(POTIONS).unwrap();
        Self { world, now: 10_000 }
    }

    /// A knight unless told otherwise, with a bag.
    fn player(&mut self, name: &str, place: Position, level: u32, vocation: u8) -> CreatureId {
        let mut player = Player::default();
        player.level = level;
        player.vocation = vocation;
        player.capacity = 100_000;
        player.max_mana = 1_000;
        let mut creature = Creature::new(name, place, 1_000);
        creature.kind = CreatureKind::Player(Box::new(player));
        let id = self.world.add_creature(creature);
        self.world.give(id, BAG, 1).unwrap();
        self.world.set_health(id, 100);
        id
    }

    fn use_it(&mut self, id: CreatureId, spot: Spot, type_id: u16, on: UseOn) -> Vec<GameEvent> {
        self.now += 2_000;
        self.use_now(id, spot, type_id, on)
    }

    fn use_now(&mut self, id: CreatureId, spot: Spot, type_id: u16, on: UseOn) -> Vec<GameEvent> {
        let stack = match spot {
            Spot::Tile(place) => {
                let stack = self.world.stack(place).unwrap();
                let index = stack
                    .map(|item| item.type_id())
                    .position(|it| it == type_id);
                u8::try_from(index.unwrap()).unwrap()
            }
            _ => 0,
        };
        let order = UseOrder {
            spot,
            stack,
            type_id,
            on,
        };
        self.world.set_time(self.now);
        self.world.take_events();
        self.world.use_item(id, order, self.now);
        while let Some(trigger) = self.world.take_trigger() {
            if let Trigger::Use {
                id,
                order,
                may_walk,
                now,
            } = trigger
            {
                self.world.use_unscripted(id, order, may_walk, now);
            }
        }
        self.world.take_events()
    }

    /// Uses something it carries on someone.
    fn drink(&mut self, id: CreatureId, type_id: u16, target: CreatureId) -> Vec<GameEvent> {
        self.use_it(id, Spot::Body(0), type_id, UseOn::Creature(target))
    }

    fn place(&self, id: CreatureId) -> Position {
        self.world.creature(id).unwrap().position()
    }

    fn state(&self, id: CreatureId) -> (u32, u32) {
        let creature = self.world.creature(id).unwrap();
        (creature.health(), creature.player().unwrap().mana)
    }

    fn has(&self, id: CreatureId, type_id: u16) -> u32 {
        self.world.count_carried(id, type_id, None)
    }

    fn lies(&self, place: Position, type_id: u16) -> bool {
        let mut stack = self.world.stack(place).unwrap();
        stack.any(|item| item.type_id() == type_id)
    }
}

fn refusals(events: &[GameEvent]) -> Vec<Refusal> {
    let refused = events.iter().filter_map(|event| match event {
        GameEvent::Refused { reason, .. } => Some(*reason),
        _ => None,
    });
    refused.collect()
}

/// What was said, drunk or told.
fn words(events: &[GameEvent]) -> Vec<&str> {
    let words = events.iter().filter_map(|event| match event {
        GameEvent::Said { text, .. }
        | GameEvent::Drank { text, .. }
        | GameEvent::Told { text, .. } => Some(&**text),
        _ => None,
    });
    words.filter(|text| !text.starts_with("Using ")).collect()
}

#[test]
fn a_ladder_leads_to_the_south_of_it_or_to_the_next_free_side() {
    let ladder = Spot::Tile(at(5, 5, 7));
    for (walls, top) in [
        (&[][..], at(5, 6, 6)),
        (&[(5, 6)], at(5, 4, 6)),
        (&[(5, 6), (5, 4)], at(6, 5, 6)),
        (&[(5, 6), (5, 4), (6, 5)], at(4, 5, 6)),
    ] {
        let mut game = Game::new(walls);
        let id = game.player("Ari", at(5, 6, 7), 8, 4);
        game.use_it(id, ladder, LADDER, ITSELF);
        assert_eq!(game.place(id), top);
    }
}

#[test]
fn nobody_climbs_into_a_wall_or_from_afar() {
    let around: Vec<_> = (4..=6).flat_map(|x| (4..=6).map(move |y| (x, y))).collect();
    let mut game = Game::new(&around);
    let id = game.player("Ari", at(5, 6, 7), 8, 4);
    let ladder = Spot::Tile(at(5, 5, 7));
    let events = game.use_it(id, ladder, LADDER, ITSELF);
    assert_eq!(refusals(&events), [Refusal::NoRoom]);
    assert_eq!(game.place(id), at(5, 6, 7));

    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 8, 4);
    game.use_it(id, ladder, LADDER, ITSELF);
    assert_eq!(game.place(id).z, 7, "it has to walk there first");
}

#[test]
fn a_ladder_is_no_way_into_a_protection_zone() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(5, 6, 7), 8, 4);
    let victim = game.player("Bia", at(4, 6, 7), 8, 1);
    let blow = [(Element::Physical, 1_000_000), Default::default()];
    let world = &mut game.world;
    world.go_on_hurting(victim, blow, Some(id), Mark::default());
    let player = world.creature(id).unwrap().player().unwrap();
    assert!(player.is_locked());
    let ladder = Spot::Tile(at(5, 5, 7));
    let events = game.use_it(id, ladder, LADDER, ITSELF);
    assert_eq!(refusals(&events), [Refusal::LockedOut]);
    assert_eq!(game.place(id), at(5, 6, 7));
}

#[test]
fn a_grate_leads_down() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(7, 6, 7), 8, 4);
    game.use_it(id, Spot::Tile(at(7, 5, 7)), GRATE, ITSELF);
    assert_eq!(game.place(id), at(7, 5, 8));
}

#[test]
fn food_feeds_until_one_is_full() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 8, 4);
    game.world.give(id, HAM, 5).unwrap();
    let events = game.use_it(id, Spot::Body(0), HAM, ITSELF);
    assert_eq!(words(&events), ["Chomp."]);
    assert!(
        events
            .iter()
            .any(|event| matches!(event, GameEvent::Wasted { type_id: HAM, .. }))
    );
    assert_eq!((game.world.food_left(id), game.has(id, HAM)), (360, 4));
    game.use_it(id, Spot::Body(0), HAM, ITSELF);
    game.use_it(id, Spot::Body(0), HAM, ITSELF);
    assert_eq!(game.has(id, HAM), 2);
    // A fourth one would be more than 20 minutes.
    let events = game.use_it(id, Spot::Body(0), HAM, ITSELF);
    assert_eq!(words(&events), ["You are full."]);
    assert_eq!(game.has(id, HAM), 2);
    // What does not feed can still be taken.
    game.world.give(id, PILL, 1).unwrap();
    let events = game.use_it(id, Spot::Body(0), PILL, ITSELF);
    assert_eq!(words(&events), ["Phew!"]);
    assert_eq!(game.has(id, PILL), 0);
}

#[test]
fn the_action_bar_uses_what_the_store_keeps_after_what_is_carried() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 8, 4);
    game.world.equip(id, Vec::new());
    game.world.give(id, BAG, 1).unwrap();
    game.world.give(id, HAM, 1).unwrap();
    let paid = [(HAM, 1)];
    let potions = [(MANA, 2)];
    let given = game
        .world
        .exchange(id, &[], &paid, &potions, Overflow::Bound);
    assert_eq!(given, Ok(false));
    game.world.give(id, MANA, 1).unwrap();
    let left = |game: &Game| -> u32 {
        let usable = game.world.usable(id).filter(|look| look.type_id == MANA);
        usable.map(|look| u32::from(look.count)).sum()
    };
    assert_eq!((game.has(id, MANA), left(&game)), (1, 3));
    game.drink(id, MANA, id);
    assert_eq!((game.has(id, MANA), left(&game)), (0, 2));
    let events = game.drink(id, MANA, id);
    assert_eq!(refusals(&events), []);
    assert_eq!(left(&game), 1);
    // The flask is the player's.
    assert_eq!(game.has(id, FLASK), 2);
    game.drink(id, MANA, id);
    assert_eq!(left(&game), 0);
}

#[test]
fn a_potion_heals_leaves_a_flask_and_makes_one_wait() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 8, 4);
    game.world.give(id, MANA, 3).unwrap();
    let events = game.drink(id, MANA, id);
    assert_eq!(words(&events), ["Aaaah..."]);
    let waits = GameEvent::UseWaits { id, time: 1000 };
    assert!(events.contains(&waits), "the client shows it");
    let (health, mana) = game.state(id);
    assert!((110..=120).contains(&health), "{health}");
    assert_eq!(mana, 100);
    assert_eq!((game.has(id, MANA), game.has(id, FLASK)), (2, 1));
    // Not again within a second.
    game.now += 900;
    let events = game.use_now(id, Spot::Body(0), MANA, UseOn::Creature(id));
    assert_eq!(refusals(&events), [Refusal::Exhausted]);
    // Nor by using it on nobody, which would wait less.
    let events = game.use_it(id, Spot::Body(0), MANA, ITSELF);
    assert_eq!(refusals(&events), [Refusal::CannotUse]);
    assert_eq!(game.has(id, MANA), 2);
}

#[test]
fn a_potion_may_be_given_to_who_is_beside() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 80, 4);
    let other = game.player("Bia", at(2, 1, 7), 8, 1);
    game.world.give(id, GREAT, 2).unwrap();
    // Who gives it needs the level, not who drinks it.
    game.drink(id, GREAT, other);
    assert!(game.state(other).0 >= 525);
    assert_eq!((game.state(id).0, game.has(id, FLASK)), (100, 1));
    // The client may point at the tile.
    let tile = UseOn::Thing {
        spot: Spot::Tile(at(2, 1, 7)),
        stack: 0,
        type_id: FLOOR,
    };
    game.world.set_health(other, 100);
    game.use_it(id, Spot::Body(0), GREAT, tile);
    assert!(game.state(other).0 >= 525);
}

#[test]
fn only_who_may_drinks_it() {
    let mut game = Game::new(&[]);
    for (name, level, vocation) in [("Ari", 79, 4), ("Bia", 80, 3)] {
        let id = game.player(name, at(1, 1, 7), level, vocation);
        game.world.give(id, GREAT, 1).unwrap();
        let events = game.drink(id, GREAT, id);
        assert_eq!(
            words(&events),
            ["Only knights of level 80 or above may drink this fluid."]
        );
        assert_eq!((game.state(id).0, game.has(id, GREAT)), (100, 1));
    }
    // A promoted one is a knight too.
    let id = game.player("Cai", at(1, 1, 7), 80, 8);
    game.world.give(id, GREAT, 1).unwrap();
    game.drink(id, GREAT, id);
    assert_eq!(game.has(id, GREAT), 0);
}

#[test]
fn flasks_go_where_they_fit_and_only_to_who_wants_them() {
    let mut game = Game::new(&[]);
    let here = at(1, 1, 7);
    let id = game.player("Ari", here, 8, 4);
    // From the ground the flask stays there.
    let potion = game.world.create_item(MANA, 1).unwrap();
    game.world.lay_down(at(2, 1, 7), potion).unwrap();
    game.use_it(id, Spot::Tile(at(2, 1, 7)), MANA, UseOn::Creature(id));
    assert!(game.lies(at(2, 1, 7), FLASK) && !game.lies(at(2, 1, 7), MANA));

    let wish = |game: &mut Game, wish| {
        let player = game.world.creature_mut(id).unwrap().player_mut().unwrap();
        player.data.set("talkaction.potions.flask", wish);
    };
    game.world.give(id, MANA, 2).unwrap();
    wish(&mut game, Some(Data::Flag(true)));
    game.drink(id, MANA, id);
    assert_eq!((game.has(id, MANA), game.has(id, FLASK)), (1, 0));
    wish(&mut game, None);
    // Too heavy to carry: it is left where the player stands.
    let player = game.world.creature_mut(id).unwrap().player_mut().unwrap();
    player.capacity = 0;
    game.drink(id, MANA, id);
    assert!(game.lies(here, FLASK));
}

#[test]
fn other_potions_do_what_they_are_for() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 100, 4);
    for type_id in [ANTIDOTE, SHIELD, BERSERK, BLOOD] {
        game.world.give(id, type_id, 1).unwrap();
    }
    let poison = Affliction::simple(Ailment::Poison, Some(60_000));
    game.world.afflict(id, &poison, None);
    game.drink(id, ANTIDOTE, id);
    assert!(!game.world.has_condition(id, Ailment::Poison));

    game.use_it(id, Spot::Body(0), SHIELD, ITSELF);
    // Never more than the mana one can have.
    assert_eq!(game.world.magic_shield(id), Some((1_000, 1_000)));

    let events = game.use_it(id, Spot::Body(0), BERSERK, ITSELF);
    assert_eq!(words(&events), ["You feel stronger."]);
    let creature = game.world.creature(id).unwrap();
    let boosts = creature.conditions().iter();
    let boosts: Vec<_> = boosts.filter(|it| it.kind == Ailment::Attributes).collect();
    assert!(boosts.len() == 1 && boosts[0].is_buff);

    game.use_it(id, Spot::Body(0), BLOOD, ITSELF);
    assert_eq!(game.has(id, BLOOD), 0);
    assert_eq!(game.has(id, MANA) + game.has(id, GREAT), 1);
}

#[test]
fn the_world_may_make_potions_better_or_last() {
    let mut game = Game::new(&[]);
    let id = game.player("Ari", at(1, 1, 7), 8, 4);
    game.world.give(id, MANA, 2).unwrap();
    game.world.give(id, BLOOD, 1).unwrap();
    game.world.strengthen_potions(110, 0);
    game.world.strengthen_potions(133, 2);
    game.drink(id, MANA, id);
    assert_eq!(game.state(id).1, 146);
    // It is not used up, and so leaves no flask either.
    game.world.practise(id, true);
    game.drink(id, MANA, id);
    assert_eq!((game.has(id, MANA), game.has(id, FLASK)), (1, 1));
    assert_eq!(game.state(id).1, 292);
    // What turns into another potion always goes.
    game.use_it(id, Spot::Body(0), BLOOD, ITSELF);
    assert_eq!(game.has(id, BLOOD), 0);
}
