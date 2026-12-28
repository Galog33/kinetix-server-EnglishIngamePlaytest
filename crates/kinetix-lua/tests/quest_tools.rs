// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What quests want of tools, on the real map, which needs the content:
//!
//! `cargo test --release -p kinetix-lua --test quest_tools -- --ignored`
#![allow(clippy::unwrap_used, clippy::panic)]

mod common;

use common::Game;
use kinetix_core::{Data, Position, Spot};
use kinetix_game::{GameEvent, UseOn};

const PICK: u16 = 3456;
const SHOVEL: u16 = 3457;
const CROWBAR: u16 = 3304;
const KNIFE: u16 = 3469;
const SPOON: u16 = 3468;
const SCYTHE: u16 = 3453;
const ROPE: u16 = 3003;
const STABBER: u16 = 9594;

fn at(x: u16, y: u16, z: u8) -> Position {
    Position::new(x, y, z)
}

impl Game {
    fn set(&self, quest: &str, value: u32) {
        self.run(&format!("world.players()[1]:set_quest('{quest}', {value})"));
    }

    /// Fails if a quest is not that far.
    #[track_caller]
    fn is_at(&self, quest: &str, value: u32) {
        let source = format!(
            "local is = world.players()[1]:quest('{quest}') \
             assert(is == {value}, '{quest} is ' .. is)"
        );
        self.engine.run("test", &source).unwrap();
    }

    /// Goes beside a place and uses a tool on something there.
    fn dig(&mut self, tool: u16, on: Position, type_id: u16) {
        self.stand_beside(on);
        self.work_on(tool, on, type_id);
    }

    fn has(&self, on: Position, type_id: u16) -> bool {
        self.types_at(on).contains(&type_id)
    }

    /// Whether something was said over a head or a place.
    fn heard(&self, words: &str) -> bool {
        self.events()
            .iter()
            .any(|event| matches!(event, GameEvent::Said { text, .. } if text.contains(words)))
    }

    fn alive(&self, name: &str, near: Position) -> usize {
        let world = self.world.borrow();
        let mut found = 0;
        for x in near.x - 8..=near.x + 8 {
            for y in near.y - 8..=near.y + 8 {
                let here = world.creatures_at(Position::new(x, y, near.z));
                found += here
                    .filter(|&id| world.creature(id).unwrap().name.eq_ignore_ascii_case(name))
                    .count();
            }
        }
        found
    }

    /// Makes the player forget when it may do something again.
    fn rested(&self, name: &str) {
        self.run(&format!(
            "world.players()[1]:set_data('quests.{name}', nil)"
        ));
    }
}

