// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Hero of Rathleton: the machines of each hall, the four fights behind them
//! and the reward.

use super::*;

const HELPERS: &str = "local B = 'U10_70.HeroOfRathleton.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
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

fn turn_on(game: &mut Game, machines: &[(u16, u16, u8)]) {
    for &(x, y, z) in machines {
        let place = Position::new(x, y, z);
        assert!(game.types_at(place).contains(&21_743), "{place}");
        game.stand_beside(place);
        game.now += 1_000;
        game.use_at(place, 21_743, UseOn::Itself { window: 1 });
        assert!(game.types_at(place).contains(&21_744), "{place}");
    }
}

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for _, one in ipairs(team) do for _, name in ipairs({ 'AccessDoor', 'AccessTeleport1', 'AccessTeleport2', 'AccessTeleport3', 'Reward' }) do q(name, 0, one) end end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn rathletons_deep_terror() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let mut machines = vec![
        (33_598, 31_929, 14),
        (33_693, 31_929, 14),
        (33_598, 31_960, 14),
        (33_661, 31_937, 14),
        (33_635, 31_958, 14),
        (33_614, 31_989, 14),
        (33_711, 31_961, 14),
    ];
    turn_on(&mut game, &machines);
    step(
        &game,
        "go(33724, 31953, 14) go(33726, 31953, 14) is(33724, 31953, 14)",
    );
    was_told(&game, "Not enough energy");
    turn_on(&mut game, &[(33_674, 31_989, 14)]);
    was_told(&game, "All machines are working");
    step(
        &game,
        "for _, one in ipairs({ me, team[2] }) do one:teleport(at(33724, 31953, 14)) one:teleport(at(33726, 31953, 14)) is(33738, 31953, 14, one) end",
    );
    stand(&mut game, 45);
    step(
        &game,
        "assert(count('Glooth Anemone') >= 7) go(33724, 31953, 14, team[3]) go(33726, 31953, 14, team[3]) is(33724, 31953, 14, team[3])",
    );
    for _ in 0..240 {
        stand(&mut game, 1);
        step(&game, "fall('Glooth Anemone')");
        if game.number("#world.creatures_named('Tentacle of the Deep Terror')") > 0 {
            break;
        }
    }
    // Three of them are not enough: all come back.
    step(
        &game,
        "there('Tentacle of the Deep Terror', 4) for index = 1, 3 do local one = world.creatures_named('Tentacle of the Deep Terror')[1] one:hurt(one:health()) one:vanish() end",
    );
    stand(&mut game, 14);
    step(
        &game,
        "there('Tentacle of the Deep Terror', 4) there('Deep Terror', 0) fall('Tentacle of the Deep Terror')",
    );
    stand(&mut game, 5);
    step(
        &game,
        "there('Deep Terror', 1) assert(not has(22761, 33749, 31952, 14)) fall('Deep Terror')",
    );
    stand(&mut game, 3);
    step(
        &game,
        "assert(has(22761, 33749, 31952, 14)) go(33749, 31952, 14) is(33740, 31940, 15) assert(#world.creatures_named('Tentacle of the Deep Terror') == 0)",
    );
    stand(&mut game, 122);
    step(
        &game,
        "assert(has(1949, 33749, 31952, 14)) is(33724, 31953, 14, team[2])",
    );
    // The machines went off with the fight.
    machines.push((33_674, 31_989, 14));
    for (x, y, z) in machines {
        assert!(game.types_at(Position::new(x, y, z)).contains(&21_743));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rathletons_horrors() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    turn_on(
        &mut game,
        &[
            (33_606, 31_935, 15),
            (33_636, 31_932, 15),
            (33_675, 31_931, 15),
            (33_582, 31_960, 15),
            (33_650, 31_945, 15),
            (33_641, 31_964, 15),
            (33_679, 31_949, 15),
            (33_704, 31_963, 15),
        ],
    );
    step(
        &game,
        "go(33573, 31949, 15) go(33570, 31949, 15) is(33573, 31949, 15) q('AccessTeleport1', 1) go(33570, 31949, 15) is(33561, 31954, 15)",
    );
    for _ in 0..200 {
        stand(&mut game, 1);
        step(
            &game,
            "for _, name in ipairs({ 'Rot Elemental', 'Devourer', 'Glooth Blob' }) do fall(name) end",
        );
        if game.number("#world.creatures_named('Feeble Glooth Horror')") > 0 {
            break;
        }
    }
    for (name, amount) in [
        ("Feeble Glooth Horror", 1),
        ("Weakened Glooth Horror", 2),
        ("Glooth Horror", 4),
        ("Strong Glooth Horror", 8),
        ("Empowered Glooth Horror", 16),
    ] {
        step(
            &game,
            &format!(
                "there('{name}', {amount}) assert(has(1949, 33545, 31955, 15)) fall('{name}')"
            ),
        );
        stand(&mut game, 4);
    }
    step(
        &game,
        "assert(has(22761, 33545, 31955, 15)) go(33545, 31955, 15) is(33534, 31955, 15)",
    );
    quiet(&complaints);
}

const LAVA: [(u16, u16, u8); 8] = [
    (33_382, 31_928, 15),
    (33_455, 31_932, 15),
    (33_515, 31_932, 15),
    (33_375, 31_981, 15),
    (33_427, 31_948, 15),
    (33_469, 31_965, 15),
    (33_442, 31_981, 15),
    (33_514, 31_957, 15),
];

