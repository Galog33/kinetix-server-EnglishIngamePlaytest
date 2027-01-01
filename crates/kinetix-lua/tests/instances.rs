// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What scripts do in copies of the map: quests that stay outside, and the
//! rooms of bosses that a team has for itself.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

mod common;

use std::{fs, path::PathBuf};

use common::Game;
use kinetix_core::Position;
use kinetix_data::{
    instances::InstanceRules,
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawDetails, RawItem, RawTile},
    zones::{Zone, ZoneKind},
};
use kinetix_game::{Creature, CreatureId, CreatureKind, GameEvent, Player, UseOn, World};
use kinetix_lua::Folders;

const GRASS: u16 = 100;
const LEVER: u16 = 101;
const CHEST: u16 = 102;
const SIZE: u16 = 50;
/// The answer to the window of difficulties, and the race of the boss in it.
const ANSWER: u8 = 0xC2;
const START: u8 = 0;
const CANCEL: u8 = 1;
const KING: u32 = 2;
const ITSELF: UseOn = UseOn::Itself { window: 0 };

const ROOM: &str = r#"
local function at(x, y) return world.position(1000 + x, 1000 + y, 7) end
world.boss_room({
    boss = "Rat King", at = at(15, 15),
    lever = at(5, 5), places = { at(4, 5), at(3, 5) }, arrives = at(12, 12),
    area = { 1010, 1010, 1019, 1019, 7 }, exit = at(2, 2), portal = at(11, 18),
    monsters = { { "Rat", at = { at(14, 12), at(16, 12) } } },
    MORE
})
world.boss_room({
    boss = "Rat", lever = at(5, 8), places = { at(4, 8) }, arrives = at(12, 12),
    area = { 1010, 1010, 1019, 1019, 7 }, exit = at(2, 2), at = at(15, 15), began = function() end,
})
on.use({ action_id = 500, run = function(use) use.player:message("the chest opens") end })
on.step_in({ position = at(31, 33), run = function(step) step.creature:message("the floor speaks") end })
"#;

const DIFFICULTY: &str = r#"
opens_ahead = 3
damage_per_level = 10
health_per_level = 5
loot_per_level = 2
learning_damage = 50
bad_luck_per_victory = 25
[[boss]]
name = "Rat King"
"#;

const RATS: &str = r#"
for race, name in ipairs({ "Rat", "Rat King" }) do
    Game.createMonsterType(name):register({
        raceId = race,
        description = "a rat", experience = 5, outfit = { lookType = 21 }, health = 100, maxHealth = 100,
        race = "blood", flags = {}, attacks = {}, defenses = {},
    })
end
"#;

fn at(x: u16, y: u16) -> Position {
    Position::new(1000 + x, 1000 + y, 7)
}

