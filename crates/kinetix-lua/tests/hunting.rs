// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Spells, runes and monsters of Canary, cast and hunted on the real map.
//! Needs its folder, as `datapack.rs` does.
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{fs, fs::File};

use common::Game;
use kinetix_core::{Element, Position, SpellAim, Spot};
use kinetix_data::{items::ItemTypes, map::BaseMap};
use kinetix_game::{
    Creature, CreatureId, CreatureKind, GameEvent, MoveOrder, Player, STAFF, UseOn, World,
};
use kinetix_lua::Folders;

/// Grass outside of any protection zone.
const FIELD: Position = Position::new(32_369, 32_160, 7);
const BACKPACK: u16 = 2854;
const KNIGHT: u8 = 8;
const SORCERER: u8 = 5;

fn start() -> Game {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let map = File::open(content.join("world/otservbr.otbm")).unwrap();
    let mut world = World::new(BaseMap::load(map, &types).unwrap(), types);
    world.number_items_from(1_000);
    world.choose_luck(7);
    let potions = fs::read_to_string(content.join("items/potions.toml")).unwrap();
    world.provisions.read_potions(&potions).unwrap();
    let field = open_field(&world);
    let game = Game::new(world, field);
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    game.engine.load(&folders).unwrap();
    game.engine.startup(game.now);
    game
}

/// The center of a square of free tiles where fighting is allowed.
fn open_field(world: &World) -> Position {
    let mut places = (0..200).flat_map(|x| (0..200).map(move |y| (x, y)));
    let (x, y) = places
        .find(|&(x, y)| {
            (0..9).all(|by_x| {
                (0..9).all(|by_y| {
                    let at = Position::new(FIELD.x - 100 + x + by_x, FIELD.y - 100 + y + by_y, 7);
                    let traits = world.traits(at);
                    traits.has_ground() && !traits.blocks() && !world.is_safe_zone(at)
                })
            })
        })
        .unwrap();
    Position::new(FIELD.x - 96 + x, FIELD.y - 96 + y, 7)
}

impl Game {
    fn change(&self, change: impl FnOnce(&mut Player)) {
        let mut world = self.world.borrow_mut();
        change(
            world
                .creature_mut(self.player)
                .unwrap()
                .player_mut()
                .unwrap(),
        );
    }

    fn become_hunter(&self, vocation: u8, level: u32) {
        self.change(|player| {
            player.vocation = vocation;
            player.level = level;
            player.experience = kinetix_game::experience_for_level(level);
            player.magic.level = 30;
            player.premium_until = u32::MAX;
            player.soul = 100;
        });
        let mut world = self.world.borrow_mut();
        world.refresh_limits(self.player);
        world.set_health(self.player, 100_000);
        world.give_mana(self.player, 100_000, None);
        drop(world);
        self.engine.settle(self.now);
        self.events();
    }

    fn monster(&self, name: &str, x: i32, y: i32) -> CreatureId {
        let at = self.position();
        let place = Position::new(
            at.x.checked_add_signed(i16::try_from(x).unwrap()).unwrap(),
            at.y.checked_add_signed(i16::try_from(y).unwrap()).unwrap(),
            at.z,
        );
        let id = self
            .world
            .borrow_mut()
            .create_monster(name, place, None, false)
            .unwrap();
        self.engine.settle(self.now);
        id
    }

    fn say(&mut self, text: &str) -> bool {
        self.now += 10_000;
        self.world.borrow_mut().set_time(self.now);
        self.engine.say(self.player, text, self.now)
    }

    /// Casts with an aim, and says which of these were hit.
    fn aim(&mut self, words: &str, aim: SpellAim, at: &[CreatureId]) -> Vec<bool> {
        self.now += 60_000;
        {
            let mut world = self.world.borrow_mut();
            world.set_time(self.now);
            world.give_mana(self.player, 100_000, None);
            for &id in at {
                world.set_health(id, 100_000);
            }
        }
        let before: Vec<_> = at.iter().map(|&id| self.health(id)).collect();
        assert!(self.engine.say_at(self.player, words, aim, self.now));
        let hit = at.iter().zip(before);
        hit.map(|(&id, before)| self.health(id) != before).collect()
    }

    fn health(&self, id: CreatureId) -> Option<u32> {
        self.world.borrow().creature(id).map(Creature::health)
    }

