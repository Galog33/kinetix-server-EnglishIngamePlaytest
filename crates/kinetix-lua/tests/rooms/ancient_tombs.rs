// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Ancient Tombs: the ways to the pharaohs and the helmet of the ancients.

use super::*;

const TOMBS: &str = "local T = 'U7_4.TheAncientTombs.'
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function log(name) return me:quest(T .. name) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{TOMBS}{source}"));
}

fn pull_at(game: &mut Game, x: u16, y: u16, z: u8) {
    let lever = Position::new(x, y, z);
    game.stand_beside(lever);
    game.pull(lever);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_coin_opens_every_tomb() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    // Nobody passes a portal without a coin, and without anyone on the flame
    // the coin stays.
    step(
        &game,
        "me:teleport(at(33083, 32570, 13)) me:teleport(at(33083, 32569, 13)) is(33083, 32570, 13)
        me:teleport(at(33098, 32817, 13))",
    );
    game.throw_down(3_042, Position::new(33_098, 32_816, 13));
    step(
        &game,
        "assert(has(3042, 33098, 32816, 13)) is(33098, 32817, 13)",
    );
    for (flame, basin, to) in [
        ((33_097, 32_816, 13), (33_098, 32_816), "33093, 32824, 13"),
        ((33_293, 32_742, 13), (33_293, 32_741), "33299, 32742, 13"),
        ((33_073, 32_590, 13), (33_073, 32_589), "33080, 32588, 13"),
        ((33_240, 32_856, 13), (33_240, 32_855), "33246, 32850, 13"),
        ((33_276, 32_553, 14), (33_276, 32_552), "33271, 32553, 14"),
        ((33_234, 32_692, 13), (33_233, 32_692), "33234, 32687, 13"),
        ((33_135, 32_683, 12), (33_135, 32_682), "33130, 32683, 12"),
        ((33_162, 32_831, 10), (33_161, 32_831), "33158, 32832, 10"),
    ] {
        let (x, y, z) = flame;
        step(&game, &format!("me:teleport(at({x}, {y}, {z}))"));
        game.throw_down(3_042, Position::new(basin.0, basin.1, z));
        step(&game, &format!("is({to})"));
    }
    step(
        &game,
        "assert(log('DefaultStart') == 1 and log('DiphtrahsTreasure') == 1 and log('MahrdisTreasure') == 1)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn portals_out_of_the_tombs() {
    let game = start();
    let (complaints, _guard) = Complaints::listen();
    // What a pharaoh left leads to his treasure once; then one is out.
    let ways = [
        (
            3_237,
            "33174, 32694, 14",
            "33182, 32714, 14",
            "33231, 32705, 8",
        ),
        (
            3_238,
            "33396, 32852, 14",
            "33174, 32934, 15",
            "33282, 32744, 8",
        ),
        (
            3_240,
            "33191, 32959, 15",
            "33126, 32591, 15",
            "33250, 32832, 8",
        ),
        (
            3_239,
            "33195, 33002, 14",
            "33145, 32665, 15",
            "33025, 32868, 8",
        ),
        (
            3_235,
            "33073, 32781, 14",
            "33041, 32774, 14",
            "33133, 32642, 8",
        ),
        (
            3_241,
            "33103, 32590, 15",
            "33349, 32827, 14",
            "33131, 32566, 8",
        ),
        (
            3_236,
            "33116, 32656, 15",
            "33186, 33012, 14",
            "33206, 32592, 8",
        ),
    ];
    for (piece, portal, treasure, out) in ways {
        step(
            &game,
            &format!(
                "me:teleport(at({portal})) is({out}) assert(me:give({piece}))
                me:teleport(at({portal})) is({treasure}) assert(me:carries({piece}) == 0)"
            ),
        );
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn switches_and_what_marks_one() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "me:set_quest(T .. 'DefaultStart', 1)");
    // Thalas: all eight within four minutes.
    let thalas = [
        (33_320, 32_682),
        (33_338, 32_702),
        (33_349, 32_680),
        (33_358, 32_701),
        (33_305, 32_734),
        (33_357, 32_749),
        (33_368, 32_763),
        (33_382, 32_786),
    ];
    for (x, y) in &thalas[..7] {
        pull_at(&mut game, *x, *y, 14);
    }
    step(
        &game,
        "me:teleport(at(33393, 32803, 14)) me:teleport(at(33393, 32802, 14)) is(33393, 32803, 14)",
    );
    pull_at(&mut game, 33_382, 32_786, 14);
    step(
        &game,
        "me:teleport(at(33393, 32803, 14)) me:teleport(at(33393, 32802, 14)) is(33367, 32805, 14)
        assert(log('ThalasTreasure') == 1) me:teleport(at(33362, 32811, 14))
        assert(me:is_ill('poison') and has(420, 33362, 32811, 14))
        me:teleport(at(33362, 32813, 14)) assert(has(419, 33362, 32811, 14)) me:cure()",
    );
    game.pass(245);
    step(
        &game,
        "assert(has(2772, 33320, 32682, 14) and has(2772, 33382, 32786, 14))
        me:teleport(at(33393, 32803, 14)) me:teleport(at(33393, 32802, 14)) is(33393, 32803, 14)",
    );
    // Dipthrah: eleven switches in any time, then the plaques in their order.
    for (x, y) in [
        (33_055, 32_487),
        (33_036, 32_507),
        (33_077, 32_507),
        (33_130, 32_489),
        (33_006, 32_563),
        (33_027, 32_530),
        (33_089, 32_514),
        (33_104, 32_514),
        (33_147, 32_524),
        (33_028, 32_588),
    ] {
        pull_at(&mut game, x, y, 13);
        game.pass(61);
    }
    step(
        &game,
        "me:teleport(at(33083, 32570, 13)) me:teleport(at(33083, 32569, 13)) is(33083, 32570, 13)",
    );
    pull_at(&mut game, 33_123, 32_599, 13);
    step(
        &game,
        "me:teleport(at(33083, 32569, 13)) is(33083, 32568, 14) assert(log('DiphtrahsTreasure') == 2)",
    );
    game.pass(1_201);
    step(
        &game,
        "assert(has(2772, 33123, 32599, 13) and has(2772, 33055, 32487, 13))",
    );
    // Morguthis: every flame.
    for flame in [
        "33252, 32703, 15",
        "33270, 32667, 15",
        "33245, 32686, 15",
        "33275, 32685, 14",
        "33279, 32682, 14",
        "33263, 32681, 14",
    ] {
        step(&game, &format!("me:teleport(at({flame}))"));
    }
    step(
        &game,
        "me:teleport(at(33263, 32669, 13)) me:teleport(at(33263, 32668, 13)) is(33263, 32669, 13)
        me:teleport(at(33269, 32698, 14)) me:teleport(at(33263, 32668, 13)) is(33163, 32694, 14)
        assert(log('MorguthisTreasure') == 2)",
    );
    // Ashmunrah: each one pulls them all.
    for (x, y) in [
        (33_176, 32_880),
        (33_182, 32_880),
        (33_175, 32_884),
        (33_183, 32_884),
        (33_176, 32_889),
        (33_181, 32_889),
    ] {
        pull_at(&mut game, x, y, 11);
    }
    step(
        &game,
        "team[2]:set_quest(T .. 'DefaultStart', 1) me:teleport(at(33179, 32890, 11)) is(33198, 32885, 11)
        assert(has(2772, 33176, 32880, 11)) team[2]:teleport(at(33179, 32889, 11))
        team[2]:teleport(at(33179, 32890, 11)) is(33179, 32889, 11, team[2])",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn riddles_and_the_helmet() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    // Plaques: the second does nothing before the first.
    let read = |game: &mut Game, x: u16, y: u16| {
        let place = Position::new(x, y, 15);
        game.stand_beside(place);
        game.use_at(place, 2_023, UseOn::Itself { window: 1 });
    };
    read(&mut game, 33_074, 32_633);
    step(&game, "assert(log('Diprath_sign2') < 1)");
    read(&mut game, 33_071, 32_637);
    read(&mut game, 33_074, 32_633);
    step(
        &game,
        "assert(log('Diprath_sign1') == 1 and log('Diprath_sign2') == 1)",
    );

    // The hats: the door opens for who finds the carrot, and shuts behind.
    let door = Position::new(33_122, 32_765, 14);
    for _ in 0..60 {
        step(&game, "me:set_health(me:max_health())");
        pull_at(&mut game, 33_118, 32_762, 14);
        if game.types_at(door).contains(&1_663) {
            break;
        }
    }
    step(
        &game,
        "assert(has(1663, 33122, 32765, 14) and has(3595, 33117, 32762, 14))",
    );
    game.pass(5);
    step(
        &game,
        "assert(not has(3595, 33117, 32762, 14) and has(2772, 33118, 32762, 14))
        me:teleport(at(33122, 32765, 14)) me:teleport(at(33122, 32766, 14)) assert(has(1662, 33122, 32765, 14))",
    );

    // The instruments: a wrong one and all begins again.
    let play = |game: &mut Game, kind: u16| {
        let place = (0..8).find_map(|n| {
            let y = if n < 4 { 32_660 } else { 32_669 };
            let place = Position::new(33_188 + n % 4, y, 15);
            game.types_at(place).contains(&kind).then_some(place)
        });
        let place = place.unwrap_or_else(|| panic!("no instrument {kind}"));
        game.stand_beside(place);
        game.use_at(place, kind, UseOn::Itself { window: 1 });
    };
    for kind in [3_255, 3_261, 3_257] {
        play(&mut game, kind);
    }
    step(&game, "assert(log('VashresamunInstruments') == 0)");
    for kind in [3_255, 3_261, 3_258, 3_260, 3_257] {
        play(&mut game, kind);
    }
    step(
        &game,
        "assert(log('VashresamunsDoor') == 1 and log('VashresamunsTreasure') == 2)",
    );

    // Seven pieces and a ruby.
    let table = Position::new(33_198, 32_876, 11);
    game.stand_beside(table);
    for piece in 3_235..=3_241 {
        assert!(!game.types_at(table).contains(&3_229));
        game.throw_down(piece, table);
    }
    step(
        &game,
        "assert(has(3229, 33198, 32876, 11)) for kind = 3235, 3241 do assert(not has(kind, 33198, 32876, 11)) end",
    );
    game.throw_down(3_030, table);
    step(
        &game,
        "assert(has(3230, 33198, 32876, 11) and not has(3030, 33198, 32876, 11))",
    );
    quiet(&complaints);
}
