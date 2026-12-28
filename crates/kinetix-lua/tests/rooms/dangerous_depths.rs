// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The warzones IV, V and VI and the daily tasks of the Dangerous Depths.

use super::*;

const DEATH: &str = "COMBAT_DEATHDAMAGE";
const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";

const Q: &str = "local Q = 'U11_50.DangerousDepths.' ";

fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 45);
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn thirty_crystals_open_a_warzone_boss() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let geode = Position::new(33_459, 32_267, 15);
    game.fight(
        "for index, one in ipairs(team) do
            one:end_boss_wait('The Baron from Below') one:teleport(at(33462, 32267 + index % 2, 15))
        end
        me:teleport(at(33460, 32268, 15))",
    );
    for _ in 0..30 {
        game.fight("assert(#world.creatures_named('The Baron from Below') == 0)");
        game.work_on(27_713, geode, 27_510);
    }
    game.fight(
        "only('The Baron from Below') assert(not world.tile(me:position()):item(27713))
        assert(world.tile(at(33460, 32267, 15)):item(1949) and not world.tile(at(33460, 32267, 15)):item(388))",
    );
    // More of them do nothing while it is open.
    game.work_on(27_713, geode, 27_510);
    game.fight(
        "assert(world.tile(me:position()):item(27713))
        me:teleport(at(33460, 32267, 15)) team[2]:teleport(at(33460, 32267, 15))
        local room = world.boss_room_of('The Baron from Below')
        assert(#room.region:players() == 2) assert(me:boss_wait_left('The Baron from Below') > 14000)
        me:teleport(at(33462, 32267, 15)) me:teleport(at(33460, 32267, 15))
        assert(#room.region:players() == 1, 'who left may not come back')",
    );
    game.pass(9);
    game.fight("me:teleport(at(33460, 32268, 15)) assert(world.tile(at(33460, 32267, 15)):item(388) and not world.tile(at(33460, 32267, 15)):item(1949))");
    game.work_on(27_713, geode, 27_510);
    game.fight("assert(world.tile(me:position()):item(27713))");
    game.hit_as("Ann", "The Baron from Below", 100, DEATH);
    game.fight(
        "none('The Baron from Below') team[2]:teleport(at(33650, 32312, 15))
        assert(team[2]:position() == at(33668, 32301, 15), tostring(team[2]:position()))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_baron_eats_unless_his_meal_is_killed() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Baron from Below', 2)");
    game.hit("The Baron from Below", 80, DEATH);
    stand(&mut game, 16);
    game.fight("only('The Hungry Baron from Below') only('Organic Matter')");
    game.hit("The Hungry Baron from Below", 50, DEATH);
    stand(&mut game, 11);
    game.fight("near(only('The Baron from Below'), 65, 8) none('Organic Matter')");
    stand(&mut game, 15);
    game.fight(
        "only('Organic Matter'):hurt(1000000) only('The Baron from Below')
        assert(#world.creatures_named('Aggressive Matter') == 4)",
    );
    game.hit("The Baron from Below", 100, DEATH);
    game.fight("none('The Baron from Below')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_count_is_fed_by_fire() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("local room = begin('The Count of the Core', 2) assert(#room.region:monsters('Ember Beast') == 4)");
    game.hit("The Count of the Core", 60, DEATH);
    game.pass(1);
    game.fight(
        "only('Snail Slime'):hurt(1000000) only('The Count of the Core')
        for _, one in ipairs(world.creatures_named('Ember Beast')) do one:hurt(1000000) end",
    );
    // The pipes glow before they blow; none keeps glowing.
    let glowing = "(function() local all = 0
        for _, place in ipairs(world.between(at(33672, 32330, 15), at(33691, 32339, 15))) do
            local tile = world.tile(place)
            if tile and tile:item(27467) then all = all + 1 end
        end return all end)()";
    let mut most = 0;
    for _ in 0..14 {
        stand(&mut game, 1);
        most = most.max(game.number(glowing));
    }
    assert_eq!(most, 4);
    game.hit("The Count of the Core", 100, DEATH);
    game.fight("none('The Count of the Core') world.boss_room_of('The Count of the Core'):empty()");
    assert_eq!(game.number(glowing), 0);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_duke_is_kept_by_his_hearts() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Duke of the Depths', 2)");
    game.hit("The Duke of the Depths", 50, PHYSICAL);
    stand(&mut game, 31);
    game.fight("assert(#world.creatures_named('Fiery Heart') == 5)");
    game.hit("The Fire Empowered Duke", 40, DEATH);
    game.fight(
        "near(only('The Fire Empowered Duke'), 100)
        for _, one in ipairs(world.creatures_named('Fiery Heart')) do one:hurt(1000000) end
        near(only('The Duke of the Depths'), 50, 5)",
    );
    stand(&mut game, 41);
    game.fight("only('The Fire Empowered Duke')");
    stand(&mut game, 21);
    game.fight("only('The Duke of the Depths') assert(#world.creatures_named('Fiery Blood') == 5) none('Fiery Heart')");
    game.hit("The Duke of the Depths", 100, DEATH);
    game.fight("none('The Duke of the Depths')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_points_of_a_faction_open_its_warzone() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let funnel = Position::new(33_993, 32_265, 14);
    game.fight(&format!(
        "{Q} for warzone = 1, 3 do me:set_quest('U9_60.BigfootsBurden.Warzone' .. warzone .. 'Access', 0) end
        me:set_quest(Q .. 'Access.LavaPumpWarzoneIV', 0) me:set_quest(Q .. 'Access.TimerWarzoneIV', 0)
        me:set_quest(Q .. 'Gnomes.Points', 14)
        me:teleport(at(33829, 32186, 14)) me:teleport(at(33829, 32187, 14))
        assert(me:position() == at(33829, 32186, 14), tostring(me:position()))
        me:set_quest(Q .. 'Gnomes.Points', 17) me:teleport(at(33829, 32187, 14))
        assert(me:position() == at(33982, 32236, 14), tostring(me:position()))
        me:teleport(at(33826, 32172, 14)) me:teleport(at(33827, 32172, 14))
        assert(me:position().z == 14, 'the lava still flows')
        me:teleport(at(33993, 32267, 14))"
    ));
    game.stand_beside(funnel);
    game.use_at(funnel, 27_501, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Gnomes.Points') == 2 and me:quest(Q .. 'Access.LavaPumpWarzoneIV') == 1)
        me:teleport(at(33827, 32172, 14)) assert(me:position() == at(33534, 32184, 15), tostring(me:position()))
        assert(me:quest(Q .. 'Access.LavaPumpWarzoneIV') == 0)
        me:teleport(at(33827, 32172, 14)) assert(me:position().z == 15, 'free for eight hours')"
    ));
    game.pass(61);
    assert!(game.types_at(funnel).contains(&27_501));
    let pump = Position::new(33_673, 32_304, 15);
    game.stand_beside(pump);
    game.use_at(pump, 27_501, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Bosses.TheBaronFromBelowAchiev') == 1)"
    ));
    let crystal = Position::new(33_428, 32_181, 15);
    game.stand_beside(crystal);
    game.use_at(crystal, 27_503, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Crystals.WarzoneIV.BigCrystal1') > 1000)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_daily_tasks_can_be_done() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The barrel out of the depot, lit among the growth.
    let lever = Position::new(33_841, 32_080, 14);
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'Scouts.Growth', 1) me:set_quest(Q .. 'Scouts.BarrelCount', 0)
        me:set_quest(Q .. 'Scouts.FirstBarrel', 0)"
    ));
    game.stand_beside(lever);
    game.pull(lever);
    game.pull(lever);
    game.fight(
        "local all = 0
        for _, item in ipairs(world.tile(at(33838, 32077, 14)):items()) do
            if item:type() == 27491 then all = all + 1 item:move_to(at(33882, 32064, 14)) end
        end
        assert(all == 1, all) me:teleport(at(33884, 32064, 14)) me:set_health(1000000)",
    );
    let barrel = Position::new(33_882, 32_064, 14);
    game.stand_beside(barrel);
    game.use_at(barrel, 27_491, UseOn::Itself { window: 1 });
    game.pass(6);
    assert!(!game.types_at(barrel).contains(&27_492));
    // The measures, once in each place.
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Scouts.BarrelCount') == 1 and me:health() < 1000000)
        me:set_quest(Q .. 'Gnomes.Measurements', 1)
        for _, name in ipairs({{ 'LocationCount', 'LocationA', 'LocationB' }}) do me:set_quest(Q .. 'Gnomes.' .. name, 0) end
        me:teleport(at(33970, 32144, 14))"
    ));
    let here = game.position();
    game.lay(27_307, 1, here);
    game.use_at(here, 27_307, UseOn::Itself { window: 1 });
    game.use_at(here, 27_307, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Gnomes.LocationCount') == 1)
        -- The escorts.
        me:set_quest(Q .. 'Gnomes.Ordnance', 2) me:set_quest(Q .. 'Gnomes.GnomesCount', 0)
        me:set_quest(Q .. 'Dwarves.Home', 1) me:set_quest(Q .. 'Dwarves.Prisoners', 0) me:set_quest(Q .. 'Dwarves.LostExiles', 0)
        me:teleport(at(33865, 32177, 14))
        world.monster('Lost Gnome', at(33866, 32177, 14)):teleport(at(33863, 32176, 14))
        assert(me:quest(Q .. 'Gnomes.GnomesCount') == 1, me:quest(Q .. 'Gnomes.GnomesCount'))
        me:teleport(at(33774, 32251, 14))
        world.monster('Captured Dwarf', at(33775, 32252, 14)):teleport(at(33773, 32249, 14))
        assert(me:quest(Q .. 'Dwarves.Prisoners') == 1)
        -- The Lost count only away from their homes.
        me:teleport(at(33800, 32300, 14))"
    ));
    for (home, counts) in [(true, 0), (false, 1)] {
        game.fight(&format!(
            "local place = me:position()
            for _, one in ipairs(world.around(place, 20)) do if one:is_monster() then one:vanish() end end
            if {home} then assert(world.monster('Makeshift Home', place:offset(2, 0))) end
            assert(world.monster('Lost Exile', place:offset(1, 0))):set_speed(0)"
        ));
        game.fight("me:set_health(1000000)");
        game.hit("Lost Exile", 200, PHYSICAL);
        game.fight("assert(#world.around(me:position(), 1) <= 5, 'it lives')");
        game.fight(&format!(
            "{Q} assert(me:quest(Q .. 'Dwarves.LostExiles') == {counts}, me:quest(Q .. 'Dwarves.LostExiles'))"
        ));
    }
    quiet(&complaints);
}
