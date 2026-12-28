// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The barbarian arena: ten pits, its time, who gives up and the trophies.

use super::*;

const HELPERS: &str = "local B = 'U8_0.BarbarianArena.'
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
fn arena_ten_pits() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "q('PitDoor', 0) go(32238, 31102, 7) go(32238, 31101, 7) is(32238, 31102, 7)",
    );
    step(
        &game,
        "q('Arena', 1) q('PitDoor', 1) go(32238, 31101, 7) is(32210, 31098, 7) there('Frostfur', 1) assert(has(21464, 32205, 31094, 7), 'time')",
    );
    // Another one waits until the pit is free.
    step(
        &game,
        "q('Arena', 1, team[2]) q('PitDoor', 1, team[2]) go(32238, 31102, 7, team[2]) go(32238, 31101, 7, team[2]) is(32238, 31102, 7, team[2]) there('Frostfur', 1)",
    );
    for pit in 1..=10 {
        step(
            &game,
            &format!(
                "told(0, 'PitDoor') local one = include('quests/svargrond_arena').levels[1].fighters[{pit}]
                there(one, 1) fall(one)"
            ),
        );
        step(
            &game,
            &format!(
                "told({pit} + 1, 'PitDoor') local x = me:position()
                go(x.x - 6, x.y, 7)"
            ),
        );
        game.pass(1);
    }
    step(
        &game,
        "is(32222, 31080, 6) told(0, 'PitDoor') told(1, 'GreenhornDoor') told(2, 'QuestLogGreenhorn') told(2, 'Arena')",
    );
    step(
        &game,
        "go(32229, 31065, 7) assert(has(5807, 32229, 31064, 7), 'trophy') told(1, 'TrophyGreenhorn') go(32230, 31067, 7) go(32229, 31065, 7)",
    );
    // The next one goes in now, gives up, and later the time runs out.
    step(
        &game,
        "go(32238, 31101, 7, team[2]) is(32210, 31098, 7, team[2]) there('Frostfur', 1) go(32209, 31104, 7, team[2]) is(32251, 31098, 6, team[2]) told(0, 'PitDoor', team[2])",
    );
    step(
        &game,
        "q('PitDoor', 1, team[2]) go(32238, 31102, 7, team[2]) go(32238, 31101, 7, team[2]) is(32210, 31098, 7, team[2])",
    );
    game.pass(601);
    step(
        &game,
        "is(32251, 31098, 6, team[2]) told(0, 'PitDoor', team[2])",
    );
    step(
        &game,
        "q('PitDoor', 1, team[2]) go(32238, 31102, 7, team[2]) go(32238, 31101, 7, team[2]) assert(world.tile(at(32210, 31096, 7))) team[2]:hurt(team[2]:health())",
    );
    game.live(1_000);
    step(&game, "told(0, 'PitDoor', team[2])");
    quiet(&complaints);
}
