// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Upper Roshamuul: dreams, mines, cistern, tea and bottles.

use super::*;

const HELPERS: &str = "local dreams = include('quests/upper_roshamuul')
    local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function state(name, value) local now = dreams.get(me, name) assert(now == value, name .. ' ' .. now) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local function has(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return end end error('no ' .. name) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// The dice of the scripts always fall on this many hundredths.
fn luck(game: &Game, percent: u32) {
    game.fight(&format!(
        "KEPT_RANDOM = KEPT_RANDOM or math.random
         math.random = function(a, b) if not a then return {percent} / 100 end if not b then a, b = 1, a end return a + math.floor((b - a) * {percent} / 100) end"
    ));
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

fn use_on(game: &mut Game, item: u16, name: &str) {
    let named = game.world.borrow().creatures_named(&name.to_lowercase());
    let here = game.position();
    let id = named
        .into_iter()
        .find(|&id| {
            let world = game.world.borrow();
            let at = world.creature(id).unwrap().position();
            at.z == here.z && at.x.abs_diff(here.x) <= 1 && at.y.abs_diff(here.y) <= 1
        })
        .unwrap();
    game.use_carried(item, UseOn::Creature(id));
}

/// Uses something the player carries on something else in the open backpack.
fn use_together(game: &mut Game, item: u16, on: u16) {
    let index = game.number(&format!(
        "(function() for number, one in ipairs(me:worn(3):contents()) do if one:type() == {on} then return number - 1 end end error('not in there') end)()"
    ));
    let index = u8::try_from(index).unwrap();
    let on = UseOn::Thing {
        spot: Spot::Window { window: 0, index },
        stack: index,
        type_id: on,
    };
    game.use_carried(item, on);
}

#[test]
#[ignore = "needs the content and the map"]
fn broken_dreams_are_mended_in_the_faces() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "dreams.set(me, 'Mend', 1) me:hand(20029, 5) go(33680, 32362, 7)",
    );
    luck(&game, 10);
    game.use_with(20_029, place(33_680, 32_363, 7), 20_032);
    step(&game, "carries(20029, 4) state('MendCount', 0)");
    luck(&game, 90);
    game.use_with(20_029, place(33_680, 32_363, 7), 20_032);
    step(
        &game,
        "carries(20029, 3) state('MendCount', 1) assert(#world.creatures_named('Shimmying Butterfly') == 1)",
    );
    // It rests for three minutes.
    game.use_with(20_029, place(33_680, 32_363, 7), 20_032);
    step(&game, "carries(20029, 3)");
    for _ in 0..2 {
        game.later(181);
        game.use_with(20_029, place(33_680, 32_363, 7), 20_032);
    }
    step(
        &game,
        "carries(20029, 1) assert(dreams.is_done(me, 'Mend')) assert(dreams.report(me, 'Mend')) state('Mend', 2)",
    );
    // The pond shows the way to the chest, once.
    step(&game, "go(33719, 32396, 7)");
    game.use_at(
        place(33_719, 32_397, 7),
        20_316,
        UseOn::Itself { window: 1 },
    );
    step(&game, "is(33686, 32398, 6)");
    game.use_at(place(33_685, 32_397, 6), 2_472, UseOn::Itself { window: 1 });
    step(&game, "carries(20139, 2) state('Mend', 0)");
    game.use_at(place(33_685, 32_397, 6), 2_472, UseOn::Itself { window: 1 });
    step(
        &game,
        "carries(20139, 2) go(33687, 32397, 6) is(33718, 32398, 7) assert(not dreams.may_take(me, 'Mend'))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bad_dreams_sleep_to_the_song() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "dreams.set(me, 'Soothe', 1) me:hand(20048) go(33735, 32291, 6)",
    );
    luck(&game, 20);
    let river = place(33_735, 32_290, 6);
    for _ in 0..5 {
        game.use_with(20_048, river, 20_137);
    }
    step(&game, "carries(20030, 5) carries(20048, 1)");
    luck(&game, 1);
    game.use_with(20_048, river, 20_137);
    step(&game, "carries(20048, 0) carries(20050, 0)");
    for (x, y, z) in [
        (33_712, 32_274, 7),
        (33_682, 32_375, 6),
        (33_633, 32_386, 7),
    ] {
        step(&game, &format!("go({x}, {y}, {z})"));
        game.use_at(place(x, y, z), 20_132, UseOn::Itself { window: 1 });
    }
    game.use_at(
        place(33_633, 32_386, 7),
        20_132,
        UseOn::Itself { window: 1 },
    );
    step(
        &game,
        "me:worn(5):remove() assert(world.monster('Bad Dream', me:position():offset(1, 0)))",
    );
    use_on(&mut game, 20_030, "Bad Dream");
    step(&game, "carries(20030, 5)");
    step(
        &game,
        "assert(me:give(20050)) assert(me:worn(5):type() == 20050)",
    );
    for count in 1..=5 {
        if count > 1 {
            step(
                &game,
                "assert(world.monster('Bad Dream', me:position():offset(1, 0)))",
            );
        }
        use_on(&mut game, 20_030, "Bad Dream");
        step(&game, &format!("state('SootheCount', {count})"));
    }
    step(
        &game,
        "go(33686, 32419, 7) go(33686, 32417, 7) is(33686, 32419, 7) assert(dreams.report(me, 'Soothe')) go(33686, 32417, 7) is(33687, 32400, 6)",
    );
    game.use_at(place(33_688, 32_400, 6), 2_435, UseOn::Itself { window: 1 });
    step(
        &game,
        "carries(20138, 3) go(33687, 32397, 6) is(33686, 32419, 7)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn ancient_dreams_are_taken_from_the_rock() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "go(33690, 32349, 7)");
    game.use_at(place(33_689, 32_349, 7), 2_473, UseOn::Itself { window: 1 });
    game.use_at(place(33_689, 32_349, 7), 2_473, UseOn::Itself { window: 1 });
    step(&game, "carries(20049, 1)");
    step(&game, "local here = at(33668, 32372, 8) go(33668, 32372, 8)
        assert(world.tile(at(33668, 32371, 8)):item(20051) or world.create(20051, 1, at(33668, 32371, 8)))
        assert(world.create(20095, 1, at(33667, 32372, 8)))");
    luck(&game, 10);
    let rock = place(33_668, 32_371, 8);
    game.use_with(20_049, rock, 20_051);
    step(&game, "carries(20047, 0)");
    for count in 1..=9 {
        game.use_at(
            place(33_667, 32_372, 8),
            20_095,
            UseOn::Itself { window: 1 },
        );
        game.use_with(20_049, rock, 20_051);
        step(
            &game,
            &format!("carries(20047, {count}) assert(world.tile(at(33668, 32371, 8)):item(20128))"),
        );
        step(
            &game,
            "world.tile(at(33668, 32371, 8)):item(20128):become(20051) world.tile(at(33667, 32372, 8)):item(20096):become(20095)",
        );
    }
    step(&game, "carries(20049, 0)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_cistern_flows_again() {
    let (mut game, complaints, _guard) = begin();
    // Its stairs lead anywhere.
    step(
        &game,
        "go(33670, 32268, 8) go(33669, 32268, 8) is(33668, 32274, 10) go(33675, 32274, 11) is(33668, 32274, 10)",
    );
    step(
        &game,
        "dreams.set(me, 'Waters', 1) me:hand(20141) go(33676, 32276, 8)",
    );
    game.use_at(place(33_677, 32_276, 8), 9_110, UseOn::Itself { window: 1 });
    step(&game, "go(33675, 32281, 8)");
    game.use_at(place(33_676, 32_281, 8), 9_110, UseOn::Itself { window: 1 });
    step(
        &game,
        "state('Wheels', 3) go(33674, 32275, 11) go(33675, 32274, 11) is(33674, 32275, 11) go(33700, 32262, 8)",
    );
    game.use_at(place(33_699, 32_262, 8), 9_110, UseOn::Itself { window: 1 });
    step(
        &game,
        "state('Wheels', 7) go(33675, 32274, 11) is(33693, 32266, 10) assert(#world.creatures_named('Shiversleep') == 3)",
    );
    for count in 1..=3 {
        step(
            &game,
            "local sleeper = world.creatures_named('Shiversleep')[1] sleeper:teleport(me:position():offset(1, 0))",
        );
        use_on(&mut game, 20_141, "Shiversleep");
        step(
            &game,
            &format!(
                "assert(#world.creatures_named('Shiversleep') == {})",
                3 - count
            ),
        );
    }
    step(&game, "go(33680, 32271, 10) is(33682, 32272, 11)");
    game.use_at(
        place(33_682, 32_271, 11),
        4_285,
        UseOn::Itself { window: 1 },
    );
    step(
        &game,
        "carries(20139, 1) state('Waters', 2) go(33682, 32273, 11) is(33675, 32304, 7)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn spines_give_way_to_the_pendulum() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "me:hand(20141) go(33682, 32264, 9) for _, kind in ipairs({ 20191, 20192, 20193 }) do local spine = world.tile(at(33682, 32263, 9)):item(kind) if spine then spine:remove() end end assert(world.create(20191, 1, at(33682, 32263, 9)))",
    );
    let spine = place(33_682, 32_263, 9);
    game.use_at(spine, 20_191, UseOn::Itself { window: 1 });
    game.use_with(20_141, spine, 20_191);
    step(
        &game,
        "assert(world.tile(at(33682, 32263, 9)):item(20191) == nil)",
    );
    game.live(61_000);
    step(&game, "assert(world.tile(at(33682, 32263, 9)):item(20191))");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_cup_of_tea_for_morax() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "go(33736, 32296, 6)");
    game.use_at(
        place(33_737, 32_296, 6),
        20_186,
        UseOn::Itself { window: 1 },
    );
    quiet(&complaints);
    step(&game, "carries(20190, 1) go(33712, 32417, 7)");
    game.use_at(
        place(33_712, 32_418, 7),
        20_186,
        UseOn::Itself { window: 1 },
    );
    step(&game, "carries(20189, 1) go(33674, 32279, 11)");
    game.use_at(
        place(33_674, 32_280, 11),
        20_186,
        UseOn::Itself { window: 1 },
    );
    step(&game, "carries(20094, 1)");
    game.live(1_000);
    game.use_from(Spot::Body(3), 0, 2_854, UseOn::Itself { window: 0 });
    use_together(&mut game, 20_190, 20_094);
    step(
        &game,
        "carries(20094, 0) carries(20210, 1) go(33735, 32291, 6)",
    );
    use_together(&mut game, 20_189, 20_210);
    step(&game, "carries(20189, 1)");
    game.use_with(20_210, place(33_735, 32_290, 6), 20_137);
    use_together(&mut game, 20_189, 20_210);
    step(&game, "carries(20189, 0) go(33581, 32367, 5)");
    game.use_at(
        place(33_580, 32_367, 5),
        20_091,
        UseOn::Itself { window: 1 },
    );
    step(&game, "is(33627, 32344, 6) state('Tea', 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn eleven_bottles_lead_to_the_first_mate() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "me:hand(3483) me:hand(3457) dreams.set(me, 'Bottles', 2 ^ 11 - 2)",
    );
    // One of the eleven floats today; the first is put there to be caught.
    step(
        &game,
        "assert(world.tile(at(33497, 32567, 7)):item(20168) or world.create(20168, 1, at(33497, 32567, 7))) go(33497, 32569, 7)",
    );
    luck(&game, 10);
    game.use_with(3_483, place(33_497, 32_567, 7), 20_168);
    step(&game, "state('Bottles', 2 ^ 11 - 1) go(33677, 32512, 7)");
    let on = game.number("world.tile(at(33677, 32511, 7)):top_item() and world.tile(at(33677, 32511, 7)):top_item():type() or world.tile(at(33677, 32511, 7)):types()[1]");
    let on = u16::try_from(on).unwrap();
    game.use_with(3_457, place(33_677, 32_511, 7), on);
    quiet(&complaints);
    step(
        &game,
        "state('FirstMate', 1) carries(2819, 2) has('Nevermending Story')",
    );
    quiet(&complaints);
}