fn start() -> Game {
    let (game, report) = Game::on_the_real_map();
    let ours = |text: &&String| {
        ["tools", "quests", "rookie_guard"]
            .iter()
            .any(|part| text.contains(part))
    };
    assert_eq!(report.waiting.iter().find(ours), None);
    assert_eq!(report.broken.iter().find(ours), None);
    game.run("assert(world.players()[1]:give(2854))");
    game.draw(50);
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn picks_do_what_quests_want() {
    let mut game = start();

    // The Ice Islands: three cracks, each only once, even after they close.
    let ice = "U8_0.TheIceIslands.";
    let cracks = [
        at(32_399, 31_051, 7),
        at(32_394, 31_062, 7),
        at(32_393, 31_072, 7),
    ];
    game.dig(PICK, cracks[0], 7185);
    assert!(game.has(cracks[0], 7185), "nobody asked for it yet");
    game.set(&format!("{ice}Questline"), 3);
    game.set(&format!("{ice}Mission02"), 1);
    game.dig(PICK, cracks[0], 7185);
    assert!(game.has(cracks[0], 7186));
    assert_eq!(game.alive("Chakoya Tribewarden", cracks[0]), 0);
    assert_eq!(game.alive("Chakoya Windcaller", cracks[0]), 2);
    game.work_on(PICK, cracks[0], 7186);
    game.is_at(&format!("{ice}PickAmount"), 1);
    game.live(301_000);
    game.dig(PICK, cracks[0], 7185);
    assert!(game.has(cracks[0], 7185));
    game.is_at(&format!("{ice}PickAmount"), 1);
    game.dig(PICK, cracks[1], 7185);
    game.is_at(&format!("{ice}Questline"), 3);
    game.dig(9598, cracks[2], 7185);
    game.is_at(&format!("{ice}Questline"), 4);
    game.is_at(&format!("{ice}Mission02"), 4);

    // The museum: any crystal, one at a time.
    game.dig(PICK, at(33_299, 32_084, 9), 15_846);
    assert!(game.heard("You have found a"));
    game.dig(PICK, at(33_315, 32_106, 9), 15_846);
    assert!(game.heard("weary"));
    let balls = game.carried(27_867) + game.carried(27_868) + game.carried(27_869);
    assert_eq!(balls, 1);

    // The table of The Dream Courts, for a knife too.
    let table = at(32_005, 32_002, 14);
    let top = *game.types_at(table).last().unwrap();
    game.dig(KNIFE, table, top);
    game.dig(PICK, table, top);
    assert_eq!((game.carried(29_992), game.carried(953)), (1, 4));

    // The beams of The Rookie Guard.
    let guard = "U9_1.TheRookieGuard.";
    game.set(&format!("{guard}Mission09"), 2);
    let beams = [
        at(32_067, 32_143, 10),
        at(32_060, 32_140, 10),
        at(32_065, 32_134, 10),
        at(32_070, 32_132, 10),
        at(32_076, 32_129, 10),
    ];
    game.dig(PICK, beams[0], 1600);
    game.dig(PICK, beams[0], 1600);
    game.is_at(&format!("{guard}Mission09"), 3);
    for beam in &beams[1..] {
        game.dig(PICK, *beam, 1600);
    }
    game.is_at(&format!("{guard}Mission09"), 7);
    game.is_at(&format!("{guard}TunnelPillars"), 31);

    // Dawnport.
    game.dig(PICK, at(32_099, 31_930, 7), 6298);
    assert_eq!(game.position(), at(32_099, 31_930, 8));

    // Sea of Light: a chance.
    let light = "U8_54.SeaOfLight.Questline";
    game.set(light, 4);
    game.dig(PICK, at(33_031, 31_758, 8), 7806);
    game.is_at(light, 4);
    game.draw(30);
    game.dig(PICK, at(33_031, 31_758, 8), 7806);
    game.is_at(light, 5);
    assert_eq!(game.carried(9697), 1);

    // Jack's masterpiece.
    let statue = at(33_277, 31_754, 7);
    game.set("U8_7.JackFutureQuest.QuestLine", 7);
    game.set("U8_7.JackFutureQuest.Statue", 1);
    game.dig(PICK, statue, 2071);
    game.is_at("U8_7.JackFutureQuest.QuestLine", 8);
    assert!(game.has(statue, 2066));
    game.live(121_000);
    assert!(game.has(statue, 2071));
    assert_eq!(game.carried(10_426), 1);

    // The Pits of Inferno.
    let stone = at(32_808, 32_334, 11);
    assert!(game.has(at(32_810, 32_334, 11), 21_477));
    game.dig(PICK, stone, 1791);
    assert!(game.has(stone, 3141));
    for (x, y) in [
        (32_814, 32_333),
        (32_807, 32_335),
        (32_805, 32_339),
        (32_810, 32_339),
    ] {
        assert!(game.has(at(x, y, 11), 5815), "{x} {y}");
    }

    // Wrath of the Emperor.
    game.dig(PICK, at(33_255, 31_057, 10), 11_340);
    assert_eq!(game.carried(11_339), 1);
}

#[test]
#[ignore = "needs the content and the map"]
fn picks_break_what_is_in_the_way() {
    let mut game = start();
    // Naginata: six times, and each hurts.
    let rock = at(32_356, 32_074, 10);
    let health = |game: &Game| game.world.borrow().creature(game.player).unwrap().health();
    for _ in 0..6 {
        assert!(game.has(rock, 1791));
        let mut world = game.world.borrow_mut();
        world.set_health(game.player, 100);
        drop(world);
        game.dig(PICK, rock, 1791);
        assert!((60..70).contains(&health(&game)), "{}", health(&game));
    }
    assert!(!game.has(rock, 1791));

    // Beregar: the way in, and rubble that holds the tunnel.
    let beregar = "U8_4.TheHiddenCityOfBeregar.";
    let crack = at(32_566, 31_338, 9);
    game.dig(PICK, crack, 6298);
    assert_eq!(game.position().z, 9);
    game.set(&format!("{beregar}WayToBeregar"), 1);
    game.dig(PICK, crack, 6298);
    assert_eq!(game.position(), at(32_566, 31_338, 10));
    let rubble = at(32_619, 31_514, 9);
    game.dig(PICK, rubble, 5709);
    assert!(game.has(rubble, 5709), "it holds the tunnel up");
    game.lay(1272, 1, at(32_617, 31_513, 9));
    game.lay(1624, 1, at(32_617, 31_514, 9));
    game.dig(PICK, rubble, 5709);
    assert!(!game.has(rubble, 5709));

    // A pick is no way to the palace of the Asuras.
    game.dig(PICK, at(32_607, 31_501, 13), 7739);
    assert_eq!(game.position().z, 13);

    // Pythius: steam cools the lava and shows a portal.
    let steam = at(32_551, 31_379, 15);
    game.dig(PICK, steam, 8425);
    assert!(game.has(steam, 8425), "it asks for level 100");
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().level = 100;
    }
    game.dig(PICK, steam, 8425);
    assert_eq!(game.types_at(steam), [5815]);
    assert!(game.has(at(32_551, 31_376, 15), 1949));

    // Roshamuul: gravel or trouble, and the stone comes back.
    let stone = at(33_509, 32_515, 6);
    game.draw(51);
    game.dig(PICK, stone, 20_135);
    assert!(game.has(stone, 20_133));
    game.live(61_000);
    game.draw(50);
    game.dig(PICK, stone, 20_135);
    assert!(game.has(stone, 20_134));
    assert_eq!(game.alive("Frazzlemaw", stone), 1);

    // Grimvale.
    game.draw(41);
    let vein = {
        let world = game.world.borrow();
        let mut found = None;
        for x in 33_300..33_500 {
            for y in 31_600..31_800 {
                for z in 8..14 {
                    let here = at(x, y, z);
                    if world
                        .stack(here)
                        .into_iter()
                        .flatten()
                        .any(|it| it.type_id() == 22_075)
                    {
                        found = found.or(Some(here));
                    }
                }
            }
        }
        found
    };
    // The veins are not on every version of the map.
    let vein = vein.unwrap_or_else(|| {
        let here = at(32_369, 32_240, 7);
        game.lay(22_075, 1, here);
        here
    });
    game.told();
    game.dig(PICK, vein, 22_075);
    assert!(game.told().iter().any(|text| text.contains("thorough")));
    game.dig(PICK, vein, 22_075);
    assert!(game.told().iter().any(|text| text.contains("exhausted")));
    game.rested("grimvale.silver_at");
    game.draw(40);
    game.dig(PICK, vein, 22_075);
    assert_eq!(game.carried(22_058), 1);
    assert!(game.has(vein, 4464));
}

