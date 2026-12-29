// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The New Frontier: the lifts of Farmine, the beaver bait, the trial of the
//! Mooh'Tah master, the prison of the lizards and the arena of Chazorai.

use super::*;

const HELPERS: &str = "local F = 'U8_54.TheNewFrontier.'
    local function q(name, value) if value then me:set_quest(F .. name, value) else return me:quest(F .. name) end end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function told(value, name) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function go(x, y, z) me:teleport(at(x, y, z)) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// Uses the lever that is nearest to where the hero stands.
fn lift(game: &mut Game) {
    let here = game.position();
    let near = (-1..=1).flat_map(|y| (-1..=1).map(move |x| (x, y)));
    let lever = near
        .map(|(x, y)| {
            let (x, y) = (i32::from(here.x) + x, i32::from(here.y) + y);
            Position::new(x.try_into().unwrap(), y.try_into().unwrap(), here.z)
        })
        .find(|place| {
            game.types_at(*place)
                .iter()
                .any(|kind| [2_772, 2_773].contains(kind))
        })
        .unwrap_or_else(|| panic!("no lever around {here:?}"));
    if game.types_at(lever).contains(&2_773) {
        game.pull(lever);
        assert_eq!(game.position(), here, "a pulled lever only goes back");
    }
    game.pull(lever);
}

