// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! In Service of Yalahar: the quarters, what each mission asks for and Azerus.

use super::*;
use kinetix_core::{ItemPlace, StoredItem};

const HELPERS: &str = "local Y = 'U8_4.InServiceOfYalahar.'
    local function q(name, value) if value then me:set_quest(Y .. name, value) else return me:quest(Y .. name) end end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function go(x, y, z) me:teleport(at(x, y, z)) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn touch(game: &mut Game, x: u16, y: u16, z: u8) {
    let place = Position::new(x, y, z);
    game.stand_beside(place);
    game.pull(place);
}

#[test]
#[ignore = "needs the content and the map"]
fn yalahar_gates_plague_and_mr_west() {
    let mut game = start_with_no_quests();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Questline', 19)");
    touch(&mut game, 32_743, 31_164, 5);
    step(&game, "assert(me:position().y >= 31163) q('Questline', 20)");
    touch(&mut game, 32_743, 31_164, 5);
    step(&game, "is(32744, 31161, 5) go(32675, 31119, 7)");

    for name in ["Diseased Bill", "Diseased Dan"] {
        game.fight(&format!("world.monster('{name}', me:position())"));
        game.hit(name, 300, "COMBAT_HOLYDAMAGE");
    }
    step(
        &game,
        "assert(not me:has_begun(Y .. 'AlchemistFormula') and q('DiseasedDan') == 1)",
    );
    game.fight("world.monster('Diseased Fred', me:position())");
    game.hit("Diseased Fred", 300, "COMBAT_HOLYDAMAGE");
    step(
        &game,
        "assert(me:has_begun(Y .. 'AlchemistFormula') and q('AlchemistFormula') == 0) assert(me:give(8818))",
    );
    let here = game.position();
    game.lay(2_535, 1, here);
    game.use_with(8_818, here, 2_535);
    step(
        &game,
        "assert(q('AlchemistFormula') == 2 and me:carries(8818) == 0) q('Questline', 23)",
    );

    // The door of Mr. West, from the sewers.
    step(&game, "go(32785, 31286, 8)");
    game.pull(Position::new(32_786, 31_286, 8));
    step(&game, "is(32785, 31286, 8) q('Questline', 24)");
    game.pull(Position::new(32_786, 31_286, 8));
    step(
        &game,
        "is(32786, 31286, 8) go(32787, 31286, 8) assert(has(5287, 32786, 31286, 8)) go(32675, 31119, 7)",
    );
    game.fight("world.monster('Bandit', me:position())");
    game.hit("Bandit", 300, "COMBAT_HOLYDAMAGE");
    step(&game, "assert(q('MrWestDoor') == 0) go(32771, 31354, 5)");
    game.fight("world.monster('Bandit', me:position())");
    game.hit("Bandit", 300, "COMBAT_HOLYDAMAGE");
    step(&game, "assert(q('MrWestDoor') == 2)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn yalahar_morik_charm_quara_and_factory() {
    let mut game = start_with_no_quests();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Questline', 31)");
    touch(&mut game, 32_682, 31_242, 6);
    touch(&mut game, 32_682, 31_242, 6);
    step(
        &game,
        "assert(#world.creatures_named('Morik the Gladiator') == 1) only('Morik the Gladiator'):vanish() q('Questline', 36) assert(me:give(8822))",
    );

    let carving = Position::new(32_776, 31_062, 7);
    game.stand_beside(carving);
    game.use_with(8_822, carving, 596);
    step(
        &game,
        "assert(has(8823, 32776, 31062, 7) and me:carries(8822) == 0) assert(#world.creatures_named('Tormented Ghost') >= 2)",
    );
    for charm in [8_823, 8_824, 8_825, 8_859] {
        step(&game, "assert(q('Questline') == 36) assert(me:give(8826))");
        game.use_with(8_826, carving, charm);
    }
    step(&game, "assert(q('Questline') == 37 and q('Mission06') == 3 and me:carries(8827) == 1) assert(not has(8859, 32776, 31062, 7))
        q('Questline', 40) go(32949, 31181, 6) go(32950, 31182, 6) is(32949, 31181, 6)");
    step(&game, "me:worn(1):remove()");
    let player = game.player;
    game.world.borrow_mut().equip(
        player,
        vec![StoredItem {
            id: 77,
            place: ItemPlace::Body(1),
            type_id: 5_460,
            count: 1,
            attributes: None,
        }],
    );
    step(
        &game,
        "assert(me:worn(1), 'bare') assert(me:worn(1):type() == 5460, me:worn(1):type()) go(32950, 31182, 6) is(32950, 31181, 9) go(32675, 31119, 7)",
    );
    for (name, before) in [
        ("Inky", 40),
        ("Sharptooth", 41),
        ("Inky", 41),
        ("Splasher", 41),
    ] {
        step(
            &game,
            &format!("q('Questline', {before}) world.monster('{name}', me:position())"),
        );
        game.hit(name, 300, "COMBAT_PHYSICALDAMAGE");
    }
    step(
        &game,
        "assert(q('QuaraInky') == 1 and q('Mission07') == 4 and q('Questline') == 41)
        q('Questline', 45) assert(me:give(8828) and me:give(8829))",
    );
    let controls = Position::new(32_884, 31_248, 8);
    game.stand_beside(controls);
    game.use_with(8_828, controls, 842);
    step(
        &game,
        "assert(q('MatrixState') == 2 and q('Questline') == 46 and me:carries(8828) == 0)",
    );
    game.use_with(8_829, controls, 842);
    step(
        &game,
        "assert(q('MatrixState') == 2 and me:carries(8829) == 1)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn yalahar_golems_demons_and_rewards() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(32875, 31319, 10) go(32875, 31318, 10) is(32875, 31319, 10) assert(me:give(8775, 5))",
    );
    touch(&mut game, 32_869, 31_318, 10);
    step(&game, "assert(me:carries(8775) == 1) go(32875, 31318, 10) is(32869, 31312, 11)
        go(32876, 31319, 10) go(32876, 31318, 10) is(32876, 31319, 10) go(32872, 31312, 11) is(32875, 31321, 10)
        go(32856, 31055, 9) go(32856, 31056, 9) is(32856, 31054, 9) world.create(945, 1, at(32859, 31056, 9))
        go(32856, 31056, 9) is(32860, 31061, 9) assert(not has(945, 32859, 31056, 9)) go(32781, 31163, 14)
        q('Questline', 51) go(32781, 31162, 14) assert(q('Questline') == 52)");
    touch(&mut game, 32_778, 31_209, 7);
    step(&game, "assert(me:carries(50289) == 0) q('Questline', 53)");
    touch(&mut game, 32_778, 31_209, 7);
    touch(&mut game, 32_776, 31_204, 7);
    step(
        &game,
        "assert(me:carries(50289) == 1 and me:carries(8862) == 0 and q('Questline') == 54 and q('Mission10') == 5)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn azerus_through_his_four_waves() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let globe = Position::new(32_783, 31_166, 10);
    step(&game, "q('Questline', 50) go(32784, 31178, 9) go(32784, 31177, 9) is(32784, 31178, 9)
        q('Questline', 51) team[2]:set_quest(Y .. 'Questline', 55)
        for index = 1, 2 do team[index]:teleport(at(32784, 31177, 9)) assert(team[index]:position():distance(at(32783, 31174, 10)) <= 1) end");
    game.stand_beside(globe);
    game.pull(globe);
    game.live(2_500);
    step(&game, "assert(#world.creatures_named('Rift Worm') == 6, #world.creatures_named('Rift Worm')) local azerus = only('Azerus')
        team[3]:set_quest(Y .. 'Questline', 51) team[3]:teleport(at(32784, 31178, 9)) team[3]:teleport(at(32784, 31177, 9)) assert(team[3]:position().z == 9, tostring(team[3]:position()))
        team[2]:teleport(at(32783, 31175, 10)) assert(team[2]:position().z == 10, tostring(team[2]:position()))");
    game.hit("Azerus", 300, "COMBAT_HOLYDAMAGE");
    step(&game, "near(only('Azerus'), 100)");
    let stand = |game: &mut Game, seconds: u32| {
        for _ in 0..seconds {
            game.check("for _, one in ipairs(team) do one:set_health(one:max_health()) end");
            game.pass(1);
        }
    };
    stand(&mut game, 61);
    step(
        &game,
        "assert(#world.creatures_named('Rift Brood') > 0) none('War Golem')",
    );
    stand(&mut game, 122);
    step(
        &game,
        "assert(#world.creatures_named('War Golem') > 0 and #world.creatures_named('Rift Scythe') > 0)",
    );
    step(&game, "only('Azerus'):teleport(at(32783, 31175, 10))");
    game.hit("Azerus", 300, "COMBAT_HOLYDAMAGE");
    game.live(500);
    step(&game, "none('Azerus') none('War Golem') none('Rift Worm')
        local found
        for x = 32776, 32792 do for y = 31157, 31174 do if has(1949, x, y, 10) then found = at(x, y, 10) end end end
        assert(found, 'no way out') me:teleport(found) is(32780, 31168, 14) team[2]:teleport(at(32783, 31175, 10)) is(32784, 31178, 9, team[2])");
    game.pass(121);
    step(&game, "for x = 32776, 32792 do for y = 31157, 31174 do assert(not has(1949, x, y, 10)) end end
        team[3]:teleport(at(32784, 31178, 9)) team[3]:teleport(at(32784, 31177, 9)) assert(team[3]:position().z == 10)");
    quiet(&complaints);
}
