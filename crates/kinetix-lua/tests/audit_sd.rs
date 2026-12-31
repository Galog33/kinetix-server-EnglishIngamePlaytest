// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The spells and runes of this server, after the changes of 15.25.
#![allow(clippy::unwrap_used, clippy::panic)]

mod common;

use std::{fs, path::PathBuf, sync::Arc};

use common::Game;
use kinetix_core::{Direction, Position, Spot};
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Creature, CreatureId, CreatureKind, MonsterKind, Player, UseOn, World};
use kinetix_lua::Folders;

const GRASS: u16 = 4_515;
const BACKPACK: u16 = 2_854;
const BLANK: u16 = 3_147;
const INTENSE_HEALING: u16 = 3_152;
const ULTIMATE_HEALING: u16 = 3_160;
const SIMPLE_ARROW: u16 = 21_470;
const START: Position = Position::new(100, 100, 7);
const BESIDE: Position = Position::new(100, 101, 7);
const SPELLS: [&str; 5] = [
    "attack/druid",
    "attack/sorcerer",
    "healing",
    "making",
    "runes",
];

/// The folders with only the spells that are tested.
fn folders(name: &str) -> Folders {
    let root = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(name);
    let data = common::own_scripts();
    let own = root.join("kinetix");
    fs::create_dir_all(own.join("scripts/spells/attack")).unwrap();
    fs::create_dir_all(own.join("lib")).unwrap();
    fs::copy(data.join("lib/areas.lua"), own.join("lib/areas.lua")).unwrap();
    for file in SPELLS {
        let path = format!("scripts/spells/{file}.lua");
        fs::copy(data.join(&path), own.join(path)).unwrap();
    }
    let ported = root.join("canary");
    fs::create_dir_all(ported.join("npcs/lib")).unwrap();
    fs::create_dir_all(ported.join("monsters")).unwrap();
    fs::write(ported.join("npcs/lib/none.lua"), "").unwrap();
    fs::write(ported.join("settings.toml"), "").unwrap();
    Folders {
        own,
        ported: Some(ported),
    }
}

fn game(name: &str, vocation: u8, level: u32) -> Game {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, ground);
    let backpack = ItemType {
        takeable: true,
        extra: Extra::Container,
        capacity: 20,
        wear: Some(Wear::Slot(3)),
        ..ItemType::default()
    };
    types.insert(BACKPACK, backpack);
    for id in [BLANK, INTENSE_HEALING, ULTIMATE_HEALING, SIMPLE_ARROW] {
        let stacks = ItemType {
            takeable: true,
            extra: Extra::Count,
            aimed: true,
            ..ItemType::default()
        };
        types.insert(id, stacks);
    }
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: Position::new(90 + n % 20, 90 + n / 20, 7),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let map = BaseMap::from_tiles(&tiles, &types).unwrap();
    let game = Game::new(World::new(map, types), START);
    game.load(&folders(name));
    change(&game, |player| {
        player.vocation = vocation;
        player.level = level;
        player.magic.level = 100;
        player.mana = 10_000;
        player.soul = 100;
        player.premium_until = u32::MAX;
    });
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.run(&format!("assert(world.players()[1]:give({BACKPACK}, 1))"));
    game
}

fn change(game: &Game, with: impl FnOnce(&mut Player)) {
    let mut world = game.world.borrow_mut();
    let creature = world.creature_mut(game.player).unwrap();
    with(creature.player_mut().unwrap());
}

fn mana(game: &Game) -> u32 {
    let world = game.world.borrow();
    world.creature(game.player).unwrap().player().unwrap().mana
}

fn health(game: &Game, id: CreatureId) -> u32 {
    game.world.borrow().creature(id).unwrap().health()
}

fn use_rune(game: &mut Game, rune: u16, on: CreatureId) {
    game.now += 5_000;
    game.lay(rune, 1, START);
    let stack = game.index_of(START, rune);
    game.use_from(Spot::Tile(START), stack, rune, UseOn::Creature(on));
}

#[test]
fn healing_runes_do_not_heal_other_players() {
    for rune in [ULTIMATE_HEALING, INTENSE_HEALING] {
        let mut game = game(&format!("audit_sd_rune_{rune}"), 2, 100);
        let mut other = Creature::new("Other", BESIDE, 1_000);
        other.kind = CreatureKind::Player(Box::default());
        let other = game.world.borrow_mut().add_creature(other);
        game.world.borrow_mut().set_health(other, 100);

        use_rune(&mut game, rune, other);
        assert_eq!(health(&game, other), 100);
        assert_eq!(game.types_at(START).last(), Some(&rune), "not spent");

        let player = game.player;
        game.world.borrow_mut().set_max_health(player, 1_000);
        game.world.borrow_mut().set_health(player, 10);
        use_rune(&mut game, rune, player);
        assert!(health(&game, player) > 10);
    }
}

#[test]
fn great_death_beam_needs_no_wheel_but_the_promotion() {
    for (vocation, spent) in [(1, 0), (5, 140)] {
        let game = game(&format!("audit_sd_beam_{vocation}"), vocation, 66);
        let _ = game.engine.say(game.player, "exevo max mort", 10_000);
        assert_eq!(10_000 - mana(&game), spent, "vocation {vocation}");
    }
}

#[test]
fn arrow_call_makes_thirty_arrows() {
    let game = game("audit_sd_arrows", 3, 8);
    let _ = game.engine.say(game.player, "exevo infir con", 10_000);
    assert_eq!(game.carried(SIMPLE_ARROW), 30);
}

#[test]
fn strong_ice_wave_hits_with_the_lower_power() {
    let mut game = game("audit_sd_ice", 2, 40);
    // In front of who faces south.
    let kind = MonsterKind {
        name: "Target".into(),
        max_health: 100_000,
        ..MonsterKind::default()
    };
    let target = Creature::monster_of(Arc::new(kind), BESIDE);
    let target = game.world.borrow_mut().add_creature(target);
    game.world.borrow_mut().turn(game.player, Direction::South);
    // Use repeatable rolls, and distinguish the innate 5% critical chance from
    // the spell's base damage. At level 40 and magic level 100, base power 140
    // gives 8 + 140 * 106 / 25 = 601.6, with a 26% spread.
    game.world.borrow_mut().choose_luck(7);
    let (mut total, mut regular, mut critical) = (0, 0, 0);
    for _ in 0..200 {
        game.live(10_000);
        {
            let mut world = game.world.borrow_mut();
            // Monsters can wander between casts, so restore the target tile.
            if world.creature(target).unwrap().position() != BESIDE {
                world.teleport(target, BESIDE).unwrap();
            }
            world.set_health(target, 100_000);
        }
        change(&game, |player| player.mana = 10_000);
        game.events();
        let _ = game
            .engine
            .say(game.player, "exevo gran frigo hur", game.now);
        game.engine.settle(game.now);
        for event in game.events() {
            let kinetix_game::GameEvent::Struck(dealt) = event else {
                continue;
            };
            if dealt.victim.id != target {
                continue;
            }
            let hit = dealt.amounts.iter().map(|(amount, _)| amount).sum::<u32>();
            if dealt.mark.critical {
                assert!((490..=834).contains(&hit), "critical damage {hit}");
                critical += 1;
            } else {
                assert!((445..=758).contains(&hit), "regular damage {hit}");
                total += hit;
                regular += 1;
            }
        }
    }
    assert!(
        regular > 150 && critical > 0,
        "{regular} regular, {critical} critical"
    );
    let mean = total / regular;
    assert!((580..=624).contains(&mean), "regular mean {mean}");
}