#[test]
#[ignore = "needs the content and the map"]
fn frontier_ways_and_lifts() {
    let mut game = start_with_no_quests();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "q('Questline', 1) go(33082, 31532, 7) assert(q('Questline') == 2 and q('Mission01') == 2) go(33061, 31527, 14)",
    );
    lift(&mut game);
    step(&game, "is(32993, 31547, 4)");
    lift(&mut game);
    step(
        &game,
        "is(33061, 31527, 14) q('Questline', 9) go(32993, 31547, 4)",
    );
    lift(&mut game);
    step(&game, "is(33061, 31527, 12) go(33055, 31527, 12)");
    lift(&mut game);
    step(&game, "is(33065, 31489, 15) q('Questline', 19)");
    lift(&mut game);
    step(&game, "is(33055, 31527, 10) go(32991, 31539, 4)");
    lift(&mut game);
    step(&game, "is(32991, 31539, 1)");
    lift(&mut game);
    step(&game, "is(32991, 31539, 4)");
    game.stand_beside(Position::new(33_021, 31_536, 4));
    game.pull(Position::new(33_021, 31_536, 4));
    step(&game, "is(33022, 31536, 6)");
    game.pull(Position::new(33_021, 31_536, 6));
    step(&game, "is(33021, 31536, 4)");

    // What the tomes of knowledge open.
    step(&game, "go(33345, 31115, 7) go(33345, 31116, 7) is(33345, 31115, 7) q('CorruptionHole', 1) go(33345, 31116, 7) is(33345, 31116, 7)
        go(33004, 31541, 0) go(33004, 31540, 0) is(33004, 31541, 0) q('SnakeHeadTeleport', 1) go(33005, 31540, 0) is(33197, 31347, 6)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn frontier_bait_shard_and_trial() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    // The quests that come free, some time after the login.
    stand(&mut game, 60);
    step(
        &game,
        "assert(me:give(9843)) for tree = 1, 3 do q('Mission02.Beaver' .. tree, 0) end",
    );
    for (x, y, monster, count) in [
        (32_458, 31_997, "Enraged Squirrel", 4),
        (32_515, 31_927, "Wolf", 4),
        (32_474, 31_947, "Thieving Squirrel", 1),
    ] {
        let tree = Position::new(x, y, 7);
        game.stand_beside(tree);
        step(&game, "q('Questline', 4)");
        game.use_with(9_843, tree, 3_625);
        step(&game, "assert(me:carries(9843) == 1) q('Questline', 5)");
        let marked = "q('Mission02.Beaver1') + q('Mission02.Beaver2') + q('Mission02.Beaver3')";
        step(&game, &format!("me:set_data('marked', {marked})"));
        game.use_with(9_843, tree, 3_625);
        step(&game, &format!("assert({marked} == me:data('marked') + 1) me:set_data('marked')
            local here = 0 for _, one in ipairs(world.creatures_named('{monster}')) do
                if one:position().z == 7 and one:position():distance(at({x}, {y}, 7)) <= 5 then here = here + 1 end end
            assert(here >= {count}, tostring(here))"));
    }
    step(
        &game,
        "assert(me:carries(9843) == 0) q('Questline', 11) world.monster('Shard of Corruption', me:position())",
    );
    game.hit("Shard of Corruption", 300, "COMBAT_HOLYDAMAGE");
    step(&game, "assert(q('Questline') == 12) go(33147, 31412, 6)");

    let trial = "go(33146, 31413, 6)";
    step(&game, "go(33147, 31412, 6)");
    step(
        &game,
        &format!(
            "{trial} is(33147, 31412, 6) q('Questline', 17) {trial} is(33154, 31415, 7) assert(near ~= nil)"
        ),
    );
    step(
        &game,
        "team[2]:set_quest(F .. 'Questline', 17) team[2]:teleport(at(33147, 31412, 6)) team[2]:teleport(at(33146, 31413, 6)) is(33147, 31412, 6, team[2])",
    );
    // Who leaves before the end gets nothing.
    stand(&mut game, 60);
    step(&game, "go(33147, 31412, 6)");
    stand(&mut game, 70);
    step(
        &game,
        &format!("is(33147, 31412, 6) told(17, 'Questline') {trial}"),
    );
    stand(&mut game, 115);
    step(
        &game,
        "assert(q('Questline') == 17 and me:position().z == 7)",
    );
    stand(&mut game, 10);
    step(
        &game,
        "is(33145, 31419, 7) assert(q('Questline') == 18 and q('Mission06') == 3)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn frontier_prison_of_the_lizards() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Questline', 21) q('Mission07.1', 1) go(33170, 31253, 10) is(33170, 31253, 11)
        assert(q('Questline') == 22, q('Questline')) assert(q('Mission08') == 1, q('Mission08')) assert(q('Mission07.1') == 2, q('Mission07.1'))");
    let (note, way) = (
        Position::new(33_165, 31_249, 11),
        Position::new(33_170, 31_248, 11),
    );
    step(&game, "go(33170, 31249, 11)");
    game.pull(way);
    step(
        &game,
        "assert(me:position().y > 31248) go(33166, 31249, 11)",
    );
    game.pull(note);
    game.pull(note);
    step(&game, "assert(me:carries(8747) == 1)");
    step(&game, "go(33170, 31249, 11)");
    game.pull(way);
    step(&game, "is(33170, 31247, 11) assert(q('Questline') == 23) go(33163, 31228, 11) go(33163, 31227, 11) is(33163, 31228, 11)
        q('Mission08', 2) go(33163, 31227, 11) is(33145, 31247, 6)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn frontier_arena_of_chazorai() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    // The quests that come free, some time after the login.
    stand(&mut game, 60);
    let lever = Position::new(33_079, 31_014, 2);
    step(&game, "q('Questline', 25) go(33080, 31014, 2)");
    game.pull(lever);
    step(
        &game,
        "is(33080, 31014, 2) team[2]:set_quest(F .. 'Questline', 24) team[2]:teleport(at(33081, 31014, 2))",
    );
    game.pull(lever);
    step(
        &game,
        "is(33080, 31014, 2) team[2]:set_quest(F .. 'Questline', 25)",
    );
    game.pull(lever);
    step(
        &game,
        "is(33059, 31032, 3) is(33057, 31034, 3, team[2]) only('Baron Brute') only('The Axeorcist') none('Menace')",
    );
    let waves = ["Menace", "Incineron", "Dreadwing", "Haunter", "Rocko"];
    for next in waves {
        for name in [
            "Baron Brute",
            "The Axeorcist",
            "Menace",
            "Fatality",
            "Incineron",
            "Coldheart",
            "Dreadwing",
            "Doomhowl",
        ] {
            step(
                &game,
                &format!(
                    "for _, one in ipairs(world.creatures_named('{name}')) do one:vanish() end"
                ),
            );
        }
        stand(&mut game, 92);
        step(&game, &format!("only('{next}')"));
    }
    stand(&mut game, 92);
    step(&game, "only('Tirecz') only('Haunter')");
    game.hit("Tirecz", 1_000, "COMBAT_HOLYDAMAGE");
    step(&game, "is(33062, 31029, 7) told(26, 'Questline') told(2, 'Mission09.1') none('Haunter') none('Tirecz')
        assert(team[2]:quest(F .. 'Questline') == 26, team[2]:quest(F .. 'Questline') .. tostring(team[2]:position())) go(33053, 31021, 7)");
    let armor = Position::new(33_053, 31_020, 7);
    game.pull(armor);
    step(
        &game,
        "assert(q('Questline') == 27 and me:has_outfit('Warmaster', 0) and q('Mission09.RewardDoor') == 1)",
    );
    game.pull(armor);
    step(&game, "assert(q('Questline') == 27) go(33080, 31014, 2)");
    game.pull(lever);
    step(&game, "is(33080, 31014, 2)");
    quiet(&complaints);
}
