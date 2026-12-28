// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Pits of Inferno: fires, levers, the maze, the thrones and what goes back.

use super::*;

const PITS: &str = "local P = 'U7_9.ThePitsOfInferno.'
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end ";

fn begin() -> Game {
    start()
}

fn step(game: &Game, source: &str) {
    game.fight(&format!("{PITS}{source}"));
}

fn pull_at(game: &mut Game, x: u16, y: u16, z: u8) {
    let lever = Position::new(x, y, z);
    game.stand_beside(lever);
    game.pull(lever);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_way_down_and_the_five_ways() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(32791, 32327, 10)) me:teleport(at(32791, 32328, 10)) is(32791, 32327, 10)
        assert(me:give(2836)) me:teleport(at(32791, 32328, 10)) is(32791, 32331, 10)
        me:teleport(at(32791, 32330, 10)) is(32791, 32327, 10) me:set_health(10)",
    );
    let well = Position::new(32_805, 32_319, 11);
    game.stand_beside(well);
    game.use_at(well, 1_924, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:health() == me:max_health()) me:set_health(10)",
    );
    game.use_at(well, 1_924, UseOn::Itself { window: 1 });
    step(&game, "assert(me:health() < 100000)");

    pull_at(&mut game, 32_800, 32_339, 11);
    step(&game, "assert(has(622, 32801, 32336, 11))");
    game.lay(2_886, 7, Position::new(32_800, 32_339, 11));
    pull_at(&mut game, 32_800, 32_339, 11);
    step(
        &game,
        "assert(has(5770, 32801, 32336, 11)) team[2]:teleport(at(32801, 32336, 11))",
    );
    game.pass(601);
    step(
        &game,
        "assert(has(622, 32801, 32336, 11) and has(2772, 32800, 32339, 11)) is(32800, 32336, 11, team[2])",
    );

    step(&game, "me:set_vocation(5)");
    // The first and the third field of fire, for who belongs there and for who
    // does not.
    step(
        &game,
        "me:set_health(me:max_health()) local full = me:health()
        me:teleport(at(32830, 32340, 11)) assert(math.abs(full - me:health() - 300) <= 6, me:health())
        me:set_health(full) me:teleport(at(32835, 32329, 11))
        assert(full - me:health() >= 494 and full - me:health() <= 600, me:health()) me:set_health(full)",
    );
    for (x, y, wall) in [
        (32_820, 32_321, 32_831),
        (32_820, 32_345, 32_833),
        (32_847, 32_339, 32_835),
        (32_847, 32_327, 32_837),
    ] {
        pull_at(&mut game, x, y, 10);
        step(&game, &format!("assert(not has(6288, {wall}, 32333, 11))"));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn sixteen_levers_in_order_and_all_goes_back() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let levers = [
        (32_874, 32_334, 12),
        (32_891, 32_328, 14),
        (32_843, 32_352, 14),
        (32_889, 32_349, 15),
        (32_887, 32_330, 12),
        (32_846, 32_318, 12),
        (32_887, 32_355, 13),
        (32_853, 32_359, 14),
        (32_843, 32_359, 12),
        (32_847, 32_332, 13),
        (32_886, 32_337, 13),
        (32_874, 32_365, 13),
        (32_850, 32_366, 13),
        (32_859, 32_364, 13),
        (32_874, 32_354, 14),
        (32_848, 32_335, 12),
    ];
    pull_at(&mut game, 32_820, 32_321, 10);
    let flip = |game: &mut Game, index: usize| {
        let (x, y, z) = levers[index];
        pull_at(game, x, y, z);
        game.types_at(Position::new(x, y, z)).contains(&2_773)
    };
    assert!(!flip(&mut game, 1), "the second before the first");
    assert!(!flip(&mut game, 15), "the last before the others");
    assert!(flip(&mut game, 0));
    // Whoever takes too long begins again.
    game.pass(901);
    assert!(!flip(&mut game, 1));
    for index in 0..15 {
        assert!(flip(&mut game, index), "{index}");
        game.pass(5);
    }
    step(&game, "assert(has(1791, 32851, 32333, 12))");
    assert!(flip(&mut game, 15));
    step(
        &game,
        "assert(not has(1791, 32851, 32333, 12) and not has(1791, 32852, 32333, 12))
        assert(not has(6288, 32831, 32333, 11))
        me:teleport(at(32852, 32333, 12)) assert(me:quest(P .. 'ShortcutLeverDoor') == 1)",
    );
    game.pass(901);
    step(
        &game,
        "is(32850, 32333, 12) assert(has(1791, 32851, 32333, 12) and has(1791, 32852, 32333, 12))
        assert(has(6288, 32831, 32333, 11) and has(2772, 32820, 32321, 10))
        assert(has(2772, 32874, 32334, 12) and has(2772, 32848, 32335, 12))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bridges_ladders_and_stones_of_the_maze() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "team[2]:teleport(at(32854, 32326, 11)) assert(has(1771, 32851, 32309, 11) and not has(4797, 32851, 32309, 11))
        me:teleport(at(32851, 32309, 11)) team[2]:teleport(at(32854, 32327, 11)) is(32852, 32310, 11)
        assert(has(21477, 32851, 32309, 11) and has(4797, 32851, 32309, 11))",
    );
    step(
        &game,
        "team[2]:teleport(at(32854, 32326, 11)) me:teleport(at(32851, 32309, 11))",
    );
    game.pull(Position::new(32_851, 32_308, 11));
    step(&game, "assert(not has(389, 32860, 32313, 11))");
    pull_at(&mut game, 32_862, 32_312, 11);
    step(
        &game,
        "assert(has(1771, 32861, 32305, 11)) me:teleport(at(32860, 32313, 11))",
    );
    game.pass(901);
    step(
        &game,
        "assert(has(1771, 32861, 32305, 11) and not has(389, 32860, 32313, 11), 'someone is in there')
        me:teleport(at(32854, 32323, 11))",
    );
    game.pass(61);
    step(
        &game,
        "assert(has(21477, 32861, 32305, 11) and has(389, 32860, 32313, 11))
        assert(has(2772, 32851, 32308, 11) and has(2772, 32862, 32312, 11))
        me:teleport(at(32906, 32287, 12)) assert(has(5542, 32854, 32321, 11) and has(430, 32906, 32287, 12))
        me:teleport(at(32905, 32287, 12)) assert(not has(5542, 32854, 32321, 11) and has(431, 32906, 32287, 12))
        me:teleport(at(32834, 32310, 9)) is(32841, 32323, 9)",
    );
    pull_at(&mut game, 32_853, 32_318, 9);
    step(&game, "assert(not has(1791, 32852, 32319, 9))");
    pull_at(&mut game, 32_850, 32_268, 10);
    step(
        &game,
        "assert(not has(1791, 32849, 32282, 10)) me:teleport(at(32848, 32277, 9))
        assert(has(1791, 32849, 32282, 10) and has(2772, 32850, 32268, 10))
        me:teleport(at(32842, 32275, 9)) is(32842, 32275, 10)
        me:teleport(at(32826, 32273, 11)) is(32826, 32273, 12) assert(has(1772, 32826, 32274, 11))",
    );
    pull_at(&mut game, 32_826, 32_263, 12);
    step(
        &game,
        "assert(not has(1772, 32826, 32274, 11)) me:teleport(at(32826, 32273, 11)) assert(has(1772, 32826, 32274, 11))",
    );
    game.pass(601);
    step(
        &game,
        "assert(not has(1772, 32826, 32274, 11) and has(1791, 32852, 32319, 9) and has(2772, 32853, 32318, 9))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn seven_thrones_and_their_barriers() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let thrones = [
        ("Infernatil", "32909, 32207, 15", "32909, 32211, 15"),
        ("Tafariel", "32757, 32243, 15", "32761, 32243, 15"),
        ("Verminor", "32840, 32324, 15", "32840, 32327, 15"),
        ("Apocalypse", "32875, 32264, 15", "32875, 32267, 15"),
        ("Bazir", "32717, 32381, 13", "32745, 32385, 15"),
        ("Ashfalor", "32839, 32305, 15", "32839, 32310, 15"),
        ("Pumin", "32785, 32275, 15", "32785, 32279, 15"),
    ];
    step(
        &game,
        "me:set_quest(P .. 'ThronePumin', 8) me:teleport(at(32732, 32265, 15)) me:teleport(at(32732, 32264, 15)) is(32732, 32265, 15)
        me:set_quest(P .. 'ThronePumin', 9) me:teleport(at(32732, 32264, 15)) is(32786, 32308, 15)",
    );
    for (index, (lord, throne, out)) in thrones.into_iter().enumerate() {
        let barrier = format!("32824, {}, 12", 32_230 - index);
        let before = format!("32824, {}, 12", 32_231 - index);
        step(
            &game,
            &format!(
                "me:teleport(at({before})) me:teleport(at({barrier})) is({before})
                me:teleport(at({throne})) is({throne})
                assert(me:quest(P .. 'Throne{lord}') == ('{lord}' == 'Pumin' and 10 or 1))
                assert(me:quest(P .. 'ShortcutHubDoor') == 1)
                me:teleport(at({before})) me:teleport(at({throne})) is({out})
                me:teleport(at({barrier})) is({barrier})"
            ),
        );
    }
    pull_at(&mut game, 32_915, 32_215, 15);
    step(
        &game,
        "assert(has(410, 32912, 32209, 15)) me:teleport(at(32912, 32209, 15))",
    );
    pull_at(&mut game, 32_915, 32_215, 15);
    step(&game, "assert(has(21477, 32912, 32209, 15))");

    // The maze of Bazir and what comes after it.
    step(
        &game,
        "assert(not has(1949, 32816, 32345, 13)) assert(world.around(at(32816, 32345, 13), 1))",
    );
    pull_at(&mut game, 32_821, 32_341, 13);
    step(&game, "is(32806, 32328, 15)");
    pull_at(&mut game, 32_821, 32_346, 13);
    step(
        &game,
        "assert(has(1949, 32816, 32345, 13)) me:teleport(at(32816, 32345, 13)) is(32767, 32366, 15)
        me:teleport(at(32745, 32383, 15)) is(32745, 32394, 14) me:teleport(at(32740, 32392, 14))",
    );
    let mirror = Position::new(32_739, 32_392, 14);
    game.use_at(mirror, 6_433, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(not has(6433, 32739, 32392, 14) and has(6433, 32739, 32391, 14))",
    );
    game.use_at(mirror, 2_634, UseOn::Itself { window: 1 });
    step(
        &game,
        "is(32712, 32392, 13) assert(has(6433, 32739, 32392, 14))",
    );
    game.pass(601);
    step(
        &game,
        "assert(not has(1949, 32816, 32345, 13) and has(2772, 32821, 32346, 13) and has(2772, 32821, 32341, 13))",
    );
    quiet(&complaints);
}