#[test]
#[ignore = "needs the content and the map"]
fn shovels_do_what_quests_want() {
    let mut game = start();

    // Dawnport: the third time finds the amulet.
    let beach = at(32_099, 31_933, 7);
    let amulet = "U10_55.Dawnport.TheLostAmulet";
    game.set(amulet, 1);
    for _ in 0..3 {
        game.is_at(amulet, 1);
        game.dig(SHOVEL, beach, 19_401);
    }
    game.is_at(amulet, 2);
    assert_eq!((game.carried(21_379), game.carried(3492)), (1, 10));

    // The Gravedigger of Drefia.
    let digger = "U10_10.TheGravediggerOfDrefia.";
    let tears = [
        at(33_064, 32_435, 10),
        at(33_061, 32_428, 10),
        at(33_065, 32_423, 10),
    ];
    game.dig(SHOVEL, tears[0], 19_099);
    assert_eq!(game.carried(19_084), 0);
    game.set(&format!("{digger}Mission14"), 1);
    for tear in [tears[0], tears[0], tears[1], tears[2]] {
        game.dig(SHOVEL, tear, 19_099);
    }
    assert_eq!(game.carried(19_084), 3);
    for (step, grave) in [
        ("49", at(32_990, 32_452, 10)),
        ("71", at(33_101, 32_428, 11)),
    ] {
        game.set(&format!("{digger}Mission{step}"), 1);
        game.dig(SHOVEL, grave, 19_099);
        game.dig(SHOVEL, grave, 19_099);
    }
    game.is_at(&format!("{digger}Mission50"), 1);
    game.is_at(&format!("{digger}Mission71"), 2);
    assert_eq!([game.carried(18_933), game.carried(19_146)], [1, 1]);

    // Ferumbras' Ascension: once.
    let tomb = at(33_388, 32_358, 11);
    game.dig(SHOVEL, tomb, 22_872);
    game.dig(9594, tomb, 22_872);
    assert_eq!(game.carried(22_170), 1);

    // Wrath of the Emperor.
    game.dig(SHOVEL, at(33_222, 31_100, 7), 1822);
    assert_eq!(game.position(), at(33_223, 31_100, 8));
    game.dig(SHOVEL, at(33_250, 31_066, 10), 351);
    assert_eq!(game.carried(11_341), 1);

    // Into the Bone Pit: one body at a time, for a minute.
    let pit = at(32_408, 32_107, 10);
    game.set("U8_1.TibiaTales.IntoTheBonePit", 1);
    game.dig(SHOVEL, pit, 103);
    game.dig(SHOVEL, pit, 103);
    let bodies = |game: &Game| game.types_at(pit).iter().filter(|&&id| id == 3133).count();
    assert_eq!(bodies(&game), 1);
    game.live(61_000);
    assert_eq!(bodies(&game), 0);

    // A swamp, once a week.
    let swamp = at(33_031, 32_106, 8);
    game.dig(SHOVEL, swamp, 8716);
    game.dig(SHOVEL, swamp, 8716);
    assert_eq!(game.carried(3028), 1);

    // The coal of Beregar: only from its wagon to its crucible.
    let (pile, loading, unloading) = (
        at(32_718, 31_490, 11),
        at(32_717, 31_492, 11),
        at(32_699, 31_492, 11),
    );
    let crucible = at(32_699, 31_494, 11);
    game.dig(SHOVEL, pile, 7921);
    assert!(!game.has(loading, 7921), "there is no wagon");
    game.lay(7131, 1, loading);
    game.dig(SHOVEL, pile, 7921);
    game.dig(SHOVEL, pile, 7921);
    assert_eq!(
        game.types_at(loading)
            .iter()
            .filter(|&&id| id == 7921)
            .count(),
        1
    );
    game.lay(7921, 1, unloading);
    if !game.has(crucible, 7814) {
        game.dig(SHOVEL, unloading, 7921);
        assert!(game.has(unloading, 7921), "the crucible is not empty");
        game.lay(7814, 1, crucible);
    }
    game.dig(SHOVEL, at(33_285, 31_989, 5), 7921);
    assert!(game.has(unloading, 7921), "that coal is far away");
    game.dig(SHOVEL, unloading, 7921);
    assert!(!game.has(unloading, 7921));

    // Treasure Island: a map for each hole. This map has none of its sand.
    let sand = at(32_369, 32_240, 7);
    game.lay(5730, 1, sand);
    game.dig(SHOVEL, sand, 5730);
    assert!(game.has(sand, 5730), "there is no map");
    game.run("assert(world.players()[1]:give(5090))");
    game.dig(SHOVEL, sand, 5730);
    assert!(game.has(sand, 5731));
    assert_eq!(game.carried(5090), 0);
    game.live(21_000);
    assert!(game.has(sand, 5730));

    // The first hole and the first rope.
    let hole = at(32_070, 32_266, 7);
    game.told();
    game.dig(SHOVEL, hole, 7749);
    assert!(
        game.told()
            .iter()
            .any(|text| text.contains("You dug a hole!"))
    );
    assert!(game.has(hole, 594));
    game.is_at("U8_2.TheBeginningQuest.TutorialHintsStorage", 19);
    game.live(31_000);
    assert!(game.has(hole, 7749));
    game.dig(ROPE, at(32_070, 32_266, 8), 7762);
    assert!(
        game.told()
            .iter()
            .any(|text| text.contains("Congratulations"))
    );
    assert_eq!(game.position().z, 7);
}

