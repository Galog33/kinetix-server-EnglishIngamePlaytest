// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Lower Roshamuul: the mortar, the horns, the shrines, the plateau of the
//! silencers and the caves.

use super::*;

const HELPERS: &str = "local B = 'U10_30.RoshamuulQuest.'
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

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for _, name in ipairs({ 'Roshamuul_Mortar_Thrown', 'Roshamuul_Killed_Frazzlemaws', 'Roshamuul_Killed_Silencers', 'HornsBlown', 'ShrinesDesecrated', 'ChambersUsed', 'SightsKilled' }) do q(name, 0) end",
    );
    game
}

fn empty_bucket(game: &Game) {
    let give = "assert(Player('Tester'):addItem(2873, 0))";
    game.engine.run_old("a bucket", give).unwrap();
    step(game, "assert(me:carries(2873, 0) == 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn roshamuuls_mortar() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let here = Position::new(33_555, 32_536, 8);
    let chalk = Position::new(33_554, 32_535, 8);
    step(&game, "go(33555, 32536, 8)");
    game.use_at(chalk, 20_125, UseOn::Itself { window: 1 });
    was_told(&game, "You need an empty bucket.");
    // Nine handfuls are not enough, and one with water is not empty.
    step(&game, "me:hand(2873, 1) assert(me:carries(2873, 0) == 0)");
    game.use_at(chalk, 20_125, UseOn::Itself { window: 1 });
    was_told(&game, "You need an empty bucket.");
    step(&game, "assert(me:take(2873, 1, 1))");
    empty_bucket(&game);
    for done in 1..=10 {
        step(
            &game,
            &format!("assert(me:carries(20054) == 0 and me:carries(2873) == 1, {done})"),
        );
        game.pass(1);
        game.use_at(chalk, 20_125, UseOn::Itself { window: 1 });
        assert!(game.types_at(chalk).contains(&20_136), "{done}");
        if done < 10 {
            step(
                &game,
                "world.tile(at(33554, 32535, 8)):item(20136):become(20125)",
            );
        }
    }
    step(
        &game,
        "assert(me:carries(20054) == 1 and me:carries(2873) == 0)",
    );
    empty_bucket(&game);
    game.live(125_000);
    assert!(game.types_at(chalk).contains(&20_125), "it grows back");
    step(&game, "go(33555, 32536, 8)");
    for _ in 0..10 {
        game.lay(20_133, 1, here);
        game.pass(1);
        game.use_at(here, 20_133, UseOn::Itself { window: 1 });
        step(
            &game,
            "world.tile(at(33555, 32536, 8)):item(20134):remove()",
        );
    }
    step(
        &game,
        "assert(me:carries(20053) == 1 and me:carries(2873) == 0)",
    );
    game.lay(20_054, 1, here);
    game.use_with(20_053, here, 20_054);
    assert!(game.types_at(here).contains(&20_169));
    step(
        &game,
        "assert(me:carries(2873, 0) == 1 and me:carries(20053) == 0) me:hand(20169, 1)",
    );
    // Without water it stays as it is.
    game.lay(2_873, 0, here);
    game.use_with(20_169, here, 2_873);
    assert!(!game.types_at(here).contains(&20_170));
    step(
        &game,
        "assert(me:carries(20169) == 1) world.tile(at(33555, 32536, 8)):item(2873):remove()",
    );
    game.lay(2_873, 1, here);
    game.use_with(20_169, here, 2_873);
    assert!(game.types_at(here).contains(&20_170));
    step(
        &game,
        "assert(me:carries(20169) == 0 and me:carries(2873, 0) == 2)",
    );
    quiet(&complaints);

    let trough = Position::new(33_538, 32_504, 5);
    assert!(game.types_at(trough).contains(&20_216));
    step(&game, "go(33538, 32505, 5) me:hand(20170, 1)");
    game.use_with(20_170, trough, 20_216);
    step(
        &game,
        "told(1, 'Roshamuul_Mortar_Thrown') assert(me:carries(20170) == 0 and me:carries(2873, 0) == 3)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn roshamuuls_horns_and_shrines() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let bones = Position::new(32_538, 32_442, 12);
    game.stand_beside(bones);
    let mut tries = 0;
    while game.number("me:carries(20055)") == 0 {
        tries += 1;
        assert!(tries < 100);
        game.pass(1);
        game.use_at(bones, 20_179, UseOn::Itself { window: 1 });
        assert!(game.types_at(bones).contains(&10_336));
        step(
            &game,
            "for _, one in ipairs(world.creatures_named('Guzzlemaw')) do one:vanish() end world.tile(at(32538, 32442, 12)):item(10336):become(20179) me:set_health(me:max_health())",
        );
    }
    let here = game.position();
    step(&game, "me:hand(20057, 1)");
    game.lay(20_055, 1, here);
    game.use_with(20_057, here, 20_055);
    assert!(game.types_at(here).contains(&20_056));
    step(&game, "me:hand(20056, 1)");
    let wall = (33_606..33_655)
        .flat_map(|x| (32_446..32_451).map(move |y| Position::new(x, y, 7)))
        .find(|&place| game.types_at(place).contains(&19_447))
        .unwrap();
    step(&game, &format!("go({}, {}, 7)", wall.x, wall.y + 1));
    game.pass(2);
    game.use_with(20_056, wall, 19_447);
    step(
        &game,
        "told(1, 'HornsBlown') assert(me:carries(20056) == 0) me:hand(20165, 2) go(33568, 32454, 7)",
    );
    let shrine = Position::new(33_568, 32_453, 7);
    game.pass(2);
    for _ in 0..2 {
        game.use_with(20_165, shrine, 5_015);
        step(
            &game,
            "told(1, 'ShrinesDesecrated') assert(me:carries(20165) == 1) assert(count('Guzzlemaw') >= 1)",
        );
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn roshamuuls_plateau() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "me:hand(20201, 100)");
    game.use_carried(20_201, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:carries(20201) == 100) go(33650, 32527, 5)",
    );
    let mut used = 0;
    while game.number("me:quest('U10_30.RoshamuulQuest.ChambersUsed')") < 5 {
        used += 1;
        assert!(used < 100);
        game.use_carried(20_201, UseOn::Itself { window: 1 });
    }
    step(
        &game,
        &format!("assert(me:carries(20201) == {})", 100 - used),
    );
    game.use_carried(20_201, UseOn::Itself { window: 1 });
    step(
        &game,
        &format!(
            "assert(me:carries(20201) == {}) go(32369, 32241, 7)",
            100 - used
        ),
    );
    let before = game.number("#world.creatures_named('Silencer')");
    game.pass(61);
    let first = game.number("#world.creatures_named('Silencer')");
    assert!(first >= before + 8, "{before} {first}");
    game.pass(245);
    let sights = game.number("#world.creatures_named('Sight of Surrender')");
    assert!(sights >= 3, "{sights}");
    step(&game, "go(33650, 32527, 5)"); // nobody fights in a temple
    let beside = game.position();
    for (name, counted) in [
        ("Silencer", "Roshamuul_Killed_Silencers"),
        ("Frazzlemaw", "Roshamuul_Killed_Frazzlemaws"),
        ("Sight of Surrender", "SightsKilled"),
    ] {
        step(
            &game,
            &format!(
                "assert(world.monster('{name}', at({}, {}, {})))",
                beside.x + 1,
                beside.y,
                beside.z
            ),
        );
        game.hit(name, 1_000, "COMBAT_PHYSICALDAMAGE");
        step(&game, &format!("told(1, '{counted}')"));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn roshamuuls_caves() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let mut seen = std::collections::BTreeSet::new();
    for _ in 0..3 {
        for way in [
            "33560, 32525",
            "33554, 32545",
            "33573, 32547",
            "33543, 32562",
            "33579, 32567",
        ] {
            step(
                &game,
                &format!("go({way}, 7) assert(me:position().z == 8, tostring(me:position()))"),
            );
            seen.insert(game.position().to_string());
        }
        game.pass(1);
    }
    assert!(seen.len() >= 5, "{seen:?}");
    step(&game, "go(33498, 32602, 8) is(33554, 32546, 7)");
    quiet(&complaints);
}
