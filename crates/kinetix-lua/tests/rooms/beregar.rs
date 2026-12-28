// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Hidden City of Beregar: the wagons and what stands in their way, and the
//! fight against Pythius.

use super::*;

const BEREGAR: &str = "local B = 'U8_4.TheHiddenCityOfBeregar.'
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function set(name, value) me:set_quest(B .. name, value) end
    local function quest(name, value) local now = me:quest(B .. name) assert(now == value, name .. ' ' .. now) end ";

const ORE: u16 = 7_131;
const CART: u16 = 7_132;

fn step(game: &Game, source: &str) {
    game.fight(&format!("{BEREGAR}{source}"));
}

/// Uses one thing on a tile from beside it.
fn touch(game: &mut Game, x: u16, y: u16, z: u8, kind: u16) {
    let place = Position::new(x, y, z);
    game.stand_beside(place);
    game.now += 2_000;
    game.use_at(place, kind, UseOn::Itself { window: 1 });
}

/// Uses something the hero carries on what lies on a tile.
fn work(game: &mut Game, tool: u16, x: u16, y: u16, z: u8, on: u16) {
    let place = Position::new(x, y, z);
    game.stand_beside(place);
    game.use_with(tool, place, on);
}

#[test]
#[ignore = "needs the content and the map"]
fn beregar_wagons_bridge_and_tunnel() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    // Nobody knows how to use them before finding the first one.
    touch(&mut game, 32_578, 31_488, 9, ORE);
    step(
        &game,
        "assert(me:position():distance(at(32578, 31488, 9)) == 1) me:teleport(at(32607, 31501, 13)) quest('OreWagon', 1)",
    );
    touch(&mut game, 32_578, 31_488, 9, ORE);
    step(
        &game,
        "assert(me:position():distance(at(32578, 31488, 9)) == 1) set('RoyalRescue', 1)",
    );
    touch(&mut game, 32_578, 31_488, 9, ORE);
    step(&game, "is(32566, 31505, 9)");
    // The bridge.
    touch(&mut game, 32_570, 31_508, 9, ORE);
    step(
        &game,
        "is(32580, 31487, 9) quest('RoyalRescue', 1)
        for _, thing in ipairs{ {3460, 1}, {5901, 3}, {9114, 1}, {9115, 2}, {953, 5} } do assert(me:give(thing[1], thing[2])) end",
    );
    work(&mut game, 3_460, 32_571, 31_508, 9, 4_597);
    step(
        &game,
        "assert(has(5770, 32571, 31508, 9) and not has(295, 32571, 31508, 9)) assert(me:carries(5901) == 0 and me:carries(953) == 2)",
    );
    work(&mut game, 3_460, 32_571, 31_508, 9, 5_770);
    step(
        &game,
        "assert(not has(7122, 32571, 31508, 9)) assert(me:carries(9114) == 1) assert(me:give(953, 1))",
    );
    work(&mut game, 3_460, 32_571, 31_508, 9, 5_770);
    step(
        &game,
        "assert(has(7122, 32571, 31508, 9) and me:carries(9114) == 0 and me:carries(9115) == 0 and me:carries(953) == 0)
        me:teleport(at(32571, 31508, 9)) is(32569, 31507, 9)",
    );
    touch(&mut game, 32_570, 31_508, 9, ORE);
    step(
        &game,
        "is(32578, 31507, 9) quest('RoyalRescue', 2) assert(has(4597, 32571, 31508, 9) and has(295, 32571, 31508, 9))
        assert(not has(7122, 32571, 31508, 9) and not has(5770, 32571, 31508, 9))",
    );
    touch(&mut game, 32_577, 31_508, 9, ORE);
    // The tunnel.
    step(
        &game,
        "is(32611, 31513, 9) assert(me:give(7785, 1)) assert(me:give(3456, 1))",
    );
    work(&mut game, 3_456, 32_619, 31_514, 9, 5_709);
    step(&game, "assert(has(5709, 32619, 31514, 9))");
    touch(&mut game, 32_615, 31_514, 9, ORE);
    step(&game, "is(32580, 31487, 9)");
    work(&mut game, 7_785, 32_617, 31_513, 9, 4_407);
    step(
        &game,
        "assert(has(1272, 32617, 31513, 9) and has(1624, 32617, 31514, 9) and me:carries(7785) == 0)",
    );
    work(&mut game, 3_456, 32_619, 31_514, 9, 5_709);
    step(
        &game,
        "assert(not has(5709, 32619, 31514, 9)) me:teleport(at(32619, 31514, 9)) is(32616, 31514, 9)",
    );
    touch(&mut game, 32_615, 31_514, 9, ORE);
    step(
        &game,
        "is(32624, 31514, 9) quest('RoyalRescue', 3) assert(has(5709, 32619, 31514, 9) and not has(1624, 32617, 31514, 9))",
    );
    touch(&mut game, 32_628, 31_514, 9, ORE);
    step(&game, "is(32652, 31507, 10)");
    game.stand_beside(Position::new(32_680, 31_509, 12));
    game.pull(Position::new(32_680, 31_509, 12));
    step(&game, "is(32681, 31507, 10)");
    touch(&mut game, 32_683, 31_508, 10, ORE);
    step(&game, "is(32692, 31501, 11) quest('RoyalRescue', 4)");
    // Back to the hall and here again; what was done is not undone.
    touch(&mut game, 32_693, 31_502, 11, CART);
    step(&game, "is(32580, 31487, 9)");
    touch(&mut game, 32_578, 31_488, 9, ORE);
    step(&game, "is(32692, 31501, 11)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn beregar_crane_and_maze() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "set('OreWagon', 1) set('RoyalRescue', 4) assert(me:give(3457, 1)) assert(me:give(5467, 5))",
    );
    // The empty wagon to the coal, and back full.
    let track: Vec<u16> = (32_699..=32_717).step_by(3).collect();
    for x in &track[..6] {
        touch(&mut game, *x, 31_492, 11, ORE);
    }
    let pile = Position::new(32_718, 31_490, 11);
    step(
        &game,
        "assert(has(7131, 32717, 31492, 11), 'the wagon is not there')",
    );
    game.stand_beside(pile);
    // What lies on top of the heap.
    game.use_with(3_457, pile, 7_922);
    step(
        &game,
        "assert(has(7131, 32717, 31492, 11) and has(7921, 32717, 31492, 11))",
    );
    for x in track[1..].iter().rev() {
        touch(&mut game, *x, 31_492, 11, 7_921);
    }
    step(
        &game,
        "assert(has(7131, 32699, 31492, 11) and has(7921, 32699, 31492, 11))",
    );
    work(&mut game, 3_457, 32_699, 31_492, 11, 7_921);
    step(&game, "assert(not has(7921, 32699, 31492, 11))");
    // No steam, no wagon.
    let tread =
        "for _ = 1, 3 do me:teleport(at(32700, 31496, 11)) me:teleport(at(32699, 31495, 11)) end";
    step(&game, tread);
    touch(&mut game, 32_693, 31_495, 11, 9_125);
    step(&game, "assert(not has(7132, 32692, 31495, 11))");
    work(&mut game, 5_467, 32_699, 31_494, 11, 7_814);
    step(&game, "assert(has(7813, 32699, 31494, 11))");
    touch(&mut game, 32_693, 31_495, 11, 9_125);
    step(&game, "assert(not has(7132, 32692, 31495, 11))");
    step(&game, tread);
    touch(&mut game, 32_693, 31_495, 11, 9_125);
    step(
        &game,
        "assert(has(7132, 32692, 31495, 11) and has(7814, 32699, 31494, 11) and has(9126, 32693, 31495, 11))",
    );
    touch(&mut game, 32_692, 31_495, 11, CART);
    step(&game, "is(32687, 31470, 13) quest('RoyalRescue', 5)");
    game.live(601_000);
    step(&game, "assert(not has(7132, 32692, 31495, 11))");
    // Every way out of the maze: the levers, how the rails west or east of each
    // have to lie, and where that leads.
    let first = (32_689, 31_470, 32_688, 31_469);
    let coal = (32_691, 31_464, 32_690, 31_465);
    let west = (32_685, 31_465, 32_684, 31_464);
    let corner = (32_683, 31_455, 32_682, 31_455);
    let north = (32_686, 31_452, 32_687, 31_452);
    let centre = (32_691, 31_452, 32_692, 31_453);
    let middle = (32_693, 31_458, 32_692, 31_459);
    let east = (32_697, 31_454, 32_696, 31_453);
    let entrance = (32_696, 31_465, 32_695, 31_464);
    type Rails<'a> = &'a [((u16, u16, u16, u16), u16)];
    let ways: [(Rails, &str); 6] = [
        (&[(first, 7_124), (coal, 7_122)], "is(32692, 31501, 11)"),
        (
            &[(first, 7_124), (coal, 7_125), (west, 7_123)],
            "is(32549, 31407, 11)",
        ),
        (
            &[
                (first, 7_124),
                (coal, 7_125),
                (west, 7_122),
                (corner, 7_124),
            ],
            "is(32638, 31960, 10)",
        ),
        (
            &[
                (first, 7_124),
                (coal, 7_125),
                (west, 7_122),
                (corner, 7_121),
                (north, 7_125),
                (centre, 7_126),
            ],
            "is(32701, 31448, 15)",
        ),
        (
            &[(first, 7_121), (middle, 7_123), (east, 7_123)],
            "is(32721, 31487, 15)",
        ),
        (&[(first, 7_123), (entrance, 7_123)], "is(32600, 31504, 13)"),
    ];
    for (rails, out) in ways {
        for ((x, y, rail_x, rail_y), wanted) in rails {
            let (lever, rail) = (
                Position::new(*x, *y, 13),
                Position::new(*rail_x, *rail_y, 13),
            );
            game.stand_beside(lever);
            for _ in 0..10 {
                if game.types_at(rail).contains(wanted) {
                    break;
                }
                game.pull(lever);
            }
            assert!(game.types_at(rail).contains(wanted), "{lever} is stuck");
        }
        touch(&mut game, 32_688, 31_471, 13, CART);
        step(&game, out);
    }
    for (x, y, z, kind) in [
        (32_548, 31_408, 11, ORE),
        (32_700, 31_449, 15, ORE),
        (32_720, 31_488, 15, ORE),
    ] {
        touch(&mut game, x, y, z, kind);
        step(&game, "is(32687, 31470, 13)");
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn beregar_gates_elevator_and_pythius() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(32612, 31499, 14)) me:teleport(at(32611, 31497, 14)) is(32612, 31499, 14)
        set('GoingDown', 2) me:teleport(at(32611, 31497, 14)) is(32612, 31499, 15)
        me:teleport(at(32611, 31497, 15)) is(32612, 31499, 14)
        team[2]:teleport(at(32569, 31421, 9))",
    );
    let lever = Position::new(32_568, 31_421, 9);
    game.stand_beside(lever);
    game.pull(lever);
    step(
        &game,
        "assert(not has(1613, 32569, 31422, 9)) team[2]:teleport(at(32580, 31487, 9))",
    );
    game.pull(lever);
    step(
        &game,
        "assert(has(1613, 32569, 31421, 9) and has(1608, 32569, 31422, 9))",
    );
    game.pull(lever);
    step(
        &game,
        "assert(not has(1613, 32569, 31421, 9) and not has(1608, 32569, 31422, 9))",
    );

    // No offering, no way.
    step(
        &game,
        "me:teleport(at(32598, 31402, 15)) is(32598, 31406, 15) me:start_wait('the offering to Pythius', 180)
        me:teleport(at(32598, 31402, 15)) is(32601, 31397, 14)
        team[2]:teleport(at(32600, 31397, 14)) assert(me:give(3456, 1)) set('FirewalkerBoots', 1)",
    );
    work(&mut game, 3_456, 32_551, 31_379, 15, 8_425);
    step(
        &game,
        "assert(has(8425, 32551, 31379, 15) and not has(1949, 32551, 31376, 15)) set('FirewalkerBoots', 0)",
    );
    work(&mut game, 3_456, 32_551, 31_379, 15, 8_425);
    step(
        &game,
        "assert(has(1949, 32551, 31376, 15) and has(5815, 32551, 31377, 15) and not has(8425, 32551, 31379, 15))
        me:teleport(at(32552, 31378, 15)) me:teleport(at(32551, 31376, 15)) is(32560, 31404, 15)
        assert(has(8425, 32551, 31379, 15) and has(1791, 32551, 31379, 15) and has(21477, 32551, 31377, 15))
        assert(not has(1949, 32551, 31376, 15)) only('Pythius the Rotten')",
    );
    // Whoever flees leaves nothing behind; the next one meets him anew.
    step(
        &game,
        "me:teleport(at(32560, 31406, 15)) is(32552, 31378, 15)",
    );
    work(&mut game, 3_456, 32_551, 31_379, 15, 8_425);
    step(
        &game,
        "me:teleport(at(32552, 31378, 15)) me:teleport(at(32551, 31376, 15)) is(32560, 31404, 15)
        only('Pythius the Rotten') team[2]:teleport(at(32562, 31404, 15))",
    );
    game.hit_as("Tester", "Pythius the Rotten", 110, "COMBAT_HOLYDAMAGE");
    game.pass(2);
    step(&game, "is(32577, 31403, 15) none('Pythius the Rotten')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn fire_bugs_burn_what_quests_want() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "assert(me:give(5467, 1)) me:set_quest('U8_1.SecretService.TBIMission01', 1)
        me:set_quest('U7_8.TheShatteredIsles.RaysMission2', 1)
        me:set_quest('U7_8.TheShatteredIsles.ReputationInSabrehaven', 15)",
    );
    work(&mut game, 5_467, 31_978, 32_887, 6, 5_601);
    step(
        &game,
        "assert(me:quest('U7_8.TheShatteredIsles.RaysMission2') == 2)
        assert(me:quest('U7_8.TheShatteredIsles.ReputationInSabrehaven') == 16 and me:carries(5467) == 1)",
    );
    // The way under the ashes takes one person.
    work(&mut game, 5_467, 32_849, 32_233, 9, 3_134);
    step(
        &game,
        "assert(has(1949, 32849, 32233, 9)) me:teleport(at(32849, 32233, 9)) is(32857, 32234, 11)
        assert(has(3134, 32849, 32233, 9)) me:teleport(at(32849, 32233, 9)) is(32849, 32233, 9)",
    );
    work(&mut game, 5_467, 32_849, 32_233, 9, 3_134);
    game.live(301_000);
    step(
        &game,
        "assert(has(3134, 32849, 32233, 9) and not has(1949, 32849, 32233, 9))",
    );
    // It may take some tries, and bugs.
    let tree = Position::new(32_893, 32_013, 6);
    let kind = *game.types_at(tree).last().unwrap();
    for _ in 0..12 {
        step(&game, "if me:carries(5467) == 0 then me:give(5467, 1) end");
        work(&mut game, 5_467, 32_893, 32_013, 6, kind);
    }
    step(
        &game,
        "assert(me:quest('U8_1.SecretService.TBIMission01') == 2 and has(2118, 32893, 32012, 6))
        me:teleport(at(32580, 31487, 9)) world.create(182, 1, at(32582, 31487, 9))",
    );
    let web = Position::new(32_582, 31_487, 9);
    for _ in 0..12 {
        step(&game, "if me:carries(5467) == 0 then me:give(5467, 1) end");
        if game.types_at(web).contains(&182) {
            work(&mut game, 5_467, 32_582, 31_487, 9, 182);
        }
    }
    step(&game, "assert(has(188, 32582, 31487, 9))");
    game.live(61_000);
    step(&game, "assert(has(182, 32582, 31487, 9))");
    quiet(&complaints);
}
