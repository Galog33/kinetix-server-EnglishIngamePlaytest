// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Rookie Guard, from the catapults to the treasures of Kraknaknork.

use super::*;

const HELPERS: &str = "local B = 'U9_1.TheRookieGuard.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local function fall(name) for _, one in ipairs(world.creatures_named(name)) do if one:exists() and one:health() > 0 then one:set_immune(false) one:hurt(one:health()) end end end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// The quests that everyone is given come little by little, so they come first.
fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for number = 1, 12 do q(('Mission%02d'):format(number), 0) end
        for _, name in ipairs({ 'Catapults', 'RatKills', 'PoacherCorpse', 'LibraryChest', 'TrollChests', 'TunnelPillars', 'Sarcophagus', 'AcademyChest', 'KraknaknorkChests', 'WarWolfDenChest', 'UnholyCryptChests', 'OrcFortressChests' }) do q(name, 0) end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn rookies_defend_the_village() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let stones = (32_080, 32_184, 8, 12_725);
    touch(&mut game, stones.0, stones.1, stones.2, stones.3);
    step(
        &game,
        "carries(12724, 0) q('Mission02', 1) go(32096, 32184, 7)",
    );
    touch(&mut game, stones.0, stones.1, stones.2, stones.3);
    step(&game, "carries(12724, 1) told(2, 'Mission02')");
    touch(&mut game, stones.0, stones.1, stones.2, stones.3);
    was_told(&game, "wait a few minutes");
    let bar = Position::new(32_099, 32_177, 5);
    let academy = Position::new(32_105, 32_190, 5);
    for (catapult, state) in [(bar, 3), (bar, 3), (academy, 4)] {
        step(
            &game,
            "if me:carries(12724) == 0 then me:hand(12724, 1) end",
        );
        game.stand_beside(catapult);
        game.pass(1);
        let top = *game.types_at(catapult).last().unwrap();
        game.use_with(12_724, catapult, top);
        step(&game, &format!("told({state}, 'Mission02')"));
    }
    step(&game, "carries(12724, 0) told(3, 'Catapults')");
    touch(&mut game, stones.0, stones.1, stones.2, stones.3);
    was_told(&game, "need any stones anymore");

    // Rats, five of them, and not one more.
    step(&game, "q('Mission03', 1) go(32090, 32150, 7)");
    for count in 1..=6 {
        step(&game, "local rat = world.monster('Rat', me:position())");
        game.hit("Rat", 100, "COMBAT_PHYSICALDAMAGE");
        game.pass(1);
        step(&game, &format!("told({}, 'RatKills')", count.min(5)));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rookies_find_the_way() {
    let game = fresh();
    let (complaints, _guard) = Complaints::listen();
    // Only speaks to who is that far, and one tile at a time.
    step(&game, "go(32059, 32135, 10) told(0, 'Mission09')");
    step(
        &game,
        "q('Mission09', 1) go(32059, 32140, 10) go(32059, 32135, 10) told(2, 'Mission09')",
    );
    was_told(&game, "newly dug troll tunnel");
    step(
        &game,
        "q('Mission09', 7) go(32059, 32136, 9) told(8, 'Mission09')",
    );
    // The holes are for who has business down there.
    step(
        &game,
        "q('Mission09', 0) go(32059, 32138, 9) go(32059, 32135, 9) is(32059, 32138, 9)",
    );
    was_told(&game, "no business down there");
    // The fortress lets nobody in who does not look like an orc.
    step(
        &game,
        "q('Mission12', 4) go(31988, 32158, 7) go(31986, 32158, 7) is(31987, 32158, 7)",
    );
    step(
        &game,
        "me:disguise('Orc', 300) go(31986, 32158, 7) is(31985, 32158, 7) told(5, 'Mission12')",
    );
    // And the guard stands in the way.
    step(
        &game,
        "go(31977, 32153, 7) go(31977, 32152, 7) is(31977, 32155, 7)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rookies_and_spiders_and_wolves() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Mission05', 1)");
    // Without grease nobody gets to the queen.
    step(
        &game,
        "go(32018, 32096, 11) go(32018, 32098, 11) is(32018, 32096, 11)",
    );
    was_told(&game, "protective grease");
    let stone = game.reachable(12_727, Position::new(32_018, 32_090, 11), 40);
    touch(&mut game, stone.x, stone.y, stone.z, 12_727);
    step(&game, "told(2, 'Mission05')");
    let web = Position::new(32_002, 32_085, 12);
    game.stand_beside(web);
    game.pass(1);
    let top = *game.types_at(web).last().unwrap();
    game.use_at(web, top, UseOn::Itself { window: 1 });
    step(&game, "told(3, 'Mission05')");

    step(&game, "q('Mission06', 2)");
    touch(&mut game, 32_135, 32_133, 8, 111);
    step(&game, "carries(12672, 1) told(3, 'Mission06')");
    game.stand_beside(Position::new(32_109, 32_132, 11));
    game.pass(1);
    game.use_with(12_672, Position::new(32_109, 32_132, 11), 12_739);
    step(
        &game,
        "carries(12672, 0) carries(12740, 1) told(4, 'Mission06')",
    );
    // Too slow, and then in time.
    step(&game, "go(32116, 32131, 11) told(5, 'Mission06')");
    game.pass(26);
    step(
        &game,
        "told(4, 'Mission06') is(32109, 32131, 11) go(32116, 32131, 11)",
    );
    step(
        &game,
        "go(32146, 32125, 11) go(32147, 32125, 11) told(6, 'Mission06')",
    );
    game.pass(26);
    step(&game, "told(6, 'Mission06')");
    touch(&mut game, 32_126, 32_137, 9, 2_472);
    step(&game, "carries(7876, 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rookies_and_fire_and_tombs() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Mission07', 1)");
    step(
        &game,
        "go(32083, 32144, 10) go(32083, 32142, 10) is(32083, 32144, 10)",
    );
    was_told(&game, "too hot");
    let (table, fire) = (
        Position::new(32_082, 32_143, 10),
        Position::new(32_083, 32_142, 10),
    );
    step(&game, "go(32083, 32143, 10)");
    game.pass(1);
    let index = game.index_of(fire, 12_743);
    game.use_at(
        table,
        12_745,
        UseOn::Thing {
            spot: Spot::Tile(fire),
            stack: index,
            type_id: 12_743,
        },
    );
    assert!(game.types_at(fire).contains(&12_744));
    step(&game, "go(32083, 32142, 10) is(32083, 32142, 10)");
    game.pass(1);
    game.use_at(
        Position::new(32_083, 32_141, 10),
        4_073,
        UseOn::Itself { window: 1 },
    );
    step(
        &game,
        "carries(12675, 1) told(1, 'LibraryChest') go(32083, 32144, 10)",
    );
    game.pass(26);
    assert!(game.types_at(fire).contains(&12_743));
    // The smoke drives everyone out, sooner or later.
    step(&game, "me:set_health(100)");
    let mut steps = 0;
    while game.number("me:position().z") == 10 {
        assert!(steps < 200);
        steps += 1;
        step(
            &game,
            "go(32088, 32147, 10) if me:position().z == 10 then go(32089, 32147, 10) end",
        );
    }
    was_told(&game, "coughing so badly");

    for (mission, x, y, z, chest, kind, amount) in [
        (9, 32_058, 32_132, 10, 12_764, 3_559, 1),
        (9, 32_059, 32_132, 10, 12_764, 3_456, 1),
        (10, 32_145, 32_204, 10, 1_992, 12_674, 1),
        (10, 32_144, 32_177, 10, 2_469, 3_725, 5),
        (10, 32_153, 32_184, 10, 2_476, 7_876, 1),
        (10, 31_991, 32_157, 8, 4_077, 3_606, 30),
        (10, 31_975, 32_170, 8, 12_763, 7_876, 3),
        (10, 31_978, 32_184, 10, 4_077, 7_876, 4),
    ] {
        step(&game, &format!("q('Mission{mission:02}', 0)"));
        touch(&mut game, x, y, z, chest);
        step(&game, &format!("q('Mission{mission:02}', 2)"));
        touch(&mut game, x, y, z, chest);
        touch(&mut game, x, y, z, chest);
        step(&game, &format!("carries({kind}, {amount})"));
    }

    // The poison of a wasp.
    step(
        &game,
        "q('Mission11', 2) me:hand(12785, 1) go(32000, 32140, 7)",
    );
    let wasp = game.position();
    game.lay(5_989, 1, wasp);
    game.use_with(12_785, wasp, 5_989);
    step(
        &game,
        "carries(12785, 0) carries(12784, 1) told(3, 'Mission11')",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rookies_and_kraknaknork() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Mission12', 1)");
    touch(&mut game, 32_109, 32_187, 8, 4_073);
    step(
        &game,
        "carries(12674, 1) carries(12784, 1) carries(12788, 1) carries(12789, 1) q('Mission12', 2)",
    );
    touch(&mut game, 32_109, 32_187, 8, 4_073);
    was_told(&game, "It is empty.");
    let resting = game.reachable(12_790, Position::new(31_968, 32_148, 7), 20);
    game.stand_beside(resting);
    game.pass(1);
    game.use_with(12_789, resting, 12_790);
    step(&game, "told(3, 'Mission12')");
    game.pass(1);
    game.use_at(resting, 12_791, UseOn::Itself { window: 1 });
    step(
        &game,
        "told(4, 'Mission12') assert(me:look() == 5) q('Mission12', 5)",
    );
    let guard = Position::new(31_977, 32_150, 7);
    step(&game, "go(31977, 32151, 7)");
    step(&game, "go(31976, 32150, 7)");
    game.pass(1);
    game.use_with(12_674, guard, 12_792);
    step(
        &game,
        "told(6, 'Mission12') there('Running Elite Orc Guard', 1) go(31977, 32150, 7) is(31977, 32150, 7)",
    );
    game.pass(121);
    step(
        &game,
        "there('Running Elite Orc Guard', 0) there('Wild Dog', 0) assert(has(12792, 31977, 32150, 7)) is(31977, 32154, 7) q('Mission12', 7)",
    );
    let pot = Position::new(31_988, 32_155, 8);
    game.stand_beside(pot);
    game.pass(1);
    let top = *game.types_at(pot).last().unwrap();
    game.use_with(12_784, pot, top);
    step(&game, "told(8, 'Mission12') carries(12784, 0)");

    // The berserker keeps the way in.
    step(&game, "q('Mission12', 9) fall('Furious Orc Berserker')");
    game.pass(1);
    step(
        &game,
        "world.monster('Furious Orc Berserker', at(31977, 32167, 9)) go(31977, 32172, 9) go(31977, 32166, 9) is(31977, 32172, 9)",
    );
    was_told(&game, "near that teleporter");
    step(&game, "fall('Furious Orc Berserker')");
    game.pass(1);
    step(
        &game,
        "go(31977, 32166, 9) is(31980, 32173, 10) told(10, 'Mission12')",
    );
    // Six barriers and their levers.
    for (index, (x, y), lever) in [
        (1, (31_974, 32_174), (31_975, 32_170)),
        (2, (31_962, 32_174), (31_961, 32_168)),
        (3, (31_960, 32_184), (31_957, 32_190)),
        (4, (31_953, 32_187), (31_968, 32_179)),
        (5, (31_972, 32_183), (31_949, 32_187)),
        (6, (31_952, 32_174), (31_976, 32_180)),
    ] {
        step(
            &game,
            &format!(
                "go(31980, 32173, 10) go({x}, {y}, 10) assert(me:position() ~= at({x}, {y}, 10), {index})"
            ),
        );
        touch(&mut game, lever.0, lever.1, 10, 9_110);
        step(&game, &format!("go({x}, {y}, 10) is({x}, {y}, 10)"));
        game.pass(61);
        step(&game, &format!("assert(has(12796, {x}, {y}, 10))"));
    }
    step(&game, "told(11, 'Mission12')");
    // Time runs out, and then he falls.
    step(
        &game,
        "go(31954, 32174, 10) go(31948, 32174, 10) is(31944, 32174, 10) there('Kraknaknork', 1) told(12, 'Mission12')",
    );
    step(&game, "go(31929, 32171, 10) is(31944, 32174, 10)");
    game.pass(301);
    step(
        &game,
        "is(31954, 32174, 10) there('Kraknaknork', 0) go(31948, 32174, 10) is(31944, 32174, 10) fall('Kraknaknork')",
    );
    game.pass(1);
    step(
        &game,
        "go(31929, 32171, 10) is(31932, 32171, 11) told(13, 'Mission12')",
    );
    touch(&mut game, 31_930, 32_169, 11, 4_073);
    touch(&mut game, 31_935, 32_169, 11, 4_073);
    step(
        &game,
        "carries(3030, 1) carries(3035, 2) go(31932, 32167, 11) is(32016, 32150, 7) told(14, 'Mission12')",
    );
    quiet(&complaints);
}