#[test]
#[ignore = "needs the content and the map"]
fn crowbars_do_what_quests_want() {
    let mut game = start();

    // Yalahar: nothing before Palimuth asks, and each spot once.
    let yalahar = "U8_4.InServiceOfYalahar.";
    let spots = [
        (at(32_823, 31_161, 8), 8435),
        (at(32_842, 31_250, 8), 8615),
        (at(32_795, 31_152, 8), 5025),
        (at(32_796, 31_191, 8), 8431),
    ];
    game.dig(CROWBAR, spots[0].0, spots[0].1);
    game.is_at(&format!("{yalahar}SewerPipe01"), 0);
    game.set(&format!("{yalahar}Mission01"), 1);
    let look = |game: &Game| {
        let world = game.world.borrow();
        world.creature(game.player).unwrap().shown_outfit().look
    };
    let own = look(&game);
    for (index, &(spot, type_id)) in spots.iter().enumerate() {
        game.dig(CROWBAR, spot, type_id);
        game.dig(9598, spot, type_id);
        game.is_at(&format!("{yalahar}SewerPipe0{}", index + 1), 1);
        if index == 0 {
            assert_ne!(look(&game), own, "a skeleton for a while");
            game.live(4_000);
            assert_eq!(look(&game), own);
        }
    }
    game.is_at(&format!("{yalahar}Mission01"), 5);
    assert!(game.alive("Rat", spots[1].0) > 0);

    // A jammed mailbox.
    let post = "U7_24.ThePostmanMissions.Mission02";
    game.set(post, 1);
    game.dig(CROWBAR, at(32_013, 31_562, 4), 3501);
    game.is_at(post, 2);

    // Three casks of the lizards, each in a cell that one reaches from its
    // gate.
    let casks = "U7_6.TheApeCity.Casks";
    let cask = |number: u16| at(32_862, 32_495 + 2 * number, 9);
    for number in 0..4 {
        game.place(at(32_861, cask(number).y, 9));
        game.work_on(CROWBAR, cask(number), 4848);
    }
    game.is_at(casks, 3);
    assert!(game.has(cask(0), 3134));
    assert!(game.has(cask(3), 4848));
    game.live(181_000);
    assert!(game.has(cask(0), 4848));

    // Secret Service: only dressed as an amazon.
    let beer = at(32_205, 31_153, 8);
    let service = "U8_1.SecretService.TBIMission06";
    game.set(service, 1);
    game.dig(CROWBAR, beer, 2525);
    game.is_at(service, 1);
    game.run("world.players()[1]:disguise('Amazon', 60)");
    game.dig(CROWBAR, beer, 2525);
    game.is_at(service, 2);
    assert_eq!(game.alive("Barbarian Skullhunter", beer), 2);
}

