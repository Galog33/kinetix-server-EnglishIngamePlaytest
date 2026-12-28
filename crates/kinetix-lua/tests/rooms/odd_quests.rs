// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Small quests of one or two places each: levers, wells, flasks and cells.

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
fn odd_levers() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Hellgate: the bridge is down, goes up with who stands on it, and comes back.
    let lever = Position::new(32_625, 31_698, 11);
    step(
        &game,
        "for x = 32627, 32629 do assert(has(5770, x, 31699, 10), x .. ' ' .. table.concat(world.tile(at(x, 31699, 10)):types(), ' ')) end go(32628, 31699, 10, team[2])",
    );
    game.stand_beside(lever);
    game.pass(1);
    game.use_at(lever, 2_772, UseOn::Itself { window: 1 });
    step(
        &game,
        "for x = 32627, 32629 do assert(has(622, x, 31699, 10), x .. ' ' .. table.concat(world.tile(at(x, 31699, 10)):types(), ' ')) end is(32630, 31699, 10, team[2])",
    );
    game.pass(1);
    game.use_at(lever, 2_773, UseOn::Itself { window: 1 });
    step(
        &game,
        "for x = 32627, 32629 do assert(has(5770, x, 31699, 10), 'bridge back') end",
    );

    // The Serpentine Tower: the lamp and then the lever.
    let lamp = Position::new(33_151, 32_861, 7);
    let top = *game.types_at(lamp).last().unwrap();
    step(
        &game,
        "go(33151, 32862, 7) assert(me:position().y == 32862, tostring(me:position()))",
    );
    game.pass(1);
    game.use_at(lamp, top, UseOn::Itself { window: 1 });
    step(&game, "assert(not has(1345, 33151, 32866, 8), 'lamp') ");
    touch(&mut game, 33_152, 32_866, 8, 2_772);
    step(
        &game,
        "for x = 33148, 33149 do for y = 32867, 32868 do assert(not has(2129, x, y, 9), 'magic walls') end end go(33148, 32867, 9)",
    );
    touch(&mut game, 33_152, 32_866, 8, 2_773);
    step(
        &game,
        "assert(has(2129, 33148, 32867, 9), 'walls back') go(33151, 32866, 8)",
    );
    game.pass(5 * 60);
    step(
        &game,
        "assert(has(1345, 33151, 32866, 8), 'wall back') is(33150, 32866, 8)",
    );

    touch(&mut game, 33_172, 31_896, 8, 2_772);
    step(&game, "assert(not has(1772, 33171, 31897, 8), 'stone')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn odd_finds() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Deeper Banuta: the crest in the well opens the three ways.
    let well = Position::new(32_887, 32_633, 11);
    step(
        &game,
        "me:forget_quest('BanutaSecretTunnel.DeeperBanutaShortcut') me:hand(9606, 2) go(32886, 32632, 11) go(32888, 32632, 11) assert(me:position() ~= at(32892, 32632, 11))",
    );
    for left in [1, 1] {
        game.stand_beside(well);
        game.pass(1);
        game.use_with(9_606, well, 2_084);
        step(&game, &format!("carries(9606, {left})"));
    }
    was_told(&game, "already discovered");
    step(
        &game,
        "go(32888, 32632, 11) is(32892, 32632, 11) go(32890, 32632, 11) is(32886, 32632, 11) go(32858, 32667, 8) is(32857, 32667, 9)",
    );

    // A cell of the Hive, once a week.
    let cell = Position::new(33_480, 31_196, 7);
    for _ in 0..2 {
        game.stand_beside(cell);
        game.pass(1);
        game.use_at(cell, 12_937, UseOn::Itself { window: 1 });
        step(&game, "carries(14172, 1)");
    }
    was_told(&game, "cell is empty");

    // The Exterminator, and what else the flask takes.
    let water = Position::new(32_306, 31_821, 9);
    step(
        &game,
        "q('U8_1.TibiaTales.TheExterminator', 0) me:hand(135, 1)",
    );
    game.stand_beside(water);
    for (before, kind) in [(0, 135), (1, 2_874)] {
        step(
            &game,
            &format!("q('U8_1.TibiaTales.TheExterminator', {before})"),
        );
        game.pass(1);
        game.use_with(135, water, 622);
        step(&game, &format!("carries({kind}, 1)"));
    }
    step(
        &game,
        "told(2, 'U8_1.TibiaTales.TheExterminator') me:hand(135, 1)",
    );
    let here = game.position();
    game.lay(2_127, 1, here);
    game.use_with(135, here, 2_127);
    step(&game, "carries(107, 1)");

    // The ectoplasm of a ghost.
    step(
        &game,
        "me:hand(4852, 1) q('U7_6.ExplorerSociety.TheEctoplasm', 45) q('U7_6.ExplorerSociety.QuestLine', 45)",
    );
    game.lay(4_094, 1, here);
    game.use_with(4_852, here, 4_094);
    step(
        &game,
        "carries(4853, 1) told(46, 'U7_6.ExplorerSociety.TheEctoplasm')",
    );
    quiet(&complaints);
}
