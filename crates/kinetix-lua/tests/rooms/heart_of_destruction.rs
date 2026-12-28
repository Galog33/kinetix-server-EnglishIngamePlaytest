// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The trials and the bosses of Heart of Destruction.

use super::*;

#[test]
#[ignore = "needs the content and the map"]
fn the_trials_of_the_heart_of_destruction_open_the_way() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let kill = |game: &Game, name: &str| {
        game.fight(&format!(
            "for _, one in ipairs(world.creatures_named('{name}')) do if one:health() > 0 then one:hurt(one:health()) end end"
        ));
    };
    game.fight("begin('the chargers', 5) assert(#world.creatures_named('Charger') == 10, #world.creatures_named('Charger'))");
    kill(&game, "Charger");
    stand(&mut game, 7);
    game.fight("assert(#world.creatures_named('Charger') >= 10, #world.creatures_named('Charger') .. ' chargers')");
    let below = |game: &Game| {
        game.number("(function() local n = 0 for _, one in ipairs(team) do n = n + (one:position().z == 15 and 1 or 0) end return n end)()")
    };
    game.fight("for index, one in ipairs(team) do one:teleport(at(32150 + index, 31358, 14)) end");
    stand(&mut game, 19);
    assert_eq!(below(&game), 3);
    was_told(&game, "A shift in polarity");
    stand(&mut game, 10);
    assert_eq!(below(&game), 0);
    stand(&mut game, 25);
    assert_eq!(below(&game), 2);
    kill(&game, "Overcharge");
    was_told(&game, "You have reached enough charges");
    game.fight(
        "assert(team[5]:quest('U10_94.HeartOfDestruction.Chargers') == 1)
        world.boss_room_of('the chargers'):empty()",
    );

    game.fight(
        "begin('the cracklers', 4)
        assert(#world.creatures_named('Crackler') == 10)
        for index, place in ipairs({ at(32197, 31322, 14), at(32202, 31328, 14), at(32208, 31324, 14) }) do
            team[index]:teleport(place)
        end",
    );
    game.pass(1);
    game.fight("none('Depolarized Crackler') team[4]:teleport(at(32210, 31334, 14))");
    game.wait(100);
    game.fight("assert(#world.creatures_named('Depolarized Crackler') == 10) none('Crackler')");
    was_told(&game, "Your presence begins to polarize the area!");
    stand(&mut game, 10);
    game.fight("assert(#world.creatures_named('Crackler') == 10)");
    game.fight("for index, place in ipairs({ at(32202, 31325, 14), at(32201, 31334, 14), at(32215, 31332, 14), at(32208, 31320, 14) }) do
            team[index]:teleport(place)
        end");
    game.wait(100);
    kill(&game, "Depolarized Crackler");
    was_told(&game, "You have reached enough charges");
    game.fight(
        "assert(me:quest('U10_94.HeartOfDestruction.Cracklers') == 1)
        world.boss_room_of('the cracklers'):empty()
        assert(not world.tile(at(32202, 31325, 14)):item(23471))",
    );

    game.fight("begin('the unstable sparks', 2)");
    stand(&mut game, 11);
    game.fight("assert(#world.creatures_named('Unstable Spark') == 15)");
    stand(&mut game, 7);
    game.fight("none('Unstable Spark')");
    stand(&mut game, 2);
    kill(&game, "Unstable Spark");
    was_told(&game, "The room is fully charged up!");
    game.fight(
        "assert(me:quest('U10_94.HeartOfDestruction.Sparks') == 1)
        world.boss_room_of('the unstable sparks'):empty()",
    );
    let complained = complaints.take();
    assert!(complained.is_empty(), "{complained}");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_minions_of_the_world_devourer_change_as_they_are_hurt() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Anomaly')");
    game.hit("Anomaly", 60, "COMBAT_ICEDAMAGE");
    game.fight(
        "none('Anomaly') local charged = only('Charged Anomaly') assert(charged:health() == 18000)",
    );
    game.hit("Charged Anomaly", 90, "COMBAT_ICEDAMAGE");
    for _ in 0..3 {
        game.fight("only('Charged Anomaly'):hurt(6000)");
        game.wait(10);
    }
    game.fight("near(only('Anomaly'), 75)");
    for share in [50, 25, 5] {
        game.hit("Anomaly", 60, "COMBAT_ICEDAMAGE");
        game.fight("only('Charged Anomaly'):hurt(18000)");
        game.wait(10);
        game.fight(&format!("near(only('Anomaly'), {share})"));
    }
    game.hit("Anomaly", 60, "COMBAT_ICEDAMAGE");
    was_told(&game, "The Anomaly has been defeated.");
    game.fight(
        "none('Charged Anomaly')
        assert(me:quest('U10_94.HeartOfDestruction.Anomaly') == 1 and me:quest('U10_94.HeartOfDestruction.Charges') == 1)
        me:teleport(at(32261, 31250, 14))
        assert(me:position():distance(at(32216, 31380, 14)) <= 1, tostring(me:position()))",
    );

    game.fight("begin('Rupture')");
    game.hit("Rupture", 60, "COMBAT_ICEDAMAGE");
    game.fight("near(only('Rupture'), 80) only('Damage Resonance')");
    game.hit("Rupture", 60, "COMBAT_ICEDAMAGE");
    game.fight(
        "local boss = only('Rupture')
        assert(boss:health() > boss:max_health() * 0.8 + 4000, boss:health())
        only('Damage Resonance'):hurt(20000)",
    );
    game.hit("Rupture", 10, "COMBAT_ICEDAMAGE");
    game.fight("near(only('Rupture'), 71, 2) world.boss_room_of('Rupture'):empty()");

    game.fight("begin('Realityquake') only('Foreshock')");
    game.hit("Foreshock", 60, "COMBAT_PHYSICALDAMAGE");
    game.fight("none('Foreshock') near(only('Aftershock'), 100)");
    game.hit("Aftershock", 60, "COMBAT_EARTHDAMAGE");
    game.fight("none('Aftershock') near(only('Foreshock'), 80)");
    for share in [60, 40, 20, 10] {
        game.hit("Foreshock", 60, "COMBAT_PHYSICALDAMAGE");
        game.hit("Aftershock", 60, "COMBAT_EARTHDAMAGE");
        game.fight(&format!("near(only('Foreshock'), {share})"));
    }
    game.hit("Foreshock", 60, "COMBAT_PHYSICALDAMAGE");
    game.fight("near(only('Aftershock'), 10)");
    game.hit("Aftershock", 60, "COMBAT_EARTHDAMAGE");
    game.fight("only('Realityquake')");
    game.hit("Realityquake", 150, "COMBAT_EARTHDAMAGE");
    was_told(&game, "The Realityquake has been defeated.");

    game.fight("begin('Eradicator') only('Eradicator'):set_health(200000)");
    stand(&mut game, 75);
    game.fight("local boss = only('Eradicator') assert(math.abs(boss:health() - 200000) < 20000, boss:health())");
    stand(&mut game, 9);
    game.fight("only('Eradicator'):hurt(290000)");
    was_told(&game, "The Eradicator has been defeated.");

    game.fight("begin('Outburst')");
    game.hit("Outburst", 60, "COMBAT_ICEDAMAGE");
    game.fight("none('Outburst') only('Charging Outburst'):hurt(12000)");
    game.fight("near(only('Outburst'), 80)");
    game.hit("Outburst", 60, "COMBAT_ICEDAMAGE");
    // It blows up by itself, which hurts.
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(100000) one:set_health(100000) end",
    );
    game.pass(13);
    game.fight("none('Charging Outburst') assert(me:health() < 99000, me:health()) near(only('Outburst'), 60) only('Outburst'):hurt(290000)");
    was_told(&game, "The Outburst has been defeated.");
    let complained = complaints.take();
    assert!(complained.is_empty(), "{complained}");
}