#[test]
#[ignore = "needs the content and the map"]
fn knives_spoons_and_scythes_do_what_quests_want() {
    let mut game = start();
    let hour = |game: &Game, hour: u8| {
        game.run(&format!("world.clock = function() return {hour}, 0 end"));
    };
    let ice = "U8_0.TheIceIslands.";
    let fool = "U8_1.WhatAFoolishQuest.";
    let hole = at(32_800, 32_137, 7);

    // Medicine for the dogs: the time of the day and some rest matter.
    game.set(&format!("{ice}Questline"), 21);
    let parts = [
        (SPOON, at(32_728, 32_778, 7), 3920, 7251, 12),
        (STABBER, hole, 390, 7247, 12),
        (KNIFE, at(32_084, 31_121, 0), 7261, 7248, 20),
        (KNIFE, at(33_056, 32_746, 7), 3647, 7245, 20),
        (
            KNIFE,
            game.reachable(3753, at(32_979, 32_653, 3), 150),
            3753,
            7249,
            12,
        ),
    ];
    for (tool, place, type_id, gives, right) in parts {
        if [7261, 3753].contains(&type_id) {
            hour(&game, if right == 12 { 20 } else { 12 });
            game.dig(tool, place, type_id);
            assert_eq!(game.carried(gives), 0, "{type_id} at the wrong time");
        }
        hour(&game, right);
        game.dig(tool, place, type_id);
        assert_eq!(game.carried(gives), 1, "{type_id}");
        game.told();
        game.rested("ice_islands.gather_at");
        game.live(61_000);
        game.dig(tool, place, type_id);
        assert_eq!(game.carried(gives), 1, "{type_id} only once");
    }
    game.set(&format!("{ice}SporesMushroom"), 0);
    game.run("world.players()[1]:set_data('quests.ice_islands.gather_at', time() + 60)");
    game.dig(SPOON, at(32_728, 32_778, 7), 3920);
    assert!(
        game.told()
            .iter()
            .any(|text| text.contains("try again later"))
    );

    // Exploding cigars.
    game.set(&format!("{fool}Questline"), 21);
    game.dig(SPOON, hole, 390);
    game.dig(SPOON, hole, 390);
    assert_eq!(game.carried(124), 1);
    game.set(&format!("{fool}Questline"), 22);
    let leaves = game.reachable(3744, at(32_992, 32_648, 3), 150);
    game.dig(KNIFE, leaves, 3744);
    assert_eq!(game.carried(3129), 1);

    // The beard.
    let bed = at(32_659, 31_852, 13);
    game.dig(KNIFE, bed, 114);
    assert_eq!(game.carried(113), 0);
    game.set(&format!("{fool}Questline"), 11);
    game.dig(KNIFE, bed, 114);
    game.dig(KNIFE, bed, 114);
    assert_eq!(game.carried(113), 1);
    assert_eq!(game.alive("Dwarf Guard", bed), 1);

    // Flowers: the right one costs a knife, but no tool of agents.
    game.dig(KNIFE, at(32_348, 32_359, 7), 3656);
    assert_eq!(game.carried(102), 0);
    let thick = at(32_349, 32_361, 7);
    game.dig(KNIFE, thick, 3656);
    assert!(!game.has(game.position(), KNIFE));
    game.dig(STABBER, thick, 3656);
    assert!(game.has(game.position(), STABBER));
    assert_eq!(game.carried(102), 2);

    // The way to the Secret Library.
    let monument = at(32_177, 31_925, 7);
    game.dig(SCYTHE, monument, 2028);
    assert_eq!(game.position().z, 7);
    game.set("U11_80.TheSecretLibrary.LibraryPermission", 7);
    game.dig(9596, monument, 2028);
    assert_eq!(game.position(), at(32_515, 32_535, 12));

    // A squelcher and the chest of Telas.
    let chest = at(33_276, 31_797, 6);
    game.dig(7452, chest, 19_068);
    assert!(!game.has(game.position(), 7452));
    assert_eq!(game.carried(16_251), 0);
    game.draw(10);
    game.dig(7452, chest, 19_068);
    assert_eq!(game.carried(16_251), 1);
}

