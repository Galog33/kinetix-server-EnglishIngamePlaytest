// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Killing in the Name of...: what the kills count and the lairs of the bosses.

use super::*;

const HELPERS: &str = "local B = 'KillingInTheNameOf.'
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
fn hunting_kills_count_and_a_lair_opens() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "local hunting = include('quests/hunting_tasks') local task for _, one in ipairs(hunting.tasks) do if one[1] == 'Crocodiles' then task = one end end go(32615, 32700, 7) hunting.start(me, task) world.monster('Crocodile', at(me:position().x, me:position().y, me:position().z)) ",
    );
    game.hit("Crocodile", 100, "COMBAT_PHYSICALDAMAGE");
    step(&game, "local hunting = include('quests/hunting_tasks') local task for _, one in ipairs(hunting.tasks) do if one[1] == 'Crocodiles' then task = one end end assert(hunting.kills(me, task) == 1, hunting.kills(me, task))
        local boss = hunting.bosses['Snapper'] hunting.set(me, boss.quest, 0) go(32608, 32713, 8) go(32608, 32714, 8) is(32608, 32713, 8) hunting.open_lair(me, boss) go(32608, 32714, 8) is(32610, 32723, 8) there('The Snapper', 1)");
    game.hit("The Snapper", 1, "COMBAT_PHYSICALDAMAGE");
    game.hit("The Snapper", 100, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "local hunting = include('quests/hunting_tasks') local boss = hunting.bosses['Snapper'] assert(hunting.get(me, boss.killed) == 1, 'killed') go(32610, 32722, 8) is(32608, 32713, 8) go(32608, 32714, 8) is(32608, 32713, 8)",
    );
    quiet(&complaints);
}
