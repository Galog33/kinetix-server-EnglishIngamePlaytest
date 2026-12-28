// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Percht Queen: the warm fires, the leaf golem and the cold.

use super::*;

const HELPERS: &str = "local B = ''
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

/// The same, with whatever lies on top.
fn touch_top(game: &mut Game, x: u16, y: u16, z: u8) {
    let top = *game.types_at(Position::new(x, y, z)).last().unwrap();
    touch(game, x, y, z, top);
}

#[test]
#[ignore = "needs the content and the map"]
fn percht_queen_thaws() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "for index, place in ipairs(world.boss_room_of('The Percht Queen').places) do if team[index] and index < 4 then team[index]:teleport(place) end end assert(not has(30340, 33758, 31050, 9), 'item')",
    );
    game.pull(Position::new(33_790, 31_097, 9));
    step(&game, "is(33744, 31062, 8) there('The Percht Queen', 1)");
    step(&game, "go(33758, 31056, 9)");
    game.hit("The Percht Queen", 5, "COMBAT_FIREDAMAGE");
    step(
        &game,
        "local queen = world.creatures_named('The Percht Queen')[1] assert(queen:health() == queen:max_health(), 'frozen')",
    );
    touch_top(&mut game, 33_743, 31_061, 8);
    step(
        &game,
        "assert(has(30214, 33744, 31061, 8), 'torch') me:hand(30214) go(33745, 31059, 8) assert(me:look() == 567, me:look()) go(33768, 31063, 9)",
    );
    game.pass(2);
    step(&game, "assert(has(30224, 33769, 31062, 9), 'tree')");
    for _ in 0..5 {
        touch(&mut game, 33_769, 31_062, 9, 30_224);
    }
    step(
        &game,
        "assert(not has(30224, 33769, 31062, 9), 'cut') assert(has(30226, 33768, 31062, 9), 'branches') me:hand(30226, 1)",
    );
    let fire = Position::new(33_758, 31_074, 9);
    game.stand_beside(fire);
    game.pass(1);
    game.use_with(30_214, fire, 30_252);
    step(&game, "assert(has(30253, 33758, 31074, 9), 'lit')");
    for _ in 0..20 {
        step(&game, "if me:carries(30226) < 1 then me:hand(30226) end");
        game.use_with(30_226, fire, 30_253);
    }
    step(
        &game,
        "assert(has(30254, 33758, 31074, 9), 'blazes') there('Warm Fire', 1) for _, one in ipairs(team) do one:set_health(1000000) end",
    );
    game.use_at(fire, 30_254, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:look() == 49, me:look()) for number = 1, 3 do world.monster('Warm Fire', at(33757 + number, 31052, 9)) end world.creatures_named('Warm Fire')[1]:teleport(at(33757, 31052, 9)) go(33758, 31056, 9)",
    );
    game.pass(2);
    game.hit("The Percht Queen", 5, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "there('Warm Fire', 0) local queen = world.creatures_named('The Percht Queen')[1] assert(queen:health() < queen:max_health(), 'thawed') is(33758, 31056, 9)",
    );
    // Whoever does not burn cannot stay close to her.
    step(&game, "go(33757, 31056, 9, team[2])");
    game.pass(1);
    step(&game, "is(33790, 31104, 9, team[2])");
    game.hit("The Percht Queen", 1, "COMBAT_ICEDAMAGE");
    step(
        &game,
        "local queen = world.creatures_named('The Percht Queen')[1] me:set_data('test.health', queen:health())",
    );
    game.hit("The Percht Queen", 5, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "local queen = world.creatures_named('The Percht Queen')[1] assert(queen:health() == me:data('test.health'), 'refrozen') queen:set_immune(false)",
    );
    step(&game, "fall('The Percht Queen')");
    step(
        &game,
        "there('The Percht Queen', 0) assert(me:has_outfit('Percht Raider')) assert(me:data('percht_queen.parts') == 1)",
    );
    game.pass(61);
    step(
        &game,
        "assert(me:position().z == 9 and me:position() == at(33790, 31104, 9), tostring(me:position())) assert(me:look() ~= 49)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn percht_disguise() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(33808, 31090, 9) go(33807, 31090, 9) is(33808, 31090, 9) for _, part in ipairs({ 30185, 30186, 30337 }) do me:hand(part) end",
    );
    game.use_carried(30_185, UseOn::Itself { window: 1 });
    let other = UseOn::Thing {
        spot: Spot::Body(0),
        stack: 0,
        type_id: 30_186,
    };
    game.use_carried(30_185, other); // both in the backpack
    step(
        &game,
        "assert(me:look() == 1161, me:look()) carries(30185, 0) go(33807, 31090, 9) is(33790, 31105, 9)",
    );
    quiet(&complaints);
}
