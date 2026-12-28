// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Inquisition: holy water, the vampire lord, Ungreez and the Demon Forge.

use super::*;

const NOTHING: &str = "COMBAT_UNDEFINEDDAMAGE";
const HOLY_WATER: u16 = 133;
const Q: &str = "local Q = 'U8_2.TheInquisitionQuest.'
    local function line(step) assert(me:quest(Q .. 'Questline') == step, me:quest(Q .. 'Questline')) end ";

fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 45);
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

fn step(game: &Game, source: &str) {
    game.fight(&format!("{Q}{source}"));
}

#[test]
#[ignore = "needs the content and the map"]
fn holy_water_the_count_and_the_reward() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(32658, 31929, 1)) me:set_quest(Q .. 'Questline', 4)",
    );
    game.work(HOLY_WATER, Position::new(32_658, 31_928, 1));
    step(
        &game,
        "line(5) assert(me:quest(Q .. 'Mission02') == 2) assert(not world.tile(me:position()):item(133))
        me:set_quest(Q .. 'Questline', 8) me:teleport(at(32778, 31980, 9))",
    );
    let coffin = Position::new(32_779, 31_980, 9);
    game.use_at(coffin, 1_989, UseOn::Itself { window: 1 });
    step(&game, "line(9) only('The Count')");
    game.use_at(coffin, 1_989, UseOn::Itself { window: 1 });
    step(&game, "only('The Count'):vanish()");
    for (x, y) in [(32_777, 31_982), (32_779, 31_977), (32_781, 31_982)] {
        let counter = Position::new(x, y, 9);
        let mut world = game.world.borrow_mut();
        let necklace = world.create_item(3_083, 1).unwrap();
        world.lay_down(counter, necklace).unwrap();
    }
    game.use_at(coffin, 1_989, UseOn::Itself { window: 1 });
    step(
        &game,
        "only('The Weakened Count'):vanish() none('The Count') assert(not world.tile(at(32777, 31982, 9)):item(3083))
        assert(me:give(7924, 1))",
    );
    game.use_at(coffin, 1_989, UseOn::Itself { window: 1 });
    step(
        &game,
        "none('The Weakened Count') none('The Count')
        me:set_quest(Q .. 'Questline', 12) me:teleport(at(32257, 32791, 7))",
    );
    game.work(HOLY_WATER, Position::new(32_256, 32_790, 7));
    step(
        &game,
        "line(13) only('Pirate Ghost') assert(world.tile(at(32260, 32791, 7)):item(7868))",
    );
    game.pass(11);
    step(
        &game,
        "assert(world.tile(at(32260, 32791, 7)):item(7869)) me:teleport(at(33146, 31640, 11))",
    );
    let door = Position::new(33_146, 31_639, 11);
    game.use_at(door, 5_113, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(world.tile(at(33146, 31639, 11)):item(5113)) me:set_quest(Q .. 'Questline', 18)",
    );
    game.use_at(door, 5_113, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:position() == at(33146, 31639, 11)) me:teleport(at(33158, 31640, 12))
        if #world.creatures_named('Ungreez') == 0 then world.monster('Ungreez', at(33160, 31640, 12)) end",
    );
    game.hit("Ungreez", 100, NOTHING);
    step(
        &game,
        "line(19) me:set_quest(Q .. 'Questline', 24) me:teleport(at(32318, 32251, 9))
        assert(me:quest(Q .. 'RewardRoomText') == 1) me:teleport(at(32322, 32246, 9))",
    );
    game.pull(Position::new(32_322, 32_245, 9));
    game.pull(Position::new(32_324, 32_245, 9));
    step(
        &game,
        "line(25) assert(me:carries(8096) == 1 and me:carries(8100) == 0)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_portals_of_the_demon_forge_open_for_two_minutes() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(33192, 31691, 14)) assert(me:position() ~= at(33168, 31683, 15))
        me:set_quest(Q .. 'Questline', 21) me:set_quest('U7_9.ThePitsOfInferno.ThroneBazir', 1)
        me:teleport(at(33192, 31692, 14)) me:teleport(at(33192, 31691, 14))
        assert(me:position() == at(33168, 31683, 15), tostring(me:position()))
        me:teleport(at(33230, 31633, 12)) assert(me:position() == at(33158, 31728, 11))
        me:teleport(at(33157, 31728, 11)) assert(me:position() == at(33165, 31709, 14), 'he still stands')
        me:teleport(at(33158, 31728, 11)) world.monster('Ushuriel', at(33160, 31730, 11))",
    );
    game.told();
    game.hit("Ushuriel", 100, NOTHING);
    was_told(&game, "You now have 2 minutes");
    step(
        &game,
        "me:teleport(at(33157, 31728, 11)) assert(me:position() == at(33069, 31782, 13))
        assert(me:quest(Q .. 'EnterTeleport') == 1) team[2]:teleport(at(33158, 31728, 11))",
    );
    game.pass(121);
    step(
        &game,
        "team[2]:teleport(at(33157, 31728, 11)) assert(team[2]:position() == at(33165, 31709, 14))
        assert(team[2]:quest(Q .. 'EnterTeleport') == 0)
        me:teleport(at(33232, 31733, 11))
        world.monster('Latrivan', at(33228, 31728, 11)) world.monster('Golgordan', at(33236, 31728, 11))",
    );
    game.hit("Latrivan", 100, NOTHING);
    step(
        &game,
        "me:teleport(at(33232, 31734, 11)) assert(me:position() == at(33165, 31709, 14), 'his brother stands')
        me:teleport(at(33232, 31733, 11))",
    );
    game.hit("Golgordan", 100, NOTHING);
    step(
        &game,
        "me:teleport(at(33232, 31734, 11)) assert(me:position() == at(33038, 31753, 15))
        assert(me:quest(Q .. 'EnterTeleport') == 4) me:teleport(at(33239, 31722, 11))
        assert(world.tile(at(33230, 31721, 11)):item(2162))",
    );
    let lever = Position::new(33_240, 31_722, 11);
    game.pull(lever);
    step(&game, "assert(world.tile(at(33230, 31721, 11)):item(1295))");
    game.pull(lever);
    step(
        &game,
        "assert(world.tile(at(33230, 31721, 11)):item(2162) and not world.tile(at(33230, 31721, 11)):item(1295))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_shadow_nexus_is_destroyed_in_four_steps() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let heart = Position::new(33_115, 31_702, 12);
    step(&game, "me:set_quest(Q .. 'Questline', 21)");
    game.stand_beside(heart);
    game.live(100); // the clock of the world follows
    for (from, into) in [(7_925, 7_926), (7_927, 7_928), (7_929, 7_930)] {
        game.work_on(HOLY_WATER, heart, from);
        assert!(game.types_at(heart).contains(&into), "{from}");
        // While it burns nothing helps.
        game.work_on(HOLY_WATER, heart, into);
        for _ in 0..31 {
            game.live(1_000);
        }
    }
    step(&game, "line(21)");
    game.work_on(HOLY_WATER, heart, 7_931);
    step(
        &game,
        "line(22) assert(not world.tile(me:position()):item(133))",
    );
    for _ in 0..11 {
        game.live(1_000);
    }
    assert!(game.types_at(heart).contains(&7_925));
    game.work_on(HOLY_WATER, heart, 7_925);
    for _ in 0..52 {
        game.live(1_000);
    }
    assert!(game.types_at(heart).contains(&7_925), "it heals");
    quiet(&complaints);
}