    fn mana(&self) -> u32 {
        let world = self.world.borrow();
        world.creature(self.player).unwrap().player().unwrap().mana
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn spells_runes_and_monsters_of_canary_work() {
    let mut game = start();
    spells_of_a_sorcerer(&mut game);
    runes(&mut game);
    potions(&mut game);
    spells_of_a_knight(&mut game);
    monsters_fight_back(&mut game);
    scripts_add_to_loot(&mut game);
}

#[test]
#[ignore = "needs the content and the map"]
fn harbinger_and_schiach_corpses_can_be_opened_and_looted() {
    let mut game = start();
    game.become_hunter(KNIGHT, 100);
    game.change(|player| player.stamina_minutes = 2_000);

    for (name, expected_corpse, coin, decay_to, dx) in [
        ("Soul-Broken Harbinger", 30134, 3035, 30138, 1),
        ("Schiach", 30301, 3031, 30300, -1),
    ] {
        let corpse_type = game.world.borrow().monster_kind(name).unwrap().corpse;
        let monster = game.monster(name, dx, 0);
        let position = game.world.borrow().creature(monster).unwrap().position();
        game.events();
        let blow = [(Element::Physical, 1_000_000), Default::default()];
        game.world.borrow_mut().go_on_hurting(
            monster,
            blow,
            Some(game.player),
            kinetix_game::Mark::default(),
        );
        game.engine.settle(game.now);
        assert!(game.health(monster).is_none(), "{name} did not die");
        assert!(
            game.types_at(position).contains(&corpse_type),
            "{name} corpse missing"
        );
        game.use_at(position, corpse_type, UseOn::Itself { window: 0 });
        let mut world = game.world.borrow_mut();
        let shown = world
            .window(game.player, 0)
            .unwrap_or_else(|| panic!("{name} corpse did not open"));
        let loot = world.container(shown).unwrap();
        assert!(
            loot.items().any(|item| item.type_id() == coin),
            "{name} coin loot missing"
        );
        assert_eq!(corpse_type, expected_corpse, "{name}");
        let types = world.item_types();
        assert!(types.get(corpse_type).unwrap().is_container(), "{name}");
        assert_eq!(
            types.decay(corpse_type).unwrap().into,
            Some(decay_to),
            "{name}"
        );
        world.close(game.player, 0);
        drop(world);
        game.engine.settle(game.now);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn the_body_of_sugar_mommy_holds_her_rewards_and_rots() {
    const STAGES: [u16; 4] = [48417, 48416, 48415, 48414];
    const REWARD_BAG: u16 = 19202;
    const PLATINUM: u16 = 3035;
    let mut game = start();
    game.become_hunter(KNIGHT, 100);
    game.change(|player| player.stamina_minutes = 2_000);
    // Who has belongings has a reward chest too.
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.engine.settle(game.now);
    let boss = game.monster("Sugar Mommy", 1, 0);
    let position = game.world.borrow().creature(boss).unwrap().position();
    game.world.borrow_mut().go_on_hurting(
        boss,
        [(Element::Physical, 1_000_000), Default::default()],
        Some(game.player),
        kinetix_game::Mark::default(),
    );
    game.engine.settle(game.now);
    assert!(game.health(boss).is_none());
    assert!(game.types_at(position).contains(&STAGES[0]));

    game.use_at(position, STAGES[0], UseOn::Itself { window: 0 });
    let shown = |game: &Game| -> Vec<u16> {
        let world = game.world.borrow();
        let window = world.window(game.player, 0).expect("it opens");
        let inside = world.container(window).unwrap();
        inside.items().map(|item| item.type_id()).collect()
    };
    assert_eq!(shown(&game), [REWARD_BAG]);
    assert_eq!(game.world.borrow().rewards(game.player), 1);
    game.now += 2_000;
    let bag = Spot::Window {
        window: 0,
        index: 0,
    };
    game.use_from(bag, 0, REWARD_BAG, UseOn::Itself { window: 0 });
    assert!(shown(&game).contains(&PLATINUM));

    for (stage, seconds) in STAGES.into_iter().zip([0, 11, 301, 301]) {
        game.now += seconds * 1_000;
        while game.world.borrow_mut().take_due(game.now) {}
        game.engine.settle(game.now);
        assert!(game.types_at(position).contains(&stage), "{stage}");
    }
    let world = game.world.borrow();
    let types = world.item_types();
    for (stage, next) in STAGES.into_iter().zip([48416, 48415, 48414, 0]) {
        let into = types.decay(stage).unwrap().into;
        assert_eq!(into.unwrap_or(0), next, "{stage}");
        assert_eq!(types.get(stage).unwrap().is_container(), next != 0);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn bosses_leave_a_body_that_holds_their_rewards() {
    const REWARD_BAG: u16 = 19202;
    const PLATINUM: u16 = 3035;
    let mut game = start();
    game.become_hunter(KNIGHT, 100);
    game.change(|player| player.stamina_minutes = 2_000);
    // Who has belongings has a reward chest too.
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.engine.settle(game.now);

    // Izcandar may fall in any of his three forms.
    for (rewards, (arrives, falls, (dx, dy))) in [
        ("Death Priest Shargon", "Death Priest Shargon", (1, 0)),
        (
            "Izcandar the Banished",
            "Izcandar Champion of Summer",
            (-1, 0),
        ),
        (
            "Izcandar the Banished",
            "Izcandar Champion of Winter",
            (0, 1),
        ),
    ]
    .into_iter()
    .enumerate()
    {
        let boss = game.monster(arrives, dx, dy);
        assert!(game.world.borrow_mut().become_kind(boss, falls, true));
        let position = game.world.borrow().creature(boss).unwrap().position();
        let body = game.world.borrow().monster_kind(falls).unwrap().corpse;
        game.world.borrow_mut().go_on_hurting(
            boss,
            [(Element::Physical, 1_000_000), Default::default()],
            Some(game.player),
            kinetix_game::Mark::default(),
        );
        game.engine.settle(game.now);
        assert!(game.health(boss).is_none(), "{falls} did not die");
        assert!(game.types_at(position).contains(&body), "{falls}");

        game.now += 2_000;
        game.use_at(position, body, UseOn::Itself { window: 0 });
        let shown = |game: &Game| -> Vec<u16> {
            let world = game.world.borrow();
            let window = world.window(game.player, 0);
            let window = window.unwrap_or_else(|| panic!("the body of {falls} does not open"));
            let inside = world.container(window).unwrap();
            inside.items().map(|item| item.type_id()).collect()
        };
        assert_eq!(shown(&game), [REWARD_BAG], "{falls}");
        assert_eq!(game.world.borrow().rewards(game.player), rewards + 1);
        game.now += 2_000;
        let bag = Spot::Window {
            window: 0,
            index: 0,
        };
        game.use_from(bag, 0, REWARD_BAG, UseOn::Itself { window: 0 });
        assert!(shown(&game).contains(&PLATINUM), "{falls}");
        let world = game.world.borrow();
        assert!(world.item_types().decay(body).is_some(), "{falls} rots");
        drop(world);
        game.world.borrow_mut().close(game.player, 0);
        game.engine.settle(game.now);
    }
}

fn spells_of_a_sorcerer(game: &mut Game) {
    game.become_hunter(SORCERER, 100);
    let full = game.mana();
    game.world.borrow_mut().set_health(game.player, 50);
    assert!(game.say("exura"));
    assert!(game.health(game.player) > Some(50), "{:?}", game.told());
    assert_eq!(game.mana(), full - 20);
    assert!(!game.say("exura is nice"), "only talking");
    assert!(!game.say("hello"));

    // Not for this vocation: nothing is spent.
    game.told();
    assert!(game.say("exori"));
    assert_eq!(game.told(), ["Your vocation cannot use this spell."]);

    let rat = game.monster("Rat", 0, 1);
    game.world
        .borrow_mut()
        .turn(game.player, kinetix_core::Direction::South);
    assert!(game.say("exori flam"));
    assert_eq!(game.health(rat), None, "{:?}", game.events());

    // Haste comes and goes.
    let speed = |game: &Game| game.world.borrow().creature(game.player).unwrap().pace();
    let before = speed(game);
    assert!(game.say("utani hur"));
    assert!(speed(game) > before);
    game.live(60_000);
    assert_eq!(speed(game), before);
}

fn runes(game: &mut Game) {
    const SUDDEN_DEATH: u16 = 3155;
    game.become_hunter(SORCERER, 200);
    for item in [BACKPACK, SUDDEN_DEATH] {
        game.run(&format!("assert(world.players()[1]:give({item}, 1))"));
    }
    game.use_from(Spot::Body(3), 0, BACKPACK, UseOn::Itself { window: 0 });
    let dragon = game.monster("Dragon", 2, 0);
    let whole = game.health(dragon).unwrap();
    game.now += 10_000;
    game.use_from(
        Spot::Window {
            window: 0,
            index: 0,
        },
        0,
        SUDDEN_DEATH,
        UseOn::Creature(dragon),
    );
    let left = game.health(dragon).unwrap_or(0);
    let events = game.events();
    assert!(left < whole, "{events:?}");
    let wasted = GameEvent::Wasted {
        id: game.player,
        type_id: SUDDEN_DEATH,
    };
    assert!(events.contains(&wasted), "the analyser counts the rune");
    let world = &game.world;
    assert_eq!(
        world
            .borrow()
            .count_carried(game.player, SUDDEN_DEATH, None),
        0
    );
    world.borrow_mut().remove_creature(dragon);
}

fn potions(game: &mut Game) {
    const HEALTH_POTION: u16 = 266;
    const FLASK: u16 = 285;
    game.run(&format!(
        "assert(world.players()[1]:give({HEALTH_POTION}, 2))"
    ));
    game.now += 10_000;
    game.events();
    game.use_from(
        Spot::Window {
            window: 0,
            index: 0,
        },
        0,
        HEALTH_POTION,
        UseOn::Creature(game.player),
    );
    let events = game.events();
    let drank = |it: &GameEvent| matches!(it, GameEvent::Drank { .. });
    assert!(events.iter().any(drank), "{events:?}");
    let wasted = GameEvent::Wasted {
        id: game.player,
        type_id: HEALTH_POTION,
    };
    assert!(events.contains(&wasted));
    let world = game.world.borrow();
    let count = |type_id| world.count_carried(game.player, type_id, None);
    assert_eq!((count(HEALTH_POTION), count(FLASK)), (1, 1));
}

fn spells_of_a_knight(game: &mut Game) {
    const SWORD: u16 = 3264;
    game.become_hunter(KNIGHT, 100);
    game.told();
    game.say("exori");
    assert_eq!(
        game.told(),
        ["You need to equip a weapon to use this spell."]
    );
    game.run(&format!("assert(world.players()[1]:give({SWORD}, 1))"));
    let order = MoveOrder {
        from: Spot::Window {
            window: 0,
            index: 0,
        },
        stack: 0,
        type_id: SWORD,
        to: Spot::Body(6),
        count: 1,
    };
    game.world
        .borrow_mut()
        .move_item(game.player, order, game.now);
    game.engine.settle(game.now);
    // Without any skill a rat may be left with a little.
    game.change(|player| {
        for skill in &mut player.skills {
            skill.level = 60;
        }
    });
    let around = [game.monster("Rat", 1, 0), game.monster("Rat", -1, 0)];
    game.say("exori");
    for rat in around {
        assert_eq!(game.health(rat), None, "{:?}", game.told());
    }
}

/// What the scripts of Canary add to the bodies of monsters.
fn scripts_add_to_loot(game: &mut Game) {
    game.become_hunter(KNIGHT, 100);
    game.change(|player| player.stamina_minutes = 2_000);
    let boosted = {
        let mut world = game.world.borrow_mut();
        world.choose_boosted();
        let today = world.boosted().beast;
        let mut beasts = world.beasts();
        let (_, kind) = beasts.find(|(beast, _)| beast.race == today).unwrap();
        kind.key.to_string()
    };
    for (name, is_boosted) in [(&*boosted, true), ("Rat", boosted == "Rat")] {
        let monster = game.monster(name, 1, 0);
        game.told();
        let blow = [(Element::Physical, 1_000_000), Default::default()];
        game.world.borrow_mut().go_on_hurting(
            monster,
            blow,
            Some(game.player),
            kinetix_game::Mark::default(),
        );
        game.engine.settle(game.now);
        let told = game.told();
        let loot = told.iter().find(|text| text.starts_with("Loot of"));
        let loot = loot.cloned().unwrap_or_default();
        assert!(!loot.is_empty(), "{name}: {told:?}");
        assert_eq!(loot.contains("boosted loot"), is_boosted, "{loot}");
    }
}

fn monsters_fight_back(game: &mut Game) {
    let at = game.position();
    game.become_hunter(KNIGHT, 100);
    // With everything scripts ask to hear about a player.
    assert!(game.engine.login(game.player, game.now));
    let _ = game.monster("Dragon Lord", 2, 0);
    game.events();
    let whole = game.health(game.player);
    game.live(20_000);
    let events = game.events();
    assert!(game.health(game.player) < whole);
    assert!(
        events
            .iter()
            .any(|event| matches!(event, GameEvent::Missile { .. } | GameEvent::Effect { .. })),
    );
    assert_eq!(game.position(), at);
}

#[test]
#[ignore = "needs the content and the map"]
fn monsters_of_two_sides_fight_each_other() {
    let mut game = start();
    game.become_hunter(KNIGHT, 1_000);
    // Monsters leave the staff alone, but wake when it comes.
    game.change(|player| player.rank = STAFF);
    for (one, other) in [
        ("Deepling Guard", "Deathling Scout"),
        ("Usurper Knight", "Lion Knight"),
        ("Efreet", "Marid"),
    ] {
        let pair = [game.monster(one, 2, 0), game.monster(other, 2, 1)];
        let whole = pair.map(|id| game.health(id));
        // One may heal, all the more once the other is dead.
        let mut hurt = [false; 2];
        for _ in 0..120 {
            game.live(250);
            for (hurt, (id, whole)) in hurt.iter_mut().zip(pair.into_iter().zip(whole)) {
                *hurt |= game.health(id) < whole;
            }
        }
        assert_eq!(hurt, [true; 2], "{one}");
        for id in pair {
            game.world.borrow_mut().remove_creature(id);
        }
        game.events();
    }
}

/// Everything that follows `mark` between quotes, in the files of a folder.
fn quoted(folder: &str, mark: &str) -> Vec<String> {
    let mut found = Vec::new();
    let mut folders = vec![common::content().join(folder)];
    while let Some(folder) = folders.pop() {
        for entry in fs::read_dir(folder).unwrap() {
            let path = entry.unwrap().path();
            if path.is_dir() {
                folders.push(path);
            } else if path.extension().is_some_and(|it| it == "lua")
                && let Ok(text) = fs::read_to_string(&path)
            {
                let after = text.split(mark).skip(1);
                found.extend(after.filter_map(|rest| Some(rest.split_once('"')?.0.to_owned())));
            }
        }
    }
    found.sort();
    found.dedup();
    found
}

/// Script errors go to the log, which this prints.
#[test]
#[ignore = "needs the content and the map"]
fn every_monster_of_canary_fights() {
    let mut game = start();
    let names = quoted("monsters", "monster(\"");
    assert!(names.len() > 1_600);
    for name in names {
        game.become_hunter(KNIGHT, 1_000);
        println!("fighting {name}");
        let world = &game.world;
        let place = game.position();
        let near = Position::new(place.x + 1, place.y, place.z);
        let born = world.borrow_mut().create_monster(&name, near, None, true);
        assert!(born.is_some(), "{name}");
        game.live(8_000);
        let there: Vec<_> = game
            .world
            .borrow()
            .creatures_around(place, 20, 0..=15)
            .filter(|&id| id != game.player)
            .collect();
        // They die by the hand of the player, with all that scripts add.
        for &id in &there {
            let blow = [(Element::Physical, 100_000_000), Default::default()];
            game.world.borrow_mut().go_on_hurting(
                id,
                blow,
                Some(game.player),
                kinetix_game::Mark::default(),
            );
            game.engine.settle(game.now);
        }
        for id in there {
            game.world.borrow_mut().remove_creature(id);
        }
        game.engine.settle(game.now);
        assert!(game.health(game.player).is_some());
        game.place(place);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn every_spell_can_be_cast() {
    let mut game = start();
    let place = game.position();
    let spells = quoted("scripts/spells", "words = \"");
    assert!(spells.contains(&"exura".to_owned()));
    for words in spells {
        for vocation in [5, 6, 7, 8, 10] {
            println!("casting {words}");
            game.become_hunter(vocation, 1_000);
            let dragon = game.monster("Dragon", 1, 0);
            game.world
                .borrow_mut()
                .set_target(game.player, Some(dragon));
            game.say(&words);
            game.live(3_000);
            game.world.borrow_mut().remove_creature(dragon);
            game.engine.settle(game.now);
            game.place(place);
        }
    }
}

/// Every slice full.
fn full_wheel() -> kinetix_game::Points {
    let quarter = |numbers: [usize; 9]| {
        numbers
            .into_iter()
            .zip([200, 150, 150, 100, 100, 100, 75, 75, 50])
    };
    let mut points = [0; kinetix_game::SLICES];
    for quarter in [
        quarter([1, 2, 7, 3, 8, 13, 9, 14, 15]),
        quarter([6, 5, 12, 4, 11, 18, 10, 17, 16]),
        quarter([31, 25, 32, 19, 26, 33, 20, 27, 21]),
        quarter([36, 30, 35, 24, 29, 34, 23, 28, 22]),
    ] {
        for (number, most) in quarter {
            points[number - 1] = most;
        }
    }
    points
}

#[test]
#[ignore = "needs the content and the map"]
fn the_wheel_teaches_spells_of_canary() {
    const TWO_HANDED: u16 = 3265;
    const BOW: u16 = 3350;
    const FISTS: u16 = 17_828;
    let mut game = start();
    let place = game.position();
    let slot = |item: u16, slot| kinetix_core::StoredItem {
        id: 900 + u64::from(item),
        place: kinetix_core::ItemPlace::Body(slot),
        type_id: item,
        count: 1,
        attributes: None,
    };
    for (vocation, weapon, spells) in [
        (
            8,
            TWO_HANDED,
            vec![(261, "exori amp kor"), (264, "uteta res eq")],
        ),
        (
            7,
            BOW,
            vec![
                (268, "utevo grav san"),
                (258, "exevo tempo mas san"),
                (265, "uteta res sac"),
            ],
        ),
        (
            5,
            3265,
            vec![(260, "exevo max mort"), (266, "uteta res ven")],
        ),
        (
            6,
            3265,
            vec![
                (263, "exevo ulus frigo"),
                (262, "exevo ulus tera"),
                (267, "uteta res dru"),
            ],
        ),
        (
            10,
            FISTS,
            vec![(295, "exori gran mas nia"), (283, "uteta res tio")],
        ),
    ] {
        game.become_hunter(vocation, 6_000);
        game.world
            .borrow_mut()
            .equip(game.player, vec![slot(weapon, 6)]);
        let known = |game: &Game, spell| {
            let world = game.world.borrow();
            world.known_spells(game.player).contains(&spell)
        };
        for (_, words) in &spells {
            game.told();
            game.say(words);
            assert_eq!(game.told(), ["You need to learn this spell first."]);
        }
        let points = full_wheel();
        game.world
            .borrow_mut()
            .apply_wheel(game.player, &points, [None; 8]);
        game.engine.settle(game.now);
        for (spell, words) in spells {
            assert!(known(&game, spell), "{words}");
            game.place(place);
            game.world.borrow_mut().set_health(game.player, 100_000);
            game.world
                .borrow_mut()
                .turn(game.player, kinetix_core::Direction::East);
            // Some of them share a wait.
            game.now += 60_000;
            let ox = game.monster("Dragon Lord", 2, 0);
            let whole = game.health(ox).unwrap();
            game.world.borrow_mut().set_target(game.player, Some(ox));
            game.told();
            let mana = game.mana();
            game.say(words);
            assert!(game.mana() < mana, "{words}: {:?}", game.told());
            if spell == 258 {
                // The script gives it the wait of its stage in the wheel.
                assert!(waits(&game).contains(&(258, 14_000)));
            }
            game.live(3_500);
            let left = game.health(ox).unwrap_or(0);
            let world = &game.world;
            match spell {
                264..=267 | 283 => {
                    assert!(world.borrow().avatar_left(game.player) > 0);
                    game.live(15_000);
                    assert_eq!(game.world.borrow().avatar_left(game.player), 0);
                }
                268 => {}
                _ => assert!(left < whole, "{words} did nothing"),
            }
            game.world.borrow_mut().remove_creature(ox);
            game.engine.settle(game.now);
        }
        game.world
            .borrow_mut()
            .set_time(game.now + 10 * 3600 * 1000);
        game.now += 10 * 3600 * 1000;
        // Everything given back for the next one, which can be done anywhere
        // only like this.
        game.change(|player| {
            player.wheel = kinetix_game::Wheel::default();
        });
    }
}

/// The spells that began to wait, and how long.
fn waits(game: &Game) -> Vec<(u16, u32)> {
    let events = game.events();
    let waits = events.into_iter().filter_map(|event| match event {
        GameEvent::SpellWaits { spell, time, .. } => Some((spell, time)),
        _ => None,
    });
    waits.collect()
}

#[test]
#[ignore = "needs the content and the map"]
fn runes_are_made_as_the_official_client_says() {
    const BLANK: u16 = 3147;
    const BACKPACK: u16 = 2854;
    let mut game = start();
    for (vocation, words, number, rune, count) in [
        (0, "adori dis min vis", 168, 17_512, 10),
        (5, "adori gran mort", 21, 3155, 3),
        (6, "adevo grav vita", 94, 3156, 2),
        (6, "adana ani", 54, 3165, 1),
    ] {
        game.become_hunter(vocation, 200);
        let item = |id, slot, type_id| kinetix_core::StoredItem {
            id,
            place: kinetix_core::ItemPlace::Body(slot),
            type_id,
            count: 1,
            attributes: None,
        };
        let id = 900 + u64::from(number);
        let mut gear = vec![item(id, 10, BLANK)];
        if game.world.borrow().worn_handle(game.player, 3).is_none() {
            gear.push(item(899, 3, BACKPACK));
        }
        game.world.borrow_mut().equip(game.player, gear);
        let known = game.world.borrow().known_spells(game.player);
        assert!(known.contains(&number), "{words} is not in the spell list");
        game.now += 60_000;
        game.world.borrow_mut().set_time(game.now);
        game.events();
        assert!(game.say(words));
        assert_eq!(waits(&game), [(number, 2_000)], "{words}");
        let world = game.world.borrow();
        assert_eq!(world.count_carried(game.player, rune, None), count);
        assert_eq!(world.count_carried(game.player, BLANK, None), 0);
    }
    // Blank ones are bought: the official client knows no spell for them.
    assert!(!game.say("adori blank"));
    assert_eq!(
        game.world.borrow().count_carried(game.player, BLANK, None),
        0
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn some_spells_are_only_for_those_promoted() {
    let mut game = start();
    for (vocation, promoted, words) in [
        (4, 8, "utito tempo"),
        (3, 7, "utori con"),
        (2, 6, "utito dru"),
        (1, 5, "uteta flam"),
        (9, 10, "utori virtu"),
    ] {
        game.become_hunter(vocation, 200);
        game.now += 60_000;
        game.told();
        assert!(game.say(words));
        assert_eq!(game.told(), ["Your vocation cannot use this spell."]);
        game.become_hunter(promoted, 200);
        let mana = game.mana();
        assert!(game.say(words));
        assert!(game.mana() < mana, "{words}: {:?}", game.told());
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn spells_of_weapons_hurt_whoever_they_hit() {
    let mut game = start();
    // Of this server and, for the last of each, of Canary. Those of monks once
    // healed.
    for (vocation, weapon, spells) in [
        (KNIGHT, 3265, vec!["exori", "exori ico", "exori min"]),
        (7, 3277, vec!["exori con", "exori gran con"]),
        (
            10,
            17_828,
            vec!["exori pug", "exori infir nia", "exori nia", "exori mas pug"],
        ),
    ] {
        game.become_hunter(vocation, 200);
        // With less, armor stops most blows of a monk.
        game.change(|player| {
            for skill in &mut player.skills {
                skill.level = 120;
            }
        });
        let worn = game.world.borrow().worn_handle(game.player, 6);
        if let Some(worn) = worn {
            game.world.borrow_mut().remove_item(worn, None).unwrap();
        }
        let item = kinetix_core::StoredItem {
            id: 900 + u64::from(vocation),
            place: kinetix_core::ItemPlace::Body(6),
            type_id: weapon,
            count: 1,
            attributes: None,
        };
        game.world.borrow_mut().equip(game.player, vec![item]);
        for words in spells {
            let demon = game.monster("Demon", 1, 0);
            let whole = game.health(demon).unwrap();
            {
                let mut world = game.world.borrow_mut();
                world.turn(game.player, kinetix_core::Direction::East);
                world.set_target(game.player, Some(demon));
            }
            assert!(game.say(words));
            assert!(
                game.health(demon).unwrap() < whole,
                "{words}: {:?}",
                game.told()
            );
            game.world.borrow_mut().remove_creature(demon);
            game.engine.settle(game.now);
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn a_scroll_of_canary_gives_points_once() {
    const SCROLL: u16 = 43_947;
    let mut game = start();
    game.become_hunter(KNIGHT, 100);
    for item in [BACKPACK, SCROLL, SCROLL] {
        game.run(&format!("assert(world.players()[1]:give({item}, 1))"));
    }
    game.use_from(Spot::Body(3), 0, BACKPACK, UseOn::Itself { window: 0 });
    let from = Spot::Window {
        window: 0,
        index: 0,
    };
    for _ in 0..2 {
        game.now += 5_000;
        game.world.borrow_mut().set_time(game.now);
        game.use_from(from, 0, SCROLL, UseOn::Itself { window: 1 });
    }
    let world = game.world.borrow();
    assert_eq!(world.wheel_points(game.player), (50, 5));
    assert_eq!(world.count_carried(game.player, SCROLL, None), 1);
}

/// Someone else, called Friend, one step to the west.
fn friend(game: &mut Game) -> CreatureId {
    let mut player = Player::default();
    player.character = 8;
    player.rank = 1;
    player.level = 100;
    let at = game.position();
    let mut creature = Creature::new("Friend", Position::new(at.x - 1, at.y, at.z), 1_000);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = game.world.borrow_mut().add_creature(creature);
    game.world.borrow_mut().equip(id, Vec::new());
    assert!(game.engine.login(id, game.now));
    game.wait(3_000);
    game.events();
    id
}

#[test]
#[ignore = "needs the content and the map"]
fn a_base_power_is_what_the_client_says() {
    const CASTS: u32 = 80;
    const SHIELDING: usize = 5;
    let mut game = start();
    // With magic level 19 a spell does its base power, over the 40 of level 200.
    // The machine has nothing against energy and fire, and is two steps ahead.
    for (vocation, words, power, heals) in [
        (SORCERER, "exevo gran vis lux", 155, false),
        (SORCERER, "exevo vis hur", 150, false),
        (SORCERER, "exevo gran mas flam", 250, false),
        (SORCERER, "exevo gran mas vis", 200, false),
        (SORCERER, "exori gran vis", 125, false),
        (SORCERER, "exura gran", 120, true),
        // Shielding helps a knight: 100 of it is like 20 magic levels.
        (KNIGHT, "exura ico", 70 * 45 / 25, true),
    ] {
        game.become_hunter(vocation, 200);
        game.change(|player| player.skills[SHIELDING].level = 100);
        let foe = (!heals).then(|| game.monster("Training Machine", 0, -2));
        game.world
            .borrow_mut()
            .turn(game.player, kinetix_core::Direction::North);
        let mut total = 0;
        for _ in 0..CASTS {
            game.now += 60_000;
            // The mana it spends would raise it.
            game.change(|player| player.magic.level = 19);
            {
                let mut world = game.world.borrow_mut();
                world.set_time(game.now);
                world.give_mana(game.player, 100_000, None);
                world.set_health(game.player, 100);
                if let Some(foe) = foe {
                    world.set_health(foe, 100_000);
                    world.set_target(game.player, Some(foe));
                }
            }
            let whole = foe.and_then(|foe| game.health(foe)).unwrap_or(0);
            assert!(game.say(words));
            total += match foe {
                Some(foe) => whole - game.health(foe).unwrap(),
                None => game.health(game.player).unwrap() - 100,
            };
        }
        let average = total / CASTS;
        let wanted = power + 40;
        assert!(
            average.abs_diff(wanted) * 10 <= wanted,
            "{words}: {average}, not {wanted}"
        );
        if let Some(foe) = foe {
            game.world.borrow_mut().remove_creature(foe);
            game.engine.settle(game.now);
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn spells_go_where_the_player_points() {
    const ENERGY_WAVE: &str = "exevo vis hur";
    const DEATH_ECHO: &str = "exevo mort ora";
    let mut game = start();
    game.become_hunter(SORCERER, 300);
    let here = game.position();
    let place = |x: i32, y: i32| {
        SpellAim::Place(Position::new(
            here.x.checked_add_signed(x.try_into().unwrap()).unwrap(),
            here.y.checked_add_signed(y.try_into().unwrap()).unwrap(),
            here.z,
        ))
    };
    // North, east, south and west of the player, which looks to the north.
    let all = [(0, -2), (2, 0), (0, 2), (-2, 0)].map(|(x, y)| game.monster("Dragon Lord", x, y));
    game.world
        .borrow_mut()
        .turn(game.player, kinetix_core::Direction::North);
    let (north, east) = ([true, false, false, false], [false, true, false, false]);
    let (south, west) = ([false, false, true, false], [false, false, false, true]);
    for (aim, hit) in [
        (SpellAim::Unsaid, north),
        (place(5, 1), east),
        (place(1, 5), south),
        (place(-3, 0), west),
        (place(0, -1), north),
        // On a diagonal it is always one of the sides.
        (place(3, -3), east),
        (place(-3, 3), west),
        // On itself, or without a target, it goes ahead.
        (place(0, 0), north),
        (SpellAim::Target, north),
    ] {
        assert_eq!(game.aim(ENERGY_WAVE, aim, &all), hit, "{aim:?}");
    }
    game.world.borrow_mut().attack(game.player, Some(all[2]));
    assert_eq!(game.aim(ENERGY_WAVE, SpellAim::Target, &all), south);
    assert_eq!(game.aim(ENERGY_WAVE, SpellAim::Unsaid, &all), north);
    let world = game.world.borrow();
    let looks = world.creature(game.player).unwrap().direction();
    assert_eq!(looks, kinetix_core::Direction::North, "it does not turn");
    drop(world);
    // Those that fall on a place.
    assert_eq!(game.aim(DEATH_ECHO, place(4, 0), &all), east);
    assert!(game.aim(DEATH_ECHO, SpellAim::Target, &all)[2]);
    assert_eq!(game.aim(DEATH_ECHO, SpellAim::Itself, &all), [true; 4]);
    // Too far: nothing happens and nothing is spent.
    game.told();
    assert_eq!(game.aim(DEATH_ECHO, place(9, 0), &all), [false; 4]);
    assert!(!game.told().is_empty());
    // The one for beginners has no aim in the official client.
    game.become_hunter(0, 8);
    let rats = [(0, -1), (1, 0)].map(|(x, y)| game.monster("Rat", x, y));
    let hit = game.aim("exevo dis flam hur", place(3, 0), &rats);
    assert_eq!(hit, [true, false]);
}

#[test]
#[ignore = "needs the content and the map"]
fn spells_help_who_they_name_and_the_party() {
    const DRUID: u8 = 6;
    let mut game = start();
    game.become_hunter(DRUID, 100);
    let other = friend(&mut game);
    game.world.borrow_mut().set_health(other, 100);

    let full = game.mana();
    assert!(game.say("exura sio \"Friend\""));
    let healed = game.health(other).unwrap();
    assert!(healed > 100, "{:?}", game.told());
    assert_eq!(game.mana(), full - 120);
    // Nobody has this name: nothing is spent.
    let before = game.mana();
    assert!(game.say("exura sio \"Nobody at all\""));
    assert_eq!(game.mana(), before);

    // Alone there is no party to help.
    game.told();
    assert!(game.say("utura mas sio"));
    assert_eq!(game.told(), ["No party members in range."]);
    assert_eq!(game.mana(), before);
    {
        let mut world = game.world.borrow_mut();
        world.invite(game.player, other);
        world.join_party(other, game.player);
    }
    // Three to a side and one ahead is the farthest it reaches; two is not.
    let me = game.position();
    let stand = |game: &Game, x, y| {
        let to = Position::new(me.x - x, me.y + y, me.z);
        game.world.borrow_mut().teleport(other, to).unwrap();
        assert_eq!(game.world.borrow().creature(other).unwrap().position(), to);
    };
    stand(&game, 3, 2);
    game.told();
    game.wait(3_000);
    let before = game.mana();
    assert!(game.say("utura mas sio"));
    let told = game.told();
    assert_eq!(
        told.last().map(String::as_str),
        Some("No party members in range.")
    );
    assert_eq!(game.mana(), before);
    stand(&game, 3, 1);
    // Who is hungry gets nothing from it, and costs nothing.
    game.world.borrow_mut().feed(game.player, 600);
    assert_eq!(game.world.borrow().food_left(other), 0);
    game.world.borrow_mut().set_health(other, 100);
    let before = game.mana();
    assert!(game.say("utura mas sio"));
    assert!(game.mana() >= before - 120, "{:?}", game.told());
    assert!(game.mana() < before - 100, "{:?}", game.told());
    game.live(10_000);
    assert_eq!(game.health(other), Some(100));
    // For two: nine tenths of 120 times two.
    game.world.borrow_mut().feed(other, 600);
    let before = game.mana();
    assert!(game.say("utura mas sio"));
    assert_eq!(game.mana(), before - 216, "{:?}", game.told());
    game.world.borrow_mut().set_health(other, 100);
    game.live(10_000);
    assert!(game.health(other) >= Some(180), "{:?}", game.health(other));
}

#[test]
#[ignore = "needs the content and the map"]
fn walls_of_runes_stand_for_a_while() {
    const RUNES: [(u16, u16, (u64, u64)); 2] = [
        (3180, 2128, (15_000, 25_000)),
        (3156, 2130, (29_000, 61_000)),
    ];
    let mut game = start();
    game.become_hunter(6, 200);
    let me = game.position();
    let at = Position::new(me.x + 2, me.y, me.z);
    let beside = Position::new(me.x + 3, me.y, me.z);
    for (rune, wall, lasts) in RUNES {
        game.lay(rune, 2, me);
        game.now += 10_000;
        game.world.borrow_mut().set_time(game.now);
        game.work(rune, at);
        assert!(game.types_at(at).contains(&wall), "{:?}", game.told());
        assert!(!game.types_at(beside).contains(&wall), "only one tile");
        assert!(game.types_at(me).contains(&rune), "one of two is left");
        assert!(
            game.world.borrow().traits(at).blocks(),
            "nobody walks through it"
        );
        game.events();
        // Not on top of another, and the rune is kept.
        game.now += 5_000;
        game.world.borrow_mut().set_time(game.now);
        game.work(rune, at);
        assert!(
            game.types_at(me).contains(&rune),
            "{:?} {:?}",
            game.types_at(at),
            game.events()
        );
        // Nine seconds passed until here, with those of each use.
        game.live(lasts.0 - 10_000);
        assert!(
            game.types_at(at).contains(&wall),
            "{wall} stays for a while"
        );
        game.live(lasts.1);
        assert!(!game.types_at(at).contains(&wall), "it goes away");
    }
}
