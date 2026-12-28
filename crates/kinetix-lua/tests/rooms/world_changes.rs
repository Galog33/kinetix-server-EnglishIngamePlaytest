// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The mage in his tower in Zao and the one below Edron.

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
fn mages_tower_opens_and_falls() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.pass(1);
    step(
        &game,
        "there('Energized Raging Mage', 0) assert(not has(10840, 33143, 31527, 2), 'portal') world.set_data('mages_tower.yielothax', nil)",
    );
    game.wait(8 * 3_600_000);
    step(&game, "there('Energized Raging Mage', 1) assert(has(10840, 33143, 31527, 2), 'portal')
        go(33141, 31530, 2) go(33142, 31531, 2, team[2]) go(33143, 31527, 2, team[3]) is(32942, 31594, 8, team[3]) go(33142, 31529, 3, team[3])");
    game.hit("Energized Raging Mage", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "fall('Energized Raging Mage') there('Energized Raging Mage', 1) there('Raging Mage', 0) world.set_data('mages_tower.yielothax', 1999) world.monster('Yielothax', at(33144, 31531, 2))",
    );
    game.hit("Yielothax", 100, "COMBAT_PHYSICALDAMAGE");
    step(&game, "assert(world.data('mages_tower.yielothax') == 2000) assert(me:data('quests.mages_tower.yielothax') == 1, 'mine') me:set_data('quests.mages_tower.yielothax', 250) fall('Energized Raging Mage') there('Energized Raging Mage', 0) there('Raging Mage', 1) is(33142, 31529, 3, team[2])
        go(33142, 31531, 2, team[3]) assert(team[3]:position().z == 3) is(33141, 31530, 2)");
    game.hit("Raging Mage", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "assert(me:data('quests.mages_tower.yielothax') == nil) fall('Raging Mage') there('Raging Mage', 0)",
    );
    game.pass(301);
    step(&game, "assert(not has(10840, 33143, 31527, 2), 'closed')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn masters_voice_waves() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Nearly all of the slime is gone already, all but one piece.
    step(
        &game,
        "local kept me:hand(12077) for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do local piece = tile and tile:item(kind) if piece then me:set_data('test.slime', (me:data('test.slime') or 0) + 1) end end end end math.random = function(one, two) return two and one or 1 end",
    );
    let slime = game.number("me:data('test.slime')");
    assert!(slime > 300, "{slime} pieces");
    for _ in 0..slime {
        step(
            &game,
            "for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do if tile and tile:item(kind) then go(x, y, 9) me:set_data('test.kind', kind) return end end end end",
        );
        let here = game.position();
        let kind = game.number("me:data('test.kind')").try_into().unwrap();
        game.later(6);
        game.use_with(12_077, here, kind);
    }
    for wave in 1..=20 {
        step(
            &game,
            &format!(
                "local many = count('Diamond Servant') assert(many > 20, many .. ' servants in wave {wave}') fall('Diamond Servant')"
            ),
        );
    }
    step(
        &game,
        "there('Diamond Servant', 0) there('Mad Mage', 1) fall('Mad Mage')",
    );
    game.pass(2);
    step(
        &game,
        "local again = 0 for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do if tile and tile:item(kind) then again = again + 1 end end end end assert(again == me:data('test.slime'), again)",
    );
    quiet(&complaints);
}
