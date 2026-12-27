// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Spells that monsters cast, each written as a table.
#![allow(clippy::unwrap_used, clippy::panic)]

mod common;

use std::{fs, path::PathBuf};

use common::Game;
use kinetix_core::{Direction, Position};
use kinetix_data::{
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Act, Ailment, Attack, CreatureId, GameEvent, MonsterKind, World};
use kinetix_lua::Folders;

const GRASS: u16 = 100;
const HEALTH: u32 = 10_000;

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

/// A square of grass with the player two tiles north of the middle.
fn game() -> Game {
    let mut types = ItemTypes::default();
    let grass = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, grass);
    let tiles: Vec<_> = (0..225)
        .map(|n| RawTile {
            position: at(n % 15, n / 15),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    for name in ["Mage", "Friend", "Rat"] {
        let kind = MonsterKind {
            name: name.into(),
            max_health: HEALTH,
            hostile: true,
            speed: 0,
            ..MonsterKind::default()
        };
        world.define_monster(kind);
    }
    let mut game = Game::new(world, at(7, 5));
    // The clock of the world only moves as time goes by.
    game.live(1);
    game
}

/// A folder with one script, and the shapes the server comes with.
fn own(name: &str, script: &str) -> Folders {
    let root = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(name);
    let areas = fs::read_to_string(common::own_scripts().join("lib/areas.lua")).unwrap();
    // The rest is what a folder of scripts cannot go without.
    for (path, text) in [
        ("scripts/test.lua", script),
        ("lib/areas.lua", &areas),
        ("old/settings.lua", "houseBuyLevel = 100"),
        ("old/base/core.lua", common::OLD_CORE),
        ("old/base/npclib/load.lua", ""),
        ("old/base/scripts/lib/none.lua", ""),
        ("old/global/scripts/lib/none.lua", ""),
        ("old/global/lib/lib.lua", ""),
        ("old/monsters/none.lua", ""),
        ("old/npcs/none.lua", ""),
    ] {
        let path = root.join(path);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    }
    Folders {
        ported: Some(root.join("old")),
        own: root,
        festivals: false,
    }
}

/// A game in which the mage, in the middle, casts what the script tells.
struct Fight {
    game: Game,
    mage: CreatureId,
    friend: CreatureId,
}

impl Fight {
    fn new(name: &str, table: &str) -> Self {
        let script =
            format!("local areas = include('areas')\nmonster_spell('Test Spell', {{ {table} }})");
        let game = game();
        game.load(&own(name, &script));
        let born = |name: &str, place| {
            let mut world = game.world.borrow_mut();
            let id = world.create_monster(name, place, None, false).unwrap();
            world.set_health(id, HEALTH / 2);
            id
        };
        let (mage, friend) = (born("Mage", at(7, 7)), born("Friend", at(8, 7)));
        {
            let mut world = game.world.borrow_mut();
            world.set_target(mage, Some(game.player));
            world.turn(mage, Direction::North);
            world.set_health(game.player, 100);
        }
        game.engine.settle(game.now);
        game.events();
        Self { game, mage, friend }
    }

    /// Has it cast this every second from now on: once in the first second.
    fn cast(&mut self, amount: (u32, u32), milliseconds: u64) {
        let attack = Attack {
            every_ms: 1_000,
            chance: 100,
            range: 0,
            act: Act::Script {
                name: "test spell".into(),
                amount,
            },
        };
        self.game.world.borrow_mut().teach_attack(self.mage, attack);
        self.game.live(milliseconds);
    }

    fn health(&self, id: CreatureId) -> u32 {
        let world = self.game.world.borrow();
        world.creature(id).map_or(0, |it| it.health())
    }

    fn count(&self, name: &str) -> usize {
        let world = self.game.world.borrow();
        let near = world.creatures_around(at(7, 7), 10, 7..=7);
        near.filter(|&id| world.creature(id).is_some_and(|it| &*it.name == name))
            .count()
    }

    fn said(&self) -> Vec<String> {
        let events = self.game.events().into_iter();
        events
            .filter_map(|event| match event {
                GameEvent::Said { text, .. } => Some(text.to_string()),
                _ => None,
            })
            .collect()
    }
}

#[test]
fn how_much_it_hurts_comes_from_the_monster_or_the_table() {
    let wave = "aim = 'ahead', area = areas.wave(1, 1, 3), element = 'fire', effect = 'fire area'";
    let mut fight = Fight::new("monster_amount", wave);
    fight.cast((30, 30), 1_000);
    assert_eq!(fight.health(fight.game.player), 70);
    // Monsters leave each other alone.
    assert_eq!(fight.health(fight.friend), HEALTH / 2);

    let mut fight = Fight::new("table_amount", &format!("{wave}, damage = 45"));
    fight.cast((30, 30), 1_000);
    assert_eq!(fight.health(fight.game.player), 55);
}

#[test]
fn some_are_hurt_or_healed_by_what_they_are() {
    let table = "area = areas.circle3, effect = 'blue magic',
        hurts = { player = 10, mage = 50 }, heals = { monster = { 100, 100 }, rat = 0 }";
    let mut fight = Fight::new("monster_names", table);
    fight.cast((0, 0), 1_000);
    assert_eq!(fight.health(fight.game.player), 90);
    assert_eq!(fight.health(fight.friend), HEALTH / 2 + 100);
    assert_eq!(fight.health(fight.mage), HEALTH / 2 + 50);
}

#[test]
fn what_stays_on_a_player_is_told_in_the_table() {
    let table = "area = areas.circle3, effect = 'stun', slows = { by = { 0.4, 0.6 }, lasts = 5 },
        roots = 3, frightens = 3, hexes = 'intense'";
    let mut fight = Fight::new("monster_ailments", table);
    fight.cast((0, 0), 1_000);
    let world = fight.game.world.borrow();
    for ailment in [
        Ailment::Paralyze,
        Ailment::Rooted,
        Ailment::Feared,
        Ailment::IntenseHex,
    ] {
        assert!(
            world.has_condition(fight.game.player, ailment),
            "{ailment:?}"
        );
    }
}

#[test]
fn a_curse_hurts_more_each_time() {
    let table = "area = areas.circle3, effect = 'stun', wait = 60,
        over_time = { condition = 'curse', every = 1, first = 10, grows = 1.5, times = 3 }";
    let mut fight = Fight::new("monster_curse", table);
    fight.cast((0, 0), 6_000);
    // 10, 15 and 23.
    assert_eq!(fight.health(fight.game.player), 52);
}

#[test]
fn it_calls_no_more_than_it_may_have() {
    let table = "summons = { monster = 'Rat', most = 3, near = 1 }";
    let mut fight = Fight::new("monster_summons", table);
    fight.cast((0, 0), 4_500);
    assert_eq!(fight.count("Rat"), 3);

    let table = "summons = { monster = 'Rat', count = 1, most = 2, near = 1, free = true }";
    let mut fight = Fight::new("monster_free_summons", table);
    fight.cast((0, 0), 1_000);
    assert_eq!(fight.count("Rat"), 1);
    fight.game.live(4_000);
    assert_eq!(fight.count("Rat"), 2);
}

#[test]
fn it_may_warn_and_strike_later() {
    let table = "area = areas.circle3, element = 'ice', damage = 20, delay = 2, wait = 30,
        says = { 'Careful!', 'Now!' }, vanishes = true";
    let mut fight = Fight::new("monster_later", table);
    fight.cast((0, 0), 1_000);
    assert_eq!(fight.said(), ["Careful!"]);
    assert_eq!(fight.health(fight.game.player), 100);
    fight.game.live(3_000);
    assert_eq!(fight.said(), ["Now!"]);
    assert_eq!(fight.health(fight.game.player), 80);
    assert_eq!(fight.count("Mage"), 0);
}

#[test]
fn a_function_says_when_and_what_it_strikes() {
    let table = "element = 'holy', effect = 'holy', damage = 25, cast = function(cast)
        assert(cast.caster:is_monster() and cast.target == nil)
        if not cast:ready(60) then return false end
        cast.caster:recover(7)
        cast:strike({ area = areas.circle1 })
        after(1000, function() cast:strike({ area = areas.circle3 }) end)
    end";
    let mut fight = Fight::new("monster_function", table);
    fight.cast((0, 0), 1_000);
    assert_eq!(fight.health(fight.game.player), 100);
    fight.game.live(4_000);
    assert_eq!(fight.health(fight.game.player), 75);
    assert_eq!(fight.health(fight.mage), HEALTH / 2 + 7);
}

#[test]
fn a_table_written_wrong_says_what_is_wrong() {
    let bad = [
        ("", "it needs something to do"),
        ("effect = 'nothing like it'", "'effect' must be"),
        ("efect = 'stun'", "there is no option 'efect'"),
        ("effect = 'stun', aim = 'back'", "'aim' must be one of"),
        (
            "effect = 'stun', damage = 10",
            "'damage' needs an 'element'",
        ),
        ("element = 'fire', damage = { 20, 10 }", "'damage' must be"),
        ("element = 'fire', trail = 'stun'", "goes to a 'target'"),
        ("hexes = 'worse'", "needs a 'target'"),
        (
            "weakens = { skills = { 'melee' }, lasts = 5 }",
            "either 'to'",
        ),
        (
            "weakens = { skills = { 'luck' }, to = 50, lasts = 5 }",
            "'skills' is a list with some of",
        ),
        ("slows = { by = 2, lasts = 5 }", "'slows' must be"),
        ("summons = { monster = 'Rat' }", "'most', how many"),
        ("heals = {}", "'heals' must be"),
        ("cast = function() end, delay = 2", "says there when"),
        (
            "effect = 'stun', either = { { area = 'x' } }",
            "in it 'area' must be",
        ),
    ];
    for (index, (table, told)) in bad.iter().enumerate() {
        let script = format!("monster_spell('Test Spell', {{ {table} }})");
        let folders = own(&format!("monster_bad_{index}"), &script);
        let report = game().engine.load(&folders).unwrap();
        let broken = report.broken.join("\n");
        assert!(broken.contains(told), "{table}: {broken}");
        assert!(broken.contains("test.lua:1"), "{broken}");
    }
    let twice = "monster_spell('A', { effect = 'stun' }) monster_spell('a', { effect = 'stun' })";
    let report = game().engine.load(&own("monster_twice", twice)).unwrap();
    assert!(report.broken.join("").contains("already has this name"));
}
