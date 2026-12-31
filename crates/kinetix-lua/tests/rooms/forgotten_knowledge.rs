// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of Forgotten Knowledge and the ways to them.

use super::*;

const DEATH: &str = "COMBAT_DEATHDAMAGE";
const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";

const Q: &str = "local Q = 'U11_02.ForgottenKnowledge.' ";

fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 40);
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'LadyTenebrisKilled', 'LloydKilled', 'ThornKnightKilled', 'DragonkingKilled',
            'HorrorKilled', 'TimeGuardianKilled', 'LastLoreKilled', 'AccessLast' }}) do me:set_quest(Q .. name, 0) end"
    ));
    game
}

fn is_done(game: &Game, quest: &str) {
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. '{quest}') == 1, '{quest}')"
    ));
}

#[test]
#[ignore = "needs the content and the map"]
fn lloyd_falls_once_the_prisms_are_gone() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Lloyd')");
    game.hit("Cosmic Energy Prism A", 100, FIRE);
    game.fight("near(only('Cosmic Energy Prism A'), 100)");
    for prism in ["A", "B", "C", "D"] {
        game.hit("Lloyd", 200, PHYSICAL);
        game.fight(
            "near(only('Lloyd'), 100) assert(only('Lloyd'):position() == at(32799, 32826, 14))",
        );
        game.hit("Lloyd", 50, PHYSICAL);
        game.fight("near(only('Lloyd'), 100)");
        if prism == "B" {
            // Nobody destroys it in time.
            stand(&mut game, 11);
            game.fight("assert(only('Lloyd'):position().y > 32827)");
            game.hit("Lloyd", 200, PHYSICAL);
        }
        game.hit(&format!("Cosmic Energy Prism {prism}"), 300, PHYSICAL);
        game.fight(&format!(
            "none('Cosmic Energy Prism {prism}') assert(only('Lloyd'):position().y > 32827)"
        ));
    }
    game.hit("Lloyd", 200, PHYSICAL);
    game.fight("none('Lloyd')");
    is_done(&game, "LloydKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn lady_tenebris_calls_everyone_to_her() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Lady Tenebris', 2)");
    stand(&mut game, 12);
    game.fight(
        "none('Shadow Fiend')
        for _, one in ipairs(world.creatures_named('Shadow Tentacle')) do one:hurt(1000000) end",
    );
    stand(&mut game, 22);
    game.fight("assert(#world.creatures_named('Shadow Fiend') >= 2) team[2]:teleport(at(32912, 31609, 14))");
    stand(&mut game, 57);
    game.fight("assert(team[2]:position():distance(at(32912, 31599, 14)) <= 3) me:set_max_health(9000) me:set_health(9000)");
    game.pass(5);
    game.fight(
        "assert(me:health() < 9000 - 700, me:health()) only('Lady Tenebris'):hurt(10000000)",
    );
    is_done(&game, "LadyTenebrisKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_thorn_knight_unmounts_and_rages() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'PlantCounter', 5) begin('The Enraged Thorn Knight')
        assert(#world.creatures_named('Possessed Tree') == 8)
        world.creatures_named('Possessed Tree')[1]:hurt(100000)"
    ));
    stand(&mut game, 2);
    game.fight(
        "local unbound = 0
        for _, name in ipairs({ 'Unbound Blightwalker', 'Unbound Demon', 'Unbound Demon Outcast', 'Unbound Defiler' }) do
            unbound = unbound + #world.creatures_named(name)
        end
        assert(unbound == 1 and #world.creatures_named('Possessed Tree') == 7)
        only('Mounted Thorn Knight'):set_health(1000)",
    );
    game.hit("Mounted Thorn Knight", 5, DEATH);
    game.fight("assert(only('Mounted Thorn Knight'):health() >= 1000 + 45000, only('Mounted Thorn Knight'):health())");
    game.hit("Mounted Thorn Knight", 300, PHYSICAL);
    game.fight("only('Thorn Steed') near(only('The Shielded Thorn Knight'), 100)");
    game.hit("The Shielded Thorn Knight", 300, PHYSICAL);
    game.hit("The Enraged Thorn Knight", 300, PHYSICAL);
    game.fight(&format!(
        "none('The Enraged Thorn Knight') {Q} assert(me:quest(Q .. 'PlantCounter') == 0)"
    ));
    is_done(&game, "ThornKnightKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_dragonking_is_mortal_below() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    const KING: &str = "Dragonking Zyrtarch";
    const SOUL: &str = "Soul of Dragonking Zyrtarch";
    game.fight(
        "begin('Soul of Dragonking Zyrtarch') assert(#world.creatures_named('Soulcatcher') == 4)",
    );
    game.hit(KING, 50, FIRE);
    game.fight("near(only('Dragonking Zyrtarch'), 100)");
    for _ in 0..2 {
        for kind in [23_726, 23_727, 23_728] {
            game.fight("world.monster('Corrupted Soul', at(33356, 31186, 10)):hurt(100000)");
            let there = game.types_at(Position::new(33_356, 31_186, 10));
            assert!(there.contains(&kind), "{kind} {there:?}");
        }
        game.fight(
            "me:teleport(at(33356, 31186, 10)) assert(me:position().z == 11)
            only('Dragonking Zyrtarch'):teleport(at(33356, 31186, 10))
            assert(only('Soul of Dragonking Zyrtarch'):position().z == 11)",
        );
        game.hit(SOUL, 40, PHYSICAL);
        stand(&mut game, 31);
        game.fight(
            "assert(me:position().z == 10) assert(only('Dragonking Zyrtarch'):position().z == 10)",
        );
        let there = game.types_at(Position::new(33_356, 31_186, 10));
        assert!(!there.contains(&23_728), "{there:?}");
    }
    game.fight(
        "assert(only('Dragonking Zyrtarch'):health() < 75000, only('Dragonking Zyrtarch'):health())
        for _ = 1, 3 do world.monster('Corrupted Soul', at(33356, 31186, 10)):hurt(100000) end
        me:teleport(at(33356, 31186, 10)) me:teleport(at(33359, 31176, 11)) assert(me:position().z == 10)
        only('Dragonking Zyrtarch'):teleport(at(33356, 31186, 10))
        me:teleport(at(33356, 31186, 10))",
    );
    game.hit(SOUL, 100, PHYSICAL);
    game.fight("none('Soul of Dragonking Zyrtarch')");
    is_done(&game, "DragonkingKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_egg_melts_the_frozen_horror() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Melting Frozen Horror') me:teleport(at(32269, 31088, 14))");
    game.hit("Solid Frozen Horror", 50, FIRE);
    game.fight("near(only('Solid Frozen Horror'), 100)");
    game.hit("Dragon Egg", 200, PHYSICAL);
    game.fight("only('Dragon Egg')");
    game.hit("Dragon Egg", 120, FIRE);
    game.hit("Melting Frozen Horror", 40, DEATH);
    game.fight("assert(only('Melting Frozen Horror'):health() < 50000)");
    stand(&mut game, 21);
    game.fight("only('Solid Frozen Horror')");
    game.hit("Dragon Egg", 120, FIRE);
    game.hit("Melting Frozen Horror", 100, DEATH);
    game.fight("none('Melting Frozen Horror') only('Baby Dragon')");
    is_done(&game, "HorrorKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_time_guardian_goes_through_the_times() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Time Guardian')");
    stand(&mut game, 31);
    game.hit("The Freezing Time Guardian", 5, FIRE);
    game.fight("assert(#world.creatures_named('Lost Time') == 1) assert(#world.creatures_named('Time Keeper') > 0)");
    stand(&mut game, 30);
    game.fight("only('The Time Guardian')");
    stand(&mut game, 30);
    game.hit("The Blazing Time Guardian", 5, "COMBAT_ICEDAMAGE");
    game.fight(
        "local waster = only('Time Waster') waster:teleport(at(32975, 31668, 14)) me:teleport(at(32974, 31668, 14))
        waster:set_speed(0)",
    );
    let waster = {
        let world = game.world.borrow();
        // A keeper may stand there too.
        let mut there = world.creatures_at(Position::new(32_975, 31_668, 14));
        let is_waster = |&id: &_| &*world.creature(id).unwrap().name == "Time Waster";
        there.find(is_waster).unwrap()
    };
    let here = game.position();
    game.lay(23_729, 1, here);
    game.use_at(here, 23_729, UseOn::Creature(waster));
    game.fight("none('Time Waster') assert(only('The Blazing Time Guardian'):health() < 280000)");
    game.hit("The Blazing Time Guardian", 200, "COMBAT_ICEDAMAGE");
    is_done(&game, "TimeGuardianKilled");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_last_lore_keeper_comes_after_the_glyph() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    const POWERS: &str = "for _, one in ipairs(world.creatures_named('Bound Astral Power')) do one:hurt(1000000) end";
    game.fight("begin('The Last Lore Keeper', 3) assert(#world.creatures_named('Bound Astral Power') == 4)");
    was_told(&game, "The Astral Glyph begins to draw");
    // Into a side room and out of it, once its power has fallen.
    game.fight(
        "me:teleport(at(31978, 32842, 14)) assert(me:position().z == 15, tostring(me:position()))",
    );
    stand(&mut game, 2);
    game.fight(POWERS);
    was_told(&game, "The destruction of the power source");
    game.fight(
        "me:teleport(at(31977, 32845, 15)) assert(me:position().z == 14)
        local before = me:position()
        me:teleport(at(31994, 32842, 14)) assert(me:position().z == 14)
        team[2]:teleport(at(31994, 32842, 14)) assert(team[2]:position().z == 15)
        team[2]:teleport(at(31993, 32845, 15)) me:teleport(at(31986, 32851, 14))",
    );
    game.hit("A Shielded Astral Glyph", 50, FIRE);
    game.fight("near(only('A Shielded Astral Glyph'), 100)");
    game.hit("The Astral Source", 300, PHYSICAL);
    game.pass(1);
    game.fight("near(only('The Distorted Astral Source'), 5, 3)");
    game.hit("An Astral Glyph", 60, "COMBAT_HOLYDAMAGE");
    stand(&mut game, 1);
    for _ in 0..150 {
        game.fight("for _, one in ipairs(world.creatures_named('The Distorted Astral Source')) do one:set_health(8000) end");
        stand(&mut game, 1);
    }
    // The powers are back, and so is the shield.
    game.fight(
        "assert(#world.creatures_named('Bound Astral Power') == 4) near(only('The Astral Source'), 50, 3)
        assert(only('A Shielded Astral Glyph'):health() < 250000)",
    );
    game.hit("The Astral Source", 300, PHYSICAL);
    game.pass(1);
    game.hit("An Astral Glyph", 300, "COMBAT_HOLYDAMAGE");
    game.fight("near(only('The Last Lore Keeper'), 100) none('Bound Astral Power') none('The Distorted Astral Source')");
    game.hit("The Last Lore Keeper", 300, "COMBAT_HOLYDAMAGE");
    game.fight("none('The Last Lore Keeper')");
    is_done(&game, "LastLoreKilled");
    // Whoever lets the glyph draw all of it is expelled.
    game.fight("begin('The Last Lore Keeper')");
    stand(&mut game, 182);
    game.fight("assert(me:position():distance(at(32035, 32859, 14)) <= 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_ways_of_forgotten_knowledge() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The last gate asks for the six others.
    game.fight(&format!(
        "{Q} me:teleport(at(32332, 32096, 7)) me:teleport(at(32332, 32094, 7)) assert(me:position().z == 7)
        for _, name in ipairs({{ 'LadyTenebrisKilled', 'LloydKilled', 'ThornKnightKilled', 'DragonkingKilled',
            'HorrorKilled', 'TimeGuardianKilled' }}) do me:set_quest(Q .. name, 1) end
        me:teleport(at(32332, 32094, 7)) assert(me:position().z == 13)"
    ));
    // The levers of the replicas.
    game.fight(
        "for x = 32796, 32805 do world.monster('Iron Servant Replica', at(x, 32822, 13), true) end",
    );
    for x in [32_792, 32_840] {
        let lever = Position::new(x, 32_820, 13);
        game.stand_beside(lever);
        game.use_at(lever, 9_125, UseOn::Itself { window: 1 });
    }
    was_told(&game, "5 diamond entities");
    game.fight(&format!(
        "{Q} assert(#world.creatures_named('Golden Servant Replica') + #world.creatures_named('Diamond Servant Replica') > 0)
        me:set_quest(Q .. 'GoldenServantCounter', 0) me:set_quest(Q .. 'DiamondServantCounter', 0)"
    ));
    let gate = Position::new(32_815, 32_870, 13);
    for kind in ["Golden", "Diamond"] {
        assert!(!game.types_at(gate).contains(&10_840));
        for _ in 0..5 {
            game.fight("for _, one in ipairs(world.creatures_named('Golden Servant Replica')) do one:vanish() end
                for _, one in ipairs(world.creatures_named('Diamond Servant Replica')) do one:vanish() end
                me:teleport(at(32815, 32874, 13))");
            game.fight(&format!(
                "world.monster('{kind} Servant Replica', at(32815, 32876, 13), true)"
            ));
            game.hit(&format!("{kind} Servant Replica"), 1_000, PHYSICAL);
        }
    }
    assert!(game.types_at(gate).contains(&10_840));
    game.place(gate);
    assert_eq!(game.position(), Position::new(32_760, 32_876, 14));
    // The glade: a birch, and the tree that blooms.
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'PlantCounter', 4) me:set_quest(Q .. 'BirdCounter', 3) me:end_boss_wait('The Enraged Thorn Knight')"
    ));
    let soil = Position::new(32_742, 32_109, 10);
    game.stand_beside(soil);
    game.work(23_811, soil);
    game.work(23_810, soil);
    assert!(game.types_at(soil).contains(&23_815));
    let before = Position::new(32_737, 32_117, 10);
    let way = Position::new(32_736, 32_117, 10);
    game.place(before);
    game.work_on(23_810, Position::new(32_737, 32_116, 10), 6_180);
    was_told(&game, "Suddenly the area brightens");
    game.place(way);
    assert_eq!(game.position(), Position::new(32_720, 32_927, 14));
    game.pass(601);
    assert!(game.types_at(soil).contains(&23_814));
    assert!(!game.types_at(way).contains(&775));
    quiet(&complaints);
}
