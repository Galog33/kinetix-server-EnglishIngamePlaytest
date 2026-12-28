// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Elemental Spheres: the machine, the soils and the overlords.

use super::*;

const SPHERES: &str = "local Q = 'U8_2.ElementalSpheres.' ";
const EIGHT: [(u16, u16); 8] = [
    (2, 0),
    (5, 0),
    (7, 2),
    (7, 5),
    (5, 7),
    (2, 7),
    (0, 5),
    (0, 2),
];

fn step(game: &Game, source: &str) {
    game.fight(&format!("{SPHERES}{source}"));
}

#[test]
#[ignore = "needs the content and the map"]
fn the_machine_takes_each_to_its_sphere_and_the_ways_back() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let machine = Position::new(33_268, 31_830, 10);
    let turn = |game: &mut Game| {
        let piece = [842, 846]
            .into_iter()
            .find(|it| game.types_at(machine).contains(it));
        game.use_at(machine, piece.unwrap(), UseOn::Itself { window: 1 });
    };
    game.stand_beside(machine);
    let here = game.position();
    turn(&mut game);
    assert_eq!(game.position(), here, "without gems it only turns on");
    assert!(
        game.types_at(Position::new(33_269, 31_830, 10))
            .contains(&847)
    );
    turn(&mut game);
    for (vocation, sphere, way, back) in [
        (1, "33183, 32197", "33180, 32197", "33268, 31831"),
        (2, "33331, 32076", "33329, 32074", "33268, 31840"),
        (7, "33265, 32202", "33262, 32202", "33272, 31835"),
        (4, "33087, 32096", "33085, 32094", "33264, 31835"),
    ] {
        step(
            &game,
            &format!("me:set_vocation({vocation}) me:set_quest(Q .. 'MachineGemCount', 20)"),
        );
        turn(&mut game);
        step(
            &game,
            &format!(
                "assert(me:position() == at({sphere}, 13), tostring(me:position()))
                assert(me:quest(Q .. 'MachineGemCount') == 0)
                me:teleport(at({way}, 13)) assert(me:position() == at({back}, 10), tostring(me:position()))"
            ),
        );
        game.place(here);
        turn(&mut game);
    }
    // A monk has no sphere yet, and loses nothing.
    step(
        &game,
        "me:set_vocation(9) me:set_quest(Q .. 'MachineGemCount', 20)",
    );
    turn(&mut game);
    step(&game, "assert(me:quest(Q .. 'MachineGemCount') == 20)");
    assert_eq!(game.position(), here);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn eight_soils_and_a_body_bring_each_overlord() {
    let mut game = start();
    stand(&mut game, 45);
    let (complaints, _guard) = Complaints::listen();
    for (boss, soil, body, (x, y)) in [
        ("Energy Overlord", 945, 8_139, (33_092, 32_189)),
        ("Fire Overlord", 941, 8_141, (33_196, 32_102)),
        ("Ice Overlord", 944, 8_140, (33_283, 32_097)),
        ("Earth Overlord", 940, 8_106, (33_344, 32_203)),
    ] {
        let middle = game.free_beside(Position::new(x + 4, y + 4, 13)).unwrap();
        let throw = |game: &mut Game| {
            game.stand_beside(middle);
            game.throw_down(body, middle);
        };
        step(
            &game,
            "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) one:set_quest(Q .. 'BossStorage', 0) end",
        );
        for (index, (dx, dy)) in EIGHT.into_iter().enumerate() {
            if index == 7 {
                throw(&mut game);
                step(&game, &format!("none('{boss}')"));
            }
            let pillar = Position::new(x + dx, y + dy, 13);
            game.stand_beside(pillar);
            game.work(soil, pillar);
        }
        throw(&mut game);
        step(&game, &format!("only('{boss}')"));
        throw(&mut game);
        step(&game, &format!("only('{boss}')"));
        step(&game, "team[2]:teleport(me:position())");
        game.hit_as("Ann", boss, 100, "COMBAT_UNDEFINEDDAMAGE");
        step(
            &game,
            &format!(
                "none('{boss}') assert(team[2]:quest(Q .. 'BossStorage') == 1 and me:quest(Q .. 'BossStorage') < 1)"
            ),
        );
        throw(&mut game);
        step(&game, &format!("only('{boss}'):vanish()"));
        for _ in 0..101 {
            game.live(1_000);
        }
        throw(&mut game);
        step(&game, &format!("none('{boss}')"));
        let pillar = Position::new(x + 2, y, 13);
        game.stand_beside(pillar);
        game.work(soil, pillar);
        assert!(
            !game.types_at(game.position()).contains(&soil),
            "{boss}: it can be done again"
        );
    }
    quiet(&complaints);
}