#[test]
#[ignore = "needs the content and the map"]
fn three_teams_reach_the_world_devourer() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "local room = world.boss_room_of('World Devourer')
        for index, x in ipairs({ 32271, 32271, 32272 }) do team[index]:teleport(at(x, 31373 + index, 14)) end
        room:pull(me)
        assert(not room.fight)",
    );
    was_told(&game, "You need at least 3 players, each in a column.");
    game.fight(
        "team[3]:teleport(at(32273, 31375, 14)) team[2]:teleport(at(32272, 31374, 14))
        world.boss_room_of('World Devourer'):pull(me)
        assert(not world.boss_room_of('World Devourer').fight)",
    );
    was_told(&game, "You need 5 charges of destruction");
    game.fight(
        "for _, one in ipairs(team) do one:set_quest('U10_94.HeartOfDestruction.Charges', 6) end
        local room = world.boss_room_of('World Devourer')
        room:pull(me)
        assert(me:quest('U10_94.HeartOfDestruction.Charges') == 1)
        assert(me:position():distance(at(32244, 31381, 14)) <= 1)
        only('The Hunger') only('The Rage') only('The Destruction')",
    );
    stand(&mut game, 30);
    game.fight(
        "assert(me:position():distance(at(32299, 31372, 14)) <= 2, tostring(me:position()))
        assert(team[3]:position():distance(at(32271, 31316, 14)) <= 2)
        assert(team[2]:position():distance(at(32244, 31372, 14)) <= 2)
        only('The Hunger'):hurt(300000)",
    );
    // Only one of them fell, so it is back.
    stand(&mut game, 30);
    game.fight("for _, name in ipairs({ 'The Hunger', 'The Rage', 'The Destruction' }) do only(name):hurt(300000) end");
    // A disruption that nobody kills.
    game.fight("world.boss_room_of('World Devourer'):bring('Disruption', at(32266, 31320, 14))");
    stand(&mut game, 16);
    game.fight("assert(#world.creatures_named('Charged Disruption') >= 1)");
    stand(&mut game, 14);
    was_told(&game, "THE WORLD DEVOURER AWAITS YOU!");
    game.fight(
        "for index = 1, 3 do assert(team[index]:position():distance(at(32272, 31357, 14)) <= 6) end
        only('World Devourer'):hurt(30000)",
    );
    was_told(&game, "VICTORY! THE WORLD DEVOURER HAS FALLEN!");
    game.fight(
        "assert(me:quest('U10_94.HeartOfDestruction.WorldDevourer') == 1 and #world.boss_room_of('World Devourer').region:monsters() == 0)
        me:teleport(at(32281, 31348, 14))
        assert(me:position():distance(at(32112, 31375, 14)) <= 1)",
    );
    game.place(Position::new(32_113, 31_371, 14));
    game.use_at(
        Position::new(32_113, 31_370, 14),
        2_478,
        UseOn::Itself { window: 1 },
    );
    was_told(&game, "You have found an energetic backpack.");
    let complained = complaints.take();
    assert!(complained.is_empty(), "{complained}");
}
