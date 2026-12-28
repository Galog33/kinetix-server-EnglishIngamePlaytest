// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Quests of a few places: a gap, portals, chests, herbs and trees.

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
fn short_ways() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The trolls: a gap needs boots and a run, the water a helmet.
    step(&game, "local function wear(kind, slot) if me:worn(slot) then me:worn(slot):remove() end assert(me:give(kind)) assert(me:worn(slot):type() == kind, 'worn') end
        go(33231, 31766, 2) go(33231, 31765, 2) go(33231, 31762, 2) assert(me:position() ~= at(33231, 31759, 2), 'boots') go(33233, 31748, 7) go(33234, 31748, 7) is(33233, 31748, 7) wear(5460, 1) wear(3079, 8)
        go(33234, 31748, 7) is(33247, 31771, 8) go(33241, 31772, 8) is(33228, 31771, 9)
        go(33231, 31766, 2) go(33231, 31765, 2) go(33231, 31762, 2) is(33231, 31759, 2) go(33231, 31760, 2) is(33231, 31763, 2)");
    game.later(5);
    step(
        &game,
        "go(33231, 31762, 2) assert(me:position() ~= at(33231, 31759, 2), 'no run')",
    );
    // Marapur.
    step(
        &game,
        "go(33613, 32759, 9) is(33614, 32759, 8) go(33803, 32700, 7) is(33806, 32700, 8) go(33802, 32700, 8) is(33804, 32702, 7)",
    );
    // Bounac and Iksupan.
    step(
        &game,
        "go(32424, 32500, 10) is(32405, 32497, 10) go(32405, 32498, 10) is(32424, 32498, 10) go(34015, 31892, 8) is(32728, 32880, 7)",
    );
    touch_top(&mut game, 32_728, 32_878, 7);
    step(&game, "is(34015, 31890, 8)");
    touch_top(&mut game, 32_366, 32_542, 8);
    step(&game, "is(32396, 32520, 7) carries(36810, 1)");
    touch_top(&mut game, 32_366, 32_542, 8);
    step(
        &game,
        "is(32396, 32520, 7) carries(36810, 1) me:hand(40578)",
    );
    game.use_carried(40_578, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:has_outfit('Ancient Aucar')) carries(40578, 0)",
    );
    touch_top(&mut game, 32_941, 32_030, 7);
    step(&game, "is(33774, 31347, 7)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn dream_realm() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let lever = Position::new(33_080, 32_582, 3);
    touch(&mut game, 33_080, 32_582, 3, 2_772);
    step(&game, "assert(has(2129, 33075, 32591, 3)) me:hand(14682)");
    game.pull(lever);
    step(
        &game,
        "assert(not has(2129, 33075, 32591, 3)) go(33075, 32591, 3)",
    );
    game.pass(301);
    step(
        &game,
        "is(33075, 32593, 3) assert(has(2129, 33075, 32591, 3)) go(33079, 32594, 3) is(32829, 31451, 8)",
    );
    touch_top(&mut game, 32_827, 31_493, 6);
    step(
        &game,
        "carries(3659, 1) told(1, 'U9_4.RealmOfDreams.Reward') go(32816, 31496, 7) is(33117, 32604, 6)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn dawnport_and_dark_trails() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "B = 'U10_55.' q('Dawnport.TheRareHerb', 1) q('SanctuaryOfTheLizardGod.LizardGodTeleport', 0) q('Dawnport.VocationReward', 0) q('Dawnport.MorriskTroll', 0) me:hand(21469) me:hand(21124) go(32112, 31935, 8) go(32112, 31936, 8) is(32112, 31935, 8)",
    );
    game.pass(1);
    let altar = Position::new(32_112, 31_933, 8);
    game.stand_beside(altar);
    game.use_with(21_469, altar, 21_472);
    step(
        &game,
        "carries(21469, 0) go(32112, 31935, 8) go(32112, 31936, 8) is(32124, 31938, 8)",
    );
    touch(&mut game, 32_028, 31_882, 7, 21_377);
    step(&game, "B = 'U10_55.' told(2, 'Dawnport.TheRareHerb')");
    touch(&mut game, 32_068, 31_882, 6, 2_472);
    step(&game, "carries(3375, 1) carries(16277, 1)");
    touch(&mut game, 32_073, 31_882, 6, 2_472);
    step(
        &game,
        "carries(16277, 1) carries(3066, 0) go(32028, 31883, 7) world.monster('Mountain Troll', me:position())",
    );
    game.hit("Mountain Troll", 100, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "B = 'U10_55.' told(1, 'Dawnport.MorriskTroll') told(1, 'Dawnport.MorrisTrollCount')",
    );
    game.raise();
    // Dark Trails: the corpse, the carving and the two bosses.
    step(
        &game,
        "B = 'U10_50.DarkTrails.' q('Mission14', 1) q('Mission04', 1) q('Mission05', 0) q('Mission10', 1) q('Mission11', 0) q('Mission18', 0) go(33418, 32109, 10) go(33418, 32108, 10) told(1, 'Mission05') carries(21124, 1) go(33418, 32109, 10) go(33418, 32108, 10) is(33419, 32106, 10)",
    );
    touch(&mut game, 33_574, 31_952, 6, 21_123);
    step(
        &game,
        "B = 'U10_50.DarkTrails.' told(2, 'Mission14') local room = world.boss_room_of('The Ravager') for index = 1, 4 do team[index]:teleport(room.places[index]) end room:pull(me) there('The Ravager', 1) world.creatures_named('The Ravager')[1]:teleport(at(33487, 32077, 8))",
    );
    game.hit("The Ravager", 50, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "local one = world.creatures_named('The Ravager')[1] me:set_data('test.x', one:health())",
    );
    game.pass(2);
    step(
        &game,
        "local one = world.creatures_named('The Ravager')[1] assert(one:health() > me:data('test.x') + 7000, one:health())",
    );
    game.hit("The Ravager", 100, "COMBAT_PHYSICALDAMAGE");
    step(&game, "B = 'U10_50.DarkTrails.' told(1, 'Mission11') assert(world.tile(at(33496, 32070, 8)):item(1949):attribute('destination') == 33459 * 0x1000000 + 32083 * 0x100 + 8, 'portal')
        local room = world.boss_room_of('Death Priest Shargon') for index = 1, 5 do team[index]:teleport(room.places[index]) end room:pull(me) there('Death Priest Shargon', 1) world.create(2128, 1, at(33486, 32118, 9))");
    game.pass(2);
    step(
        &game,
        "there('Death Priest Shargon', 0) assert(count('Death Reaper') > 15, count('Death Reaper'))",
    );
    quiet(&complaints);
}
