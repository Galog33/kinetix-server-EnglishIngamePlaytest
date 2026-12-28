// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Deeplings: the three stages, the hearts, the coral, the nets and the guardians.

use super::*;

const HELPERS: &str = "local B = 'U9_4.DeeplingsWorldChange.'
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
    eprintln!("{:?}", game.told());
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

#[test]
#[ignore = "needs the content and the map"]
fn deeplings_stages() {
    let game = begin();
    let day = |game: &Game, day: u8, points: u16, stage: u8| {
        step(
            game,
            &format!(
                "local deeplings = include('quests/deeplings') world.set_data('deeplings.points', {points}) deeplings.next_day('{day}') deeplings.next_day('{day}') assert(deeplings.stage() == {stage}, 'stage ' .. deeplings.stage())"
            ),
        );
    };
    step(
        &game,
        "world.set_data('deeplings.stage', 1) world.set_data('deeplings.since', 0)",
    );
    day(&game, 1, 199, 1);
    day(&game, 2, 200, 2);
    day(&game, 3, 0, 2);
    day(&game, 4, 201, 3);
    for one in 5..11 {
        day(&game, one, 0, 3);
    }
    day(&game, 11, 200, 2);
    day(&game, 12, 200, 3);
    for one in 13..19 {
        day(&game, one, 250, 3);
    }
    step(
        &game,
        "me:set_data('test.x', include('quests/deeplings').cycle())",
    );
    day(&game, 19, 199, 1);
    step(
        &game,
        "assert(include('quests/deeplings').cycle() == me:data('test.x') + 1)",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn deeplings_hearts_and_hoard() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "world.set_data('deeplings.stage', 1) me:hand(3456) world.set_data('deeplings.points', 0) math.random = function(one, two) return two and one or 1 end",
    );
    let gem = Position::new(33_364, 31_243, 14);
    game.stand_beside(gem);
    game.pass(1);
    game.use_with(3_456, gem, 7_807);
    step(&game, "carries(14162, 1)");
    game.later(31);
    game.use_with(3_456, gem, 7_807);
    was_told(&game, "Offer the gem that you already have");
    let vortex = Position::new(33_415, 31_259, 15);
    game.stand_beside(vortex);
    game.pass(1);
    game.use_with(14_162, vortex, 14_157);
    step(
        &game,
        "carries(14162, 0) carries(14018, 1) go(33445, 31272, 14)",
    );
    game.pass(1);
    game.use_with(14_018, Position::new(33_445, 31_271, 14), 13_827);
    step(
        &game,
        "carries(14018, 0) assert(me:data('deeplings.hearts') == 1) world.set_data('deeplings.stage', 2) go(33444, 31192, 12) go(33443, 31191, 12) is(33444, 31192, 12) me:set_data('deeplings.hearts', 5) go(33443, 31191, 12) is(33605, 31380, 15)",
    );
    touch(&mut game, 33_604, 31_369, 15, 4_077);
    step(&game, "carries(3035, 10)");
    touch(&mut game, 33_604, 31_369, 15, 4_077);
    step(&game, "carries(3035, 10)");
    for _ in 0..4 {
        touch(&mut game, 33_604, 31_371, 15, 13_510);
    }
    step(
        &game,
        "carries(14241, 3) go(33605, 31381, 15) is(33443, 31192, 12)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn deeplings_coral_and_guardian() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "world.set_data('deeplings.stage', 2) world.set_data('deeplings.points', 0) me:hand(3456) me:hand(3457) math.random = function(one, two) return two and one or 1 end",
    );
    let coral = Position::new(33_531, 31_188, 14);
    let ramp = Position::new(33_509, 31_189, 14);
    game.stand_beside(coral);
    for _ in 0..4 {
        game.later(3);
        game.use_with(3_456, coral, 14_163);
    }
    step(
        &game,
        "carries(14165, 3) told(3, 'Crates') go(33507, 31189, 14)",
    );
    game.stand_beside(ramp);
    game.pass(1);
    game.use_with(14_165, ramp, 14_164);
    step(
        &game,
        "carries(14165, 2) assert(has(14165, 33509, 31189, 14), 'crate') assert(me:data('deeplings.crates_out') == 2)",
    );
    game.use_with(3_457, ramp, 14_164);
    step(
        &game,
        "assert(not has(14165, 33509, 31189, 14), 'built') assert(world.data('deeplings.points') == 2) q('Crates', 10) go(33648, 31262, 11) go(33648, 31261, 11) is(33648, 31262, 11)",
    );
    // The guardian of the day is chosen as the day begins.
    step(
        &game,
        "world.set_data('deeplings.stage', 3) q('Crates', 10)",
    );
    game.engine.startup(game.now);
    complaints.take(); // some of the old scripts start only once
    step(
        &game,
        "go(33648, 31261, 11) is(33641, 31236, 11) there('Tanjis', 0)",
    );
    game.pass(181);
    step(&game, "there('Tanjis', 1) q('Tanjis', 0)");
    game.hit("Tanjis", 10, "COMBAT_PHYSICALDAMAGE");
    game.hit("Tanjis", 100, "COMBAT_PHYSICALDAMAGE");
    step(&game, "told(1, 'Tanjis')");
    game.pass(1_020);
    step(
        &game,
        "is(33648, 31262, 11) go(33648, 31261, 11) is(33648, 31262, 11)",
    );
    touch(&mut game, 33_632, 31_259, 11, 2_472);
    step(
        &game,
        "carries(3035, 20) carries(14223, 1) carries(14022, 1) told(0, 'Tanjis') told(0, 'Crates')",
    );
    touch(&mut game, 33_632, 31_259, 11, 2_472);
    step(&game, "carries(3035, 20)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn deeplings_soul_net() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "world.set_data('deeplings.points', 0) me:hand(14020) math.random = function(one, two) return two and one or 1 end me:set_data('test.count', 0)
        local places = {} for z = 14, 15 do for x = 33524, 33590 do for y = 31205, 31305 do local tile = world.tile(at(x, y, z)) if tile and tile:item(14167) then places[#places + 1] = { x, y, z } end end end end me:set_data('test.spawns', places) me:set_data('test.count', #places)");
    let spawns = game.number("me:data('test.count')");
    assert_eq!(spawns, 28);
    for index in 1..=spawns {
        let part = |part: u8| game.number(&format!("me:data('test.spawns')[{index}][{part}]"));
        let (x, y, z) = (part(1), part(2), part(3));
        let spawn = Position::new(
            x.try_into().unwrap(),
            y.try_into().unwrap(),
            z.try_into().unwrap(),
        );
        game.stand_beside(spawn);
        game.use_with(14_020, spawn, 14_167);
        step(
            &game,
            &format!(
                "assert(has(13667, {x}, {y}, {z}), 'pure {index} from ' .. tostring(me:position()))"
            ),
        );
    }
    step(
        &game,
        "carries(14019, 1) assert(world.data('deeplings.points') == 5)",
    );
    game.pass(130);
    step(
        &game,
        "local one = me:data('test.spawns')[1] assert(has(13667, one[1], one[2], one[3]), 'stays')",
    );
    game.pass(180);
    step(
        &game,
        "for _, one in ipairs(me:data('test.spawns')) do assert(has(14167, one[1], one[2], one[3]), 'cursed again') end go(33504, 31253, 11)",
    );
    game.pass(1);
    game.use_with(14_019, Position::new(33_504, 31_252, 11), 13_941);
    step(&game, "is(33640, 31379, 9)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn liquid_black_way_down() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "B = 'U9_4.LiquidBlackQuest.' q('Visitor', 1)");
    touch(&mut game, 33_519, 31_308, 8, 2_472);
    step(
        &game,
        "B = 'U9_4.LiquidBlackQuest.' told(2, 'Visitor') carries(14176, 1)",
    );
    touch(&mut game, 33_517, 31_306, 8, 14_237);
    step(&game, "B = 'U9_4.LiquidBlackQuest.' told(3, 'Visitor') is(33269, 31832, 1) go(33511, 31332, 8) go(33511, 31333, 8) is(33511, 31332, 8) q('Visitor', 4) go(33511, 31333, 8) is(33511, 31333, 8)
        go(33478, 31314, 7) go(33478, 31312, 7) is(33478, 31314, 7) go(33439, 31282, 14) is(33478, 31314, 7) told(5, 'Visitor') go(33478, 31312, 7) is(33446, 31288, 14) me:hand(14009, 2) math.random = function(one, two) return two and one or one end go(33446, 31175, 9)");
    let shelf = game.reachable(14_066, Position::new(33_455, 31_174, 9), 20);
    game.stand_beside(shelf);
    game.pass(1);
    game.use_with(14_009, shelf, 14_066);
    step(
        &game,
        "carries(14009, 1) carries(14175, 0) math.random = function(one, two) return 1 end",
    );
    game.use_with(14_009, shelf, 14_066);
    step(&game, "carries(14009, 0) carries(14173, 1)");
    quiet(&complaints);
}
