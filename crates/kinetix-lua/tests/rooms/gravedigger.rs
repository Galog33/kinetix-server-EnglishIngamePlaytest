// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Gravedigger of Drefia: the rooms, the altars and the pieces of a scroll.

use super::*;

const DREFIA: &str = "local G = 'U10_10.TheGravediggerOfDrefia.Mission'
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function only(n, who) for i = 1, 76 do (who or me):set_quest(G .. ('%02d'):format(i), 0) end
        for i = 1, n do if i ~= 18 then (who or me):set_quest(G .. ('%02d'):format(i), 1) end end end
    local function did(n) return me:quest(G .. n) == 1 end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{DREFIA}{source}"));
}

/// Uses something the hero carries on what lies on top of a tile.
fn use_on(game: &mut Game, item: u16, x: u16, y: u16, z: u8, on: u16) {
    let place = Position::new(x, y, z);
    game.stand_beside(place);
    game.use_with(item, place, on);
}

#[test]
#[ignore = "needs the content and the map"]
fn drefia_heart_brain_and_altars() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "only(4) me:teleport(at(32988, 32398, 9)) is(32988, 32397, 9) only(5)
        me:teleport(at(32988, 32398, 9)) is(32987, 32401, 9) only(5, team[2])
        team[2]:teleport(at(32988, 32398, 9)) is(32988, 32397, 9, team[2])",
    );
    for (x, y) in [
        (32_969, 32_421),
        (32_970, 32_420),
        (32_975, 32_421),
        (32_974, 32_425),
        (32_977, 32_425),
    ] {
        let place = Position::new(x, y, 9);
        game.stand_beside(place);
        if game.types_at(place).contains(&19_075) {
            game.use_at(place, 19_075, UseOn::Itself { window: 1 });
        }
    }
    step(
        &game,
        "assert(did('06') and me:carries(19077) == 1) me:teleport(at(32987, 32400, 9)) is(32988, 32397, 9)
        only(5) me:teleport(at(32988, 32398, 9)) is(32987, 32401, 9)",
    );
    game.pass(301);
    game.live(1_000);
    step(
        &game,
        "is(32988, 32397, 9) assert(has(19075, 32969, 32421, 9), world.tile(at(32969, 32421, 9)):top_item():type())",
    );

    step(
        &game,
        "only(8) me:teleport(at(33022, 32337, 10)) is(33022, 32334, 10)
        world.create(9659, 1, at(33020, 32332, 10))",
    );
    let machine = Position::new(33_022, 32_329, 10);
    game.stand_beside(machine);
    game.use_at(machine, 19_161, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(not did('09')) world.create(9659, 1, at(33025, 32332, 10))",
    );
    game.use_at(machine, 19_161, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(did('09') and has(19078, 33022, 32332, 10) and not has(9659, 33020, 32332, 10))
        me:teleport(at(33022, 32335, 10)) is(33022, 32338, 10) only(14) assert(me:give(19084, 2))",
    );

    use_on(&mut game, 19_084, 33_036, 32_400, 11, 3_532);
    step(
        &game,
        "assert(not did('15') and me:carries(19084) == 2) assert(me:give(19084, 1))",
    );
    use_on(&mut game, 19_084, 33_036, 32_400, 11, 3_532);
    step(
        &game,
        "assert(did('15') and me:carries(19084) == 0) only(17) assert(me:give(19091))",
    );
    use_on(&mut game, 19_091, 33_102, 32_375, 10, 19_087);
    step(
        &game,
        "assert(did('19') and me:carries(19088) == 1 and me:carries(19091) == 0)",
    );
    use_on(&mut game, 19_088, 33_029, 32_421, 11, 19_092);
    step(
        &game,
        "assert(did('20') and me:carries(19088) == 0) only(23) assert(me:give(18928, 5))",
    );
    // The same stone twice does not count.
    for (x, y, on) in [
        (32_996, 32_417, 3_532),
        (32_995, 32_417, 3_521),
        (33_000, 32_417, 3_521),
        (32_996, 32_426, 3_531),
    ] {
        use_on(&mut game, 18_928, x, y, 11, on);
        step(&game, "assert(not did('24'))");
    }
    use_on(&mut game, 18_928, 33_000, 32_425, 11, 3_525);
    step(
        &game,
        "assert(did('24') and me:carries(18928) == 1, me:carries(18928))",
    );
    let gong = Position::new(32_998, 32_416, 11);
    game.stand_beside(gong);
    game.use_at(gong, 19_112, UseOn::Itself { window: 1 });
    step(&game, "assert(did('25')) only(27) assert(me:give(18930))");
    use_on(&mut game, 18_930, 32_983, 32_376, 11, 19_113);
    step(
        &game,
        "assert(did('28') and has(19129, 32983, 32376, 11) and me:carries(18930) == 0) assert(me:give(19129))",
    );
    use_on(&mut game, 19_129, 32_993, 32_401, 11, 3_526);
    step(&game, "assert(not did('29') and me:carries(19129) == 1)");
    use_on(&mut game, 19_129, 32_994, 32_406, 11, 3_522);
    step(
        &game,
        "assert(did('29') and me:carries(19129) == 0) only(31) assert(me:give(19166) and me:give(19132))",
    );
    use_on(&mut game, 19_166, 33_071, 32_442, 11, 8_708);
    step(&game, "is(33071, 32442, 12) assert(me:carries(19166) == 0)");
    use_on(&mut game, 19_132, 33_072, 32_433, 12, 19_130);
    step(
        &game,
        "assert(did('32') and me:carries(18931) == 3 and me:carries(19132) == 0)",
    );
    use_on(&mut game, 18_931, 33_015, 32_388, 11, 19_131);
    step(&game, "assert(me:carries(18931) == 3, 'out of order')");
    for (x, y) in [(33_012, 32_388), (33_015, 32_388), (33_014, 32_378)] {
        use_on(&mut game, 18_931, x, y, 11, 19_131);
    }
    step(&game, "assert(did('33') and me:carries(18931) == 0)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn drefia_scroll_and_the_last_rite() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "only(36) assert(me:give(19100, 2))");
    use_on(&mut game, 19_100, 33_036, 32_440, 10, 18_615);
    use_on(&mut game, 19_100, 33_036, 32_440, 10, 18_615);
    step(
        &game,
        "assert(not did('37') and me:carries(19101) == 1 and me:carries(19100) == 1)",
    );
    use_on(&mut game, 19_100, 32_929, 32_446, 12, 18_615);
    step(
        &game,
        "assert(did('37') and me:carries(19102) == 1) only(38) assert(me:give(19133))",
    );
    for (x, y) in [
        (32_970, 32_418),
        (32_974, 32_418),
        (32_974, 32_420),
        (32_970, 32_420),
    ] {
        step(&game, "assert(not did('39') and me:carries(19133) == 1)");
        use_on(&mut game, 19_133, x, y, 11, 19_134);
    }
    step(&game, "assert(did('39') and me:carries(19133) == 0)");
    let lever = Position::new(32_972, 32_412, 11);
    game.stand_beside(lever);
    game.use_at(lever, 9_110, UseOn::Itself { window: 1 });
    step(&game, "assert(did('40')) only(45)");
    for (x, y, kind) in [
        (32_954, 32_413, 19_140),
        (32_952, 32_384, 19_142),
        (32_970, 32_388, 19_141),
    ] {
        let grave = Position::new(x, y, 13);
        game.stand_beside(grave);
        game.use_at(grave, kind, UseOn::Itself { window: 1 });
    }
    step(
        &game,
        "assert(did('46') and did('47') and did('48')) only(52) assert(me:give(19173)) me:teleport(at(33008, 32392, 10))",
    );
    let door = Position::new(33_009, 32_392, 10);
    game.use_with(19_173, door, 19_201);
    step(&game, "is(33011, 32392, 10)");
    let crack = Position::new(33_007, 32_384, 10);
    game.stand_beside(crack);
    game.use_at(crack, 19_145, UseOn::Itself { window: 1 });
    step(&game, "assert(did('55')) me:teleport(at(33010, 32392, 10))");
    game.use_with(19_173, door, 19_201);
    step(
        &game,
        "is(33008, 32392, 10) assert(me:carries(19173) == 1) me:teleport(at(33018, 32438, 10)) is(33015, 32440, 10)
        me:teleport(at(33015, 32438, 11)) me:teleport(at(33015, 32439, 11)) me:teleport(at(33015, 32438, 11))
        assert(#world.creatures_named('Necromancer Servant') == 1)
        local servant = world.creatures_named('Necromancer Servant')[1] servant:hurt(servant:health(), me)",
    );
    game.live(500);
    step(
        &game,
        "assert(did('57')) me:teleport(at(33015, 32441, 10)) is(33018, 32437, 10)
        me:set_quest(G .. '56', 0) only(59) assert(me:give(19148))",
    );
    game.use_carried(19_148, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(did('60') and me:carries(19148) == 1) only(61) assert(me:give(18932))",
    );
    for (n, (x, y, kind)) in [
        (33_058, 32_343, 19_198),
        (33_073, 32_333, 19_199),
        (33_082, 32_326, 19_198),
        (33_080, 32_314, 19_199),
        (33_088, 32_338, 19_199),
    ]
    .into_iter()
    .enumerate()
    {
        for _ in 0..40 {
            use_on(&mut game, 18_932, x, y, 10, kind);
        }
        step(&game, &format!("assert(did('{}'))", 62 + n));
    }
    step(&game, "only(67)");
    let drawers = Position::new(33_017, 32_358, 11);
    game.stand_beside(drawers);
    game.use_at(drawers, 2_433, UseOn::Itself { window: 1 });
    game.use_at(drawers, 2_433, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(did('68') and me:carries(18933) == 1) assert(me:take(18933, 1)) only(72) assert(me:give(19146))",
    );
    let books = Position::new(32_994, 32_442, 11);
    game.stand_beside(books);
    game.use_at(books, 2_435, UseOn::Itself { window: 1 });
    game.use_at(books, 2_435, UseOn::Itself { window: 1 });
    step(&game, "assert(me:carries(19158) == 1)");
    let copy = UseOn::Thing {
        spot: Spot::Body(0),
        stack: 0,
        type_id: 19_158,
    };
    game.use_carried(19_146, copy);
    step(
        &game,
        "assert(me:carries(18933) == 1 and me:carries(19146) == 0 and me:carries(19158) == 0)
        only(74) assert(me:give(18934)) me:teleport(at(33020, 32419, 11)) is(33017, 32419, 11)
        world.create(19160, 1, at(33015, 32418, 11))",
    );
    use_on(&mut game, 18_934, 33_015, 32_418, 11, 19_160);
    step(
        &game,
        "assert(did('75') and not has(19160, 33015, 32418, 11) and me:carries(18934) == 0)
        assert(#world.creatures_named('Chicken') >= 1)
        me:teleport(at(33015, 32423, 11)) is(33018, 32425, 11)",
    );
    quiet(&complaints);
}