/// A map with a room of a boss, a hunt with a chest of a quest, and a team of
/// one before the lever.
fn game(name: &str, more: &str) -> Game {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, ground);
    for id in [LEVER, CHEST] {
        let fixed = ItemType {
            fixed: true,
            ..ItemType::default()
        };
        types.insert(id, fixed);
    }
    let marked = |type_id, action_id| RawItem {
        type_id,
        details: Some(Box::new(RawDetails {
            action_id,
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
                (5, 5 | 8) => items.push(marked(LEVER, 0)),
                (31, 31) => items.push(marked(CHEST, 500)),
                _ => {}
            }
            let zone = if (10..20).contains(&x) && (10..20).contains(&y) {
                vec![9]
            } else if (30..40).contains(&x) && (30..40).contains(&y) {
                vec![4]
            } else {
                Vec::new()
            };
            RawTile {
                position: at(x, y),
                zones: zone,
                items,
                ..RawTile::default()
            }
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let zone = |number, name: &str, kind| Zone {
        number,
        name: name.into(),
        kind,
    };
    world.instance_rules = InstanceRules::read("hunt.maximum = 5\nboss.maximum = 1").unwrap();
    world.chart_instances(vec![
        zone(9, "Anything", ZoneKind::Boss),
        zone(4, "Rats", ZoneKind::Hunt),
    ]);
    let mut game = Game::new(world, at(4, 5));
    let folder = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(name);
    fs::create_dir_all(folder.join("scripts")).unwrap();
    fs::write(folder.join("scripts/test.lua"), ROOM.replace("MORE", more)).unwrap();
    let ported = folder.join("ported");
    for (file, text) in [
        ("settings.toml", ""),
        ("npcs/lib/none.lua", ""),
        ("monsters/rats.lua", RATS),
        ("systems/boss-difficulty/boss-difficulty.toml", DIFFICULTY),
    ] {
        let file = ported.join(file);
        fs::create_dir_all(file.parent().unwrap()).unwrap();
        fs::write(file, text).unwrap();
    }
    game.load(&Folders {
        own: folder,
        ported: Some(ported),
    });
    game.world.borrow_mut().settle_instances().unwrap();
    game.engine.startup(game.now);
    game.wait(100);
    game.events();
    game
}

impl Game {
    fn pull(&mut self) {
        self.use_at(at(5, 5), LEVER, ITSELF);
    }

    fn choose(&mut self, copy: Option<bool>) {
        self.engine.choose_room(self.player, copy, self.now);
        self.engine.settle(self.now);
    }

    /// Closes the window of difficulties or starts the fight in it.
    fn answer(&mut self, action: u8, level: u16) {
        let mut rest = KING.to_le_bytes().to_vec();
        rest.push(action);
        rest.extend(level.to_le_bytes());
        self.now += 500;
        self.world.borrow_mut().set_time(self.now);
        assert!(self.engine.receive(self.player, ANSWER, &rest, self.now));
        self.engine.settle(self.now);
    }

    /// The question about the rooms, if one was asked since the last time.
    fn offer(&self) -> Option<(Option<String>, [bool; 2])> {
        let events = self.events().into_iter();
        events.rev().find_map(|event| match event {
            GameEvent::RoomsOffered { boss, problems, .. } => {
                Some((boss.map(String::from), problems.map(|it| it.is_some())))
            }
            _ => None,
        })
    }

    fn is_inside(&self) -> bool {
        self.world.borrow().is_in_instance(self.player)
    }

    fn origin(&self) -> Position {
        self.world.borrow().true_place(self.position())
    }

    fn named(&self, name: &str) -> Vec<CreatureId> {
        let world = self.world.borrow();
        let all = world.creatures_around(self.position(), 12, 7..=7);
        all.filter(|&id| &*world.creature(id).unwrap().name == name)
            .collect()
    }
}

fn someone(game: &Game, position: Position) -> CreatureId {
    let mut player = Player::default();
    player.character = 9;
    player.rank = 1;
    let mut creature = Creature::new("Other", position, 100);
    creature.kind = CreatureKind::Player(Box::new(player));
    game.world.borrow_mut().add_creature(creature)
}

#[test]
fn the_leader_chooses_a_copy_of_the_room() {
    let mut game = game("copy-of-a-room", "");
    game.pull();
    assert_eq!(game.offer(), Some((Some("Rat King".into()), [false; 2])));
    assert_eq!(game.position(), at(4, 5), "nobody goes before the answer");
    game.choose(Some(true));
    assert!(game.is_inside());
    assert_eq!(game.origin(), at(12, 12));
    assert_eq!(
        (game.named("Rat King").len(), game.named("Rat").len()),
        (1, 2)
    );

    // The common room is as free as before, and no other copy fits.
    let common = game
        .world
        .borrow()
        .creatures_around(at(15, 15), 8, 7..=7)
        .count();
    assert_eq!(common, 0);
    assert_eq!(game.world.borrow().instance_count(), 1);
    game.engine.settle(game.now);

    // Its end takes everyone out, and the copy with it.
    let king = game.named("Rat King")[0];
    game.world.borrow_mut().remove_creature(king);
    for _ in 0..21 * 60 {
        game.wait(1_000);
    }
    assert_eq!(game.position(), at(2, 2));
    assert_eq!(game.world.borrow().instance_count(), 0);
    assert_eq!(game.world.borrow().monster_count(), 0);

    // It has to wait for this boss, as after the common room.
    game.place(at(4, 5));
    game.events();
    game.pull();
    assert_eq!(game.offer(), None);
    assert_eq!(game.position(), at(4, 5));
}

#[test]
fn the_common_room_works_as_ever() {
    let mut game = game("common-room", "wait = 0,");
    game.pull();
    game.choose(Some(false));
    assert!(!game.is_inside());
    assert_eq!(game.position(), at(12, 12));
    assert_eq!(game.named("Rat King").len(), 1);
    // Someone else finds it taken, and may still have a copy.
    let hero = game.player;
    game.player = someone(&game, at(4, 5));
    game.events();
    game.pull();
    assert_eq!(game.offer(), Some((Some("Rat King".into()), [true, false])));
    game.choose(Some(false));
    assert_eq!(game.position(), at(4, 5));
    game.pull();
    game.choose(Some(true));
    assert!(game.is_inside());
    assert_eq!(game.named("Rat King").len(), 1);
    game.player = hero;
    assert_eq!(game.position(), at(12, 12));
}

#[test]
fn the_window_of_difficulties_keeps_the_choice_until_the_fight_starts() {
    let mut game = game("copy-with-difficulty", "difficulty = true, wait = 0,");
    game.pull();
    assert_eq!(game.offer(), Some((Some("Rat King".into()), [false; 2])));
    game.choose(Some(true));
    assert_eq!(game.position(), at(4, 5), "the fight did not start yet");
    game.answer(CANCEL, 0);
    assert_eq!(game.offer(), Some((None, [false; 2])));
    assert_eq!(game.position(), at(4, 5));

    // What was chosen before is not kept, and a mark may be taken away.
    game.pull();
    game.choose(Some(true));
    game.choose(Some(false));
    game.answer(START, 1);
    assert!(!game.is_inside());
    assert_eq!(game.position(), at(12, 12));

    // Another team: the common room is taken, the copy is not.
    game.player = someone(&game, at(4, 5));
    game.events();
    game.pull();
    assert_eq!(game.offer(), Some((Some("Rat King".into()), [true, false])));
    game.choose(Some(true));
    game.answer(START, 1);
    assert!(game.is_inside());
    assert_eq!(game.origin(), at(12, 12));
    assert_eq!(game.named("Rat King").len(), 1);
}

#[test]
fn neither_room_is_an_answer_too_and_a_question_ends() {
    let mut game = game("no-room", "");
    game.choose(Some(true));
    assert!(!game.is_inside(), "nothing was asked");
    game.pull();
    game.choose(None);
    assert_eq!(game.position(), at(4, 5));
    game.pull();
    for _ in 0..31 {
        game.wait(1_000);
    }
    assert_eq!(game.offer(), Some((None, [false; 2])));
    game.choose(Some(true));
    assert!(!game.is_inside(), "too late");
}

#[test]
fn who_goes_out_by_the_portal_leaves_the_copy_to_end() {
    let mut game = game("portal-of-a-copy", "wait = 0,");
    game.pull();
    game.choose(Some(true));
    let here = game.position();
    let portal = Position::new(here.x - 1, here.y + 6, here.z);
    game.place(portal);
    assert_eq!(game.position(), at(2, 2));
    assert_eq!(game.world.borrow().instance_count(), 1);
    for _ in 0..70 {
        game.wait(1_000);
    }
    assert_eq!(game.world.borrow().instance_count(), 0);
    // The next one has all of it again.
    game.place(at(4, 5));
    game.pull();
    game.choose(Some(true));
    assert_eq!(
        (game.named("Rat King").len(), game.named("Rat").len()),
        (1, 2)
    );
}

#[test]
fn who_leaves_a_copy_of_a_room_goes_to_its_exit() {
    let mut game = game("leaving-a-copy", "");
    game.pull();
    game.choose(Some(true));
    assert!(game.world.borrow_mut().leave_instance(game.player));
    assert_eq!(game.position(), at(2, 2), "not amid the fight of others");
}

#[test]
fn a_room_with_functions_has_no_copies_unless_it_says_so() {
    let mut game = game("room-with-functions", "");
    game.place(at(4, 8));
    game.events();
    game.use_at(at(5, 8), LEVER, ITSELF);
    assert_eq!(game.offer(), None);
    assert_eq!(game.position(), at(12, 12), "straight to the common room");
}

#[test]
fn quests_stay_out_of_copies_unless_the_rules_let_them_in() {
    let mut game = game("quests-in-copies", "");
    let copy = game.world.borrow_mut().open_instance(1).unwrap();
    let inside = |game: &Game, x, y| {
        let world = game.world.borrow();
        world.place_in_instance(copy, at(x, y)).unwrap()
    };
    let (beside, chest, floor) = (
        inside(&game, 32, 32),
        inside(&game, 31, 31),
        inside(&game, 31, 33),
    );
    let heard = |game: &Game, text: &str| game.told().iter().any(|it| it.contains(text));

    game.place(at(32, 32));
    game.use_at(at(31, 31), CHEST, ITSELF);
    game.place(at(31, 33));
    assert!(heard(&game, "the chest opens"));
    game.place(beside);
    game.told();
    game.use_at(chest, CHEST, ITSELF);
    assert!(!heard(&game, "the chest opens"));
    game.place(floor);
    assert!(!heard(&game, "the floor speaks"));

    let rules = "boss.maximum = 1\nhunt.maximum = 5\nhunt.quests = true";
    game.world.borrow_mut().instance_rules = InstanceRules::read(rules).unwrap();
    game.place(beside);
    game.use_at(chest, CHEST, ITSELF);
    assert!(heard(&game, "the chest opens"));
    game.place(floor);
    assert!(heard(&game, "the floor speaks"));
}
