// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Lion's Rock: the three sacrifices, the scroll and the signs.

use super::*;

const HELPERS: &str = "local B = 'U10_70.LionsRock.'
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

/// The same, with whatever lies on top.
fn touch_top(game: &mut Game, x: u16, y: u16, z: u8) {
    let top = *game.types_at(Position::new(x, y, z)).last().unwrap();
    touch(game, x, y, z, top);
}

#[test]
#[ignore = "needs the content and the map"]
fn lions_rock_tests_and_signs() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:hand(9634) q('Questline', 0) for _, name in ipairs({ 'LionsStrength', 'LionsBeauty', 'LionsTears' }) do q('OuterSanctum.' .. name, 0) end for _, name in ipairs({ 'SnakeSign', 'LizardSign', 'ScorpionSign', 'HyenaSign', 'Message' }) do q('InnerSanctum.' .. name, 0) end go(33129, 32308, 8) go(33128, 32308, 8) is(33129, 32308, 8)",
    );
    let flower = game.reachable(21_388, Position::new(33_140, 32_330, 6), 60);
    game.stand_beside(flower);
    game.pass(1);
    game.use_at(flower, 21_388, UseOn::Itself { window: 1 });
    touch_top(&mut game, 33_137, 32_351, 6);
    touch_top(&mut game, 33_137, 32_351, 6);
    step(
        &game,
        "carries(21389, 1) carries(21466, 1) told(1, 'Questline')",
    );
    for (kind, x, y) in [
        (9_634, 33_138, 32_291),
        (21_389, 33_138, 32_369),
        (21_466, 33_154, 32_279),
    ] {
        let x = if kind == 9_634 { 33_137 } else { x };
        let stone = Position::new(x, y, 8);
        game.stand_beside(stone);
        game.pass(1);
        let top = *game.types_at(stone).last().unwrap();
        game.use_with(kind, stone, top);
        step(&game, &format!("carries({kind}, 0)"));
    }
    step(&game, "told(4, 'Questline') go(33129, 32308, 8) go(33128, 32308, 8) is(33122, 32308, 8) go(33120, 32248, 9) told(5, 'Questline') carries(21467, 1)
        go(33095, 32244, 9) go(33128, 32300, 9) go(33109, 32329, 9) go(33127, 32340, 9) told(9, 'Questline') go(33095, 32244, 9) told(9, 'Questline')");
    quiet(&complaints);
}
