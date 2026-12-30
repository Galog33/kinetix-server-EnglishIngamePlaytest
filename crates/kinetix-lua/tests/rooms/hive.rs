// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The war against the hive: its missions, its gates and its days.

use super::*;

const HELPERS: &str = "local hive = include('quests/hive')
    local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function done(name, amount) local now = me:quest('U9_4.TheHive.' .. name .. 'Count') assert(now == amount, name .. ' ' .. now) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local function on_tile(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function has(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return end end error('no ' .. name) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn begin() -> (Game, Complaints, DefaultGuard) {
    let mut game = start();
    game.pass(1);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(100000000) one:set_health(100000000) end me:hand(2854)",
    );
    let (complaints, guard) = Complaints::listen();
    (game, complaints, guard)
}

fn quiet(complaints: &Complaints) {
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

fn place(x: u16, y: u16, z: u8) -> Position {
    Position { x, y, z }
}

/// Brings one here and uses something on it.
fn use_on(game: &mut Game, item: u16, name: &str) {
    step(
        game,
        &format!("assert(world.monster('{name}', me:position():offset(1, 0)), 'no room')"),
    );
    let named = game.world.borrow().creatures_named(&name.to_lowercase());
    let beside = game.position();
    let id = named
        .into_iter()
        .find(|&id| {
            let world = game.world.borrow();
            let at = world.creature(id).unwrap().position();
            at.z == beside.z && at.x.abs_diff(beside.x) <= 1 && at.y.abs_diff(beside.y) <= 1
        })
        .unwrap();
    game.use_carried(item, UseOn::Creature(id));
}

#[test]
#[ignore = "needs the content and the map"]
fn missions_are_done_with_what_orockle_gives() {
    let (mut game, complaints, _guard) = begin();
    // Antennae: each only once.
    step(
        &game,
        "hive.take(me, 'Blind') carries(13974, 1) go(33533, 31291, 6) is(33533, 31291, 6)",
    );
    game.use_with(13_974, place(33_532, 31_290, 6), 13_295);
    step(&game, "done('Blind', 1)");
    game.use_with(13_974, place(33_532, 31_290, 6), 13_295);
    step(&game, "done('Blind', 1) carries(13974, 1)");
    // Blobs, from afar.
    step(&game, "hive.take(me, 'Digestion') go(33520, 31275, 7)");
    for count in 1..=7 {
        use_on(&mut game, 13_976, "Floor Blob");
        step(&game, &format!("done('Digestion', {count})"));
    }
    step(
        &game,
        "assert(hive.is_done(me, 'Digestion')) carries(13976, 1)",
    );
    // Acid.
    step(
        &game,
        "hive.take(me, 'Acid') carries(14052, 8) world.create(13865, 1, me:position():offset(0, 1))",
    );
    let corpse = u16::try_from(game.number("me:position().y + 1")).unwrap();
    let x = u16::try_from(game.number("me:position().x")).unwrap();
    game.use_with(14_052, place(x, corpse, 7), 13_865);
    step(&game, "carries(14052, 7) carries(14053, 1)");
    game.use_carried(14_253, UseOn::Itself { window: 1 });
    step(
        &game,
        "carries(14255, 1) assert(#world.creatures_named('Swarmer Hatchling') == 1)",
    );
    use_on(&mut game, 14_053, "Swarmer Hatchling");
    step(&game, "done('Acid', 1) carries(14053, 0)");
    game.live(32_000);
    step(&game, "carries(14253, 1)");
    // Guards.
    step(
        &game,
        "hive.take(me, 'Kill') assert(world.monster('Kollos', me:position():offset(1, 0)))",
    );
    game.hit("Kollos", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "for _, one in ipairs(world.creatures_named('Kollos')) do if #one:hurt_by() > 0 then one:hurt(one:health()) end end",
    );
    step(&game, "done('Kill', 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn pores_and_crystals_grow_again() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "hive.take(me, 'Disable') go(33543, 31274, 7) assert(on_tile(14064, 33542, 31274, 7))",
    );
    game.use_with(14_051, place(33_542, 31_274, 7), 14_064);
    step(&game, "done('Disable', 1) assert(on_tile(14065, 33542, 31274, 7))
        for _, one in ipairs(world.tile(at(33542, 31274, 7)):creatures()) do error('still there') end");
    game.live(62_000);
    step(&game, "assert(on_tile(14064, 33542, 31274, 7))");
    step(
        &game,
        "hive.take(me, 'Break') go(33546, 31212, 7) world.create(13870, 1, at(33546, 31213, 7))",
    );
    game.use_with(14_054, place(33_546, 31_213, 7), 13_870);
    step(&game, "carries(14055, 1) carries(14054, 0)");
    game.use_with(14_055, place(33_546, 31_211, 7), 14_074);
    step(
        &game,
        "done('Break', 1) carries(14054, 1) assert(on_tile(14075, 33546, 31211, 7))",
    );
    game.live(301_000);
    step(&game, "assert(on_tile(14074, 33546, 31211, 7))");
    step(&game, "world.create(13870, 1, at(33546, 31213, 7))");
    game.use_with(14_054, place(33_546, 31_213, 7), 13_870);
    game.live(121_000);
    step(&game, "carries(14055, 0) carries(14054, 1)");
    quiet(&complaints);
}

/// Uses a gate from one side and tells whether the other was reached.
fn crosses(game: &mut Game, from: (u16, u16, u8), gate: (u16, u16, u8), type_id: u16) -> bool {
    step(
        game,
        &format!("go({}, {}, {}) is({0}, {1}, {2})", from.0, from.1, from.2),
    );
    game.now += 2_000;
    game.use_at(
        place(gate.0, gate.1, gate.2),
        type_id,
        UseOn::Itself { window: 1 },
    );
    let (x, y) = (
        u32::from(gate.0) * 2 - u32::from(from.0),
        u32::from(gate.1) * 2 - u32::from(from.1),
    );
    game.number(&format!(
        "me:position() == at({x}, {y}, {}) and 1 or 0",
        gate.2
    )) == 1
}

#[test]
#[ignore = "needs the content and the map"]
fn gates_open_with_the_days_and_with_pheromone() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "assert(hive.stage() == 1) assert(on_tile(13279, 33531, 31230, 7) and on_tile(13291, 33557, 31225, 7) and on_tile(13279, 33567, 31242, 7))",
    );
    assert!(!crosses(
        &mut game,
        (33_531, 31_231, 7),
        (33_531, 31_230, 7),
        13_279
    ));
    assert!(
        crosses(&mut game, (33_531, 31_229, 7), (33_531, 31_230, 7), 13_279),
        "out"
    );
    assert!(!crosses(
        &mut game,
        (33_556, 31_225, 7),
        (33_557, 31_225, 7),
        13_291
    ));
    // Each gate within: in only with the pheromone, out always.
    let within: [(u16, u16, u8, i16, i16); 16] = [
        (33_495, 31_198, 1, -1, 0),
        (33_598, 31_228, 1, 1, 0),
        (33_491, 31_193, 2, -1, 0),
        (33_577, 31_221, 2, -1, 0),
        (33_492, 31_199, 3, -1, 0),
        (33_564, 31_225, 3, 0, -1),
        (33_492, 31_201, 4, -1, 0),
        (33_583, 31_220, 4, 0, -1),
        (33_534, 31_205, 5, 1, 0),
        (33_599, 31_227, 5, 1, 0),
        (33_514, 31_183, 6, 0, -1),
        (33_563, 31_228, 6, 0, -1),
        (33_484, 31_205, 7, -1, 0),
        (33_589, 31_238, 7, 0, 1),
        (33_506, 31_209, 8, 0, 1),
        (33_539, 31_199, 8, 1, 0),
    ];
    for smells in [false, true] {
        if smells {
            step(
                &game,
                "me:set_quest('U9_4.TheHive.Favour', 50) assert(hive.buy_pheromone(me)) assert(not hive.buy_pheromone(me))",
            );
        }
        for (x, y, z, dx, dy) in within {
            let side = |by: i16| {
                (
                    x.checked_add_signed(dx * by).unwrap(),
                    y.checked_add_signed(dy * by).unwrap(),
                    z,
                )
            };
            let kind = if dx == 0 { 13_279 } else { 13_291 };
            assert_eq!(
                crosses(&mut game, side(-1), (x, y, z), kind),
                smells,
                "into {x} {y} {z}"
            );
            assert!(
                crosses(&mut game, side(1), (x, y, z), kind),
                "out of {x} {y} {z}"
            );
        }
    }
    // Two hundred missions a day.
    let day = |game: &mut Game, actions: u32, stage: u32| {
        step(
            game,
            &format!("include('world_changes').counter('hive.actions').set({actions})"),
        );
        game.later(24 * 3_600);
        game.wait(24 * 3_600_000);
        game.pass(3);
        step(
            game,
            &format!(
                "assert(hive.stage() == {stage}, 'stage ' .. hive.stage()) assert(hive.actions() == 0)"
            ),
        );
    };
    day(&mut game, 199, 1);
    day(&mut game, 200, 2);
    step(
        &game,
        "assert(on_tile(13279, 33531, 31230, 7) and on_tile(13288, 33557, 31225, 7) and on_tile(13276, 33567, 31242, 7))",
    );
    day(&mut game, 0, 2);
    day(&mut game, 250, 3);
    step(&game, "assert(on_tile(13276, 33531, 31230, 7))");
    let four_days = "for _ = 1, 4 do hive.end_day() assert(hive.stage() == 3) end";
    step(&game, four_days);
    day(&mut game, 200, 2);
    day(&mut game, 200, 3);
    step(&game, four_days);
    day(&mut game, 0, 1);
    step(
        &game,
        "assert(on_tile(13279, 33531, 31230, 7) and on_tile(13291, 33557, 31225, 7))",
    );
    quiet(&complaints);
}