/// The quest log and the older scripts see the same progress.
#[test]
#[ignore = "needs the content and the map"]
fn progress_is_the_same_for_every_script() {
    let game = start();
    game.set("U8_4.InServiceOfYalahar.Mission01", 3);
    // The number is that of `storages.lua`.
    let key = "storage.41952";
    let world = game.world.borrow();
    let known = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!(known.data.get(key), Some(&Data::Whole(3)));
    drop(world);
    let wrong = game
        .engine
        .run("test", "world.players()[1]:quest('U8_4.Nothing')");
    assert!(wrong.unwrap_err().to_string().contains("there is no quest"));
}

#[test]
#[ignore = "needs the content and the map"]
fn spider_eggs_crack_when_used() {
    let mut game = start();
    let itself = UseOn::Itself { window: 0 };
    let cult = "U8_1.TibiaTales.AgainstTheSpiderCult";
    let lair = at(33_181, 31_869, 12);
    let eggs = [
        at(33_173, 31_869, 12),
        at(33_178, 31_862, 12),
        at(33_178, 31_873, 12),
        at(33_188, 31_868, 12),
    ];
    let crack = |game: &mut Game, egg: Position| {
        // The webs hide them from who comes on foot.
        game.place(egg);
        game.use_at(egg, 233, itself);
        assert!(game.has(egg, 234));
    };
    crack(&mut game, eggs[0]);
    game.is_at(cult, 0);
    assert_eq!(game.alive("Giant Spider", lair), 1);
    game.live(181_000);
    assert!(game.has(eggs[0], 233));

    game.set(cult, 1);
    crack(&mut game, eggs[0]);
    game.is_at(cult, 2);
    game.live(181_000);
    crack(&mut game, eggs[0]);
    game.is_at(cult, 2);
    for (egg, done) in [(eggs[1], 3), (eggs[2], 4), (eggs[3], 5)] {
        crack(&mut game, egg);
        game.is_at(cult, done);
    }

    // Weapons do nothing to them, and others may be empty.
    let egg = game.reachable(181, at(33_190, 31_395, 8), 40);
    game.dig(3264, egg, 181);
    assert!(game.has(egg, 181));
    game.draw(373);
    let before = game.alive("Spider", egg);
    game.use_at(egg, 181, itself);
    assert!(game.has(egg, 211));
    assert_eq!(game.alive("Spider", egg), before);
    game.live(181_000);
    assert!(game.has(egg, 181));
    game.draw(1);
    game.use_at(egg, 181, itself);
    assert_eq!(game.alive("Tarantula", egg), 1);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_scimitar_and_water_open_the_cave_of_the_nomads() {
    let mut game = start();
    let (crack, gate) = (at(33_205, 32_537, 6), at(33_206, 32_536, 6));
    let (front, floor) = (at(33_206, 32_537, 6), at(33_207, 32_537, 6));
    let place = |game: &mut Game| {
        game.place(front);
        game.work_on(3307, crack, 6298);
    };
    let pour = |game: &mut Game| {
        if game.types_at(front).contains(&2874) {
            game.run("world.tile(world.position(33206, 32537, 6)):item(2874):remove()");
        }
        game.work_on(2874, floor, 7356);
    };
    place(&mut game);
    assert!(!game.has(crack, 5858), "nobody told how");
    assert!(game.has(front, 3307));

    game.set("U8_1.TibiaTales.AritosTask", 1);
    pour(&mut game);
    assert!(game.has(gate, 1085), "without a scimitar");
    place(&mut game);
    assert!(game.has(crack, 5858) && !game.has(front, 3307));
    pour(&mut game);
    assert!(game.has(gate, 7181));
    // One goes in, and it closes.
    game.world.borrow_mut().add_speed(game.player, 200);
    let north = vec![kinetix_core::Direction::North];
    let (player, now) = (game.player, game.now);
    game.world.borrow_mut().follow_path(player, north, now);
    game.engine.settle(now);
    game.live(2_000);
    assert_eq!(game.position().z, 7);
    assert!(game.has(gate, 1085) && !game.has(crack, 5858));

    // By itself after a minute; the minute of the first does not count.
    game.live(30_000);
    place(&mut game);
    game.live(35_000);
    assert!(game.has(crack, 5858));
    game.live(26_000);
    assert!(!game.has(crack, 5858) && game.has(gate, 1085));
}

#[test]
#[ignore = "needs the content and the map"]
fn a_grinder_makes_dust_for_quests() {
    let mut game = start();
    let grinders = [at(32_012, 32_908, 7), at(33_689, 32_189, 7)];
    for (grinder, (from, into)) in grinders.into_iter().cycle().zip([
        (675, 30_004),
        (16_122, 21_507),
        (3114, 32_602),
        (27_444, 27_446),
        (27_445, 27_447),
    ]) {
        game.dig(from, grinder, 21_573);
        assert_eq!(game.carried(into), 1, "{from}");
        assert!(!game.has(game.position(), from), "{from}");
    }

    // One at a time, from the backpack too.
    game.run("assert(world.players()[1]:give(16122, 3))");
    game.wait(2_000);
    game.use_from(Spot::Body(3), 0, 2854, UseOn::Itself { window: 0 });
    game.wait(2_000);
    let stack = game.index_of(grinders[1], 21_573);
    let on = UseOn::Thing {
        spot: Spot::Tile(grinders[1]),
        stack,
        type_id: 21_573,
    };
    game.stand_beside(grinders[1]);
    let index = {
        let world = game.world.borrow();
        let bag = world.worn_handle(game.player, 3).unwrap();
        let bag = world.item_of(bag).unwrap().contents().unwrap();
        let mut inside = world.inside(bag);
        let place = inside.position(|item| world.item_of(item).unwrap().type_id() == 16_122);
        u8::try_from(place.unwrap()).unwrap()
    };
    game.use_from(Spot::Window { window: 0, index }, 0, 16_122, on);
    assert_eq!((game.carried(16_122), game.carried(21_507)), (2, 2));

    // On anything else nothing is lost.
    let here = game.position();
    game.lay(3271, 1, here);
    game.work_on(16_122, here, 3271);
    assert!(game.has(here, 16_122) && game.has(here, 3271));
}