#[test]
#[ignore = "needs the content and the map"]
fn rathletons_lava() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "for _, one in ipairs(team) do q('AccessTeleport2', 1, one) end",
    );
    // Too few chunks: out, and the machines go off.
    turn_on(&mut game, &LAVA);
    step(
        &game,
        "go(33371, 31955, 15) go(33369, 31955, 15) is(33552, 32049, 15)",
    );
    stand(&mut game, 95);
    step(&game, "is(33371, 31955, 15) there('Raging Fire', 0)");
    was_told(&game, "in time");
    turn_on(&mut game, &LAVA);
    step(
        &game,
        "go(33369, 31955, 15) go(33371, 31955, 15, team[2]) go(33369, 31955, 15, team[2]) is(33552, 32049, 15)",
    );
    stand(&mut game, 31);
    for wave in [6, 5, 4] {
        step(
            &game,
            &format!(
                "assert(count('Raging Fire') >= {wave}, 'there are ' .. count('Raging Fire'))"
            ),
        );
        for _ in 0..wave {
            // Wherever the team is by now, the crucible is in the corner.
            let x = game.number("me:position().x");
            let y = game.number("me:position().y");
            let middle = [
                (33_552, 32_049),
                (33_552, 32_082),
                (33_552, 32_115),
                (33_552, 32_148),
                (33_584, 32_148),
                (33_616, 32_148),
                (33_648, 32_148),
            ]
            .into_iter()
            .min_by_key(|&(a, b): &(i64, i64)| (a - x).abs() + (b - y).abs())
            .unwrap();
            let crucible = (-9..=9)
                .flat_map(|dy| (-9..=9).map(move |dx| (middle.0 + dx, middle.1 + dy)))
                .map(|(x, y)| Position::new(x.try_into().unwrap(), y.try_into().unwrap(), 15))
                .find(|&place| game.types_at(place).contains(&7_813))
                .unwrap();
            // Too heavy to be carried: it is used from where it lies.
            let near = (2..=6_u16)
                .flat_map(|away| {
                    let sides = [(away, 0), (0, away), (away, away)];
                    sides.into_iter().flat_map(move |(dx, dy)| {
                        [
                            Position::new(crucible.x + dx, crucible.y + dy, 15),
                            Position::new(crucible.x - dx, crucible.y - dy, 15),
                        ]
                    })
                })
                .find(|&place| {
                    let world = game.world.borrow();
                    world.traits(place).has_ground() && !world.traits(place).blocks()
                });
            game.place(near.unwrap());
            let here = game.position();
            let before = game.types_at(here).len();
            game.lay(21_815, 1, here);
            let on = UseOn::Thing {
                spot: Spot::Tile(crucible),
                stack: game.index_of(crucible, 7_813),
                type_id: 7_813,
            };
            game.now += 2_000;
            game.use_from(Spot::Tile(here), game.index_of(here, 21_815), 21_815, on);
            assert_eq!(game.types_at(here).len(), before);
        }
        // Only the time counts; each throw took two seconds of it.
        let left = match wave {
            6 => 49,
            5 => 41,
            _ => 0,
        };
        step(&game, "fall('Raging Fire')");
        stand(&mut game, left);
    }
    stand(&mut game, 75);
    step(&game, "is(33611, 32055, 15) is(33611, 32055, 15, team[2])");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rathletons_professor() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    turn_on(
        &mut game,
        &[
            (33_607, 32_031, 15),
            (33_629, 32_043, 15),
            (33_619, 32_055, 15),
            (33_670, 32_033, 15),
            (33_650, 32_068, 15),
            (33_610, 32_094, 15),
            (33_642, 32_082, 15),
            (33_673, 32_095, 15),
        ],
    );
    step(
        &game,
        "for _, one in ipairs(team) do q('AccessTeleport3', 1, one) go(33661, 32058, 15, one) go(33662, 32060, 15, one) is(33711, 32052, 15, one) end",
    );
    for _ in 0..200 {
        stand(&mut game, 1);
        step(&game, "fall('Glooth Golem')");
        if game.number("#world.creatures_named('Professor Maxxen')") > 0 {
            break;
        }
    }
    step(
        &game,
        "there('Professor Maxxen', 1) there('Glooth Masher', 1) there('Glooth Slasher', 1) there('Glooth Trasher', 1)",
    );
    let mut seen = 0;
    for _ in 0..70 {
        stand(&mut game, 1);
        seen = seen.max(game.number("#world.creatures_named('Glooth-Generator')"));
    }
    assert!(seen >= 1, "no generator");
    step(
        &game,
        "local one = world.creatures_named('Professor Maxxen')[1] one:hurt(one:health())",
    );
    stand(&mut game, 3);
    step(
        &game,
        "there('Glooth-Generator', 0) go(33718, 32047, 15) is(33707, 32107, 15)",
    );
    let chest = Position::new(33_707, 32_096, 15);
    game.stand_beside(chest);
    game.pass(2);
    step(
        &game,
        "local here = me:position() go(33714, 31930, 14) is(here.x, here.y, here.z) me:teleport(here)",
    );
    for _ in 0..2 {
        game.use_at(chest, 2_472, UseOn::Itself { window: 1 });
        step(
            &game,
            "assert(me:carries(21897) == 1 and me:carries(21203) == 4 and me:carries(836) == 1)",
        );
    }
    step(
        &game,
        "go(33714, 31930, 14) is(33740, 31940, 15) go(33716, 31930, 14) is(33534, 31955, 15) go(33718, 31930, 14) is(33611, 32055, 15) go(33714, 32101, 15) is(33623, 31901, 6)",
    );
    quiet(&complaints);
}
