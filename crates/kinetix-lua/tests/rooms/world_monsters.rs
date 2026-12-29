// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What monsters do that is not told in their files, and what goes on in the
//! world by itself.

use super::*;

const HELPERS: &str = "local function count(name) return #world.creatures_named(name) end
    local function one(name) return assert(world.creatures_named(name)[1], 'no ' .. name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name .. ', not ' .. amount) end
    local function is(who, x, y, z) assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function near(value, wanted, by) assert(math.abs(value - wanted) <= by, value .. ' is not ' .. wanted) end
    local function fall(name) for _, it in ipairs(world.creatures_named(name)) do if it:exists() and it:health() > 0 then it:set_immune(false) it:hurt(it:health()) end end end\n";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// So many points of damage from the player to the only one of a name.
fn blow(game: &Game, name: &str, damage: u32, element: &str) {
    let source = format!(
        "for _, one in ipairs(Game.getSpectators(Player('Tester'):getPosition(), false, false, 30, 30, 30, 30)) do
            if one:getName():lower() == ([[{name}]]):lower() then
                return doTargetCombatHealth(Player('Tester'), one, {element}, -{damage}, -{damage}, 0, ORIGIN_SPELL)
            end
        end
        error([[there is no {name}]])"
    );
    game.engine.run_old("a blow", &source).unwrap();
    game.engine.settle(game.now);
}

fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

fn heard(game: &Game, text: &str) {
    let events = format!("{:?}", game.events());
    assert!(events.contains(text), "{text}: {events}");
}

/// How many of a name nobody sees, and how many are seen.
fn seen(game: &Game, name: &str) -> (usize, usize) {
    let world = game.world.borrow();
    let all = world.creatures_named(name);
    let hidden = all
        .iter()
        .filter(|&&id| world.creature(id).unwrap().is_invisible());
    let hidden = hidden.count();
    (hidden, all.len() - hidden)
}

#[test]
#[ignore = "needs the content and the map"]
fn omrafir_bursts_into_fighters_and_comes_back() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(33586, 32384, 12))
        local boss = world.monster('Omrafir', at(33587, 32378, 12))
        boss:summon('Flame of Omrafir') boss:credit(me, 5000) boss:set_health(150000)",
    );
    // Half of his health is not enough by itself.
    blow(&game, "Omrafir", 1_000, "COMBAT_ENERGYDAMAGE");
    step(&game, "there('Omrafir', 1) fall('Flame of Omrafir')");
    game.wait(100);
    for turn in 1..=3 {
        step(
            &game,
            "there('Omrafir', 0) there('Flame of Omrafir', 0) there('Hellfire Fighter', 9) fall('Hellfire Fighter')",
        );
        game.wait(100);
        step(
            &game,
            "there('Omrafir', 1) local boss = one('Omrafir') assert(boss:health() < 160000, 'health') is(boss, 33587, 32378, 12)
            local mine = 0 for _, wound in ipairs(boss:wounds()) do if wound.by == me then mine = mine + wound.damage end end assert(mine >= 5000, 'mine ' .. mine)",
        );
        step(
            &game,
            "one('Omrafir'):summon('Flame of Omrafir') fall('Flame of Omrafir')",
        );
        game.wait(100);
        if turn == 3 {
            step(&game, "there('Omrafir', 1) there('Hellfire Fighter', 0)");
        }
    }
    step(&game, "fall('Omrafir') there('Omrafir', 0)");
    game.wait(100);
    step(&game, "there('Hellfire Fighter', 0)");
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_pale_count_goes_down_to_his_sanctuary() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(32967, 32423, 14)) world.monster('The Pale Count', at(32969, 32420, 14)):credit(me, 700)",
    );
    blow(&game, "The Pale Count", 15_000, "COMBAT_ENERGYDAMAGE");
    step(&game, "is(one('The Pale Count'), 32969, 32420, 14)");
    game.events();
    blow(&game, "The Pale Count", 30_000, "COMBAT_ENERGYDAMAGE");
    game.wait(100);
    heard(&game, "Dare to follow me");
    step(
        &game,
        "local count = one('The Pale Count') is(count, 32972, 32419, 15) assert(count:health() == count:max_health())
        local mine = 0 for _, wound in ipairs(count:wounds()) do if wound.by == me then mine = mine + wound.damage end end assert(mine >= 700)
        me:teleport(at(32972, 32422, 15))",
    );
    blow(&game, "The Pale Count", 40_000, "COMBAT_ENERGYDAMAGE");
    game.wait(100);
    game.events();
    step(
        &game,
        "assert(one('The Pale Count'):position().z == 15) assert(one('The Pale Count'):health() < 25000, 'again ' .. one('The Pale Count'):health())
        assert(one('The Pale Count'):summon('Nightfiend'))",
    );
    game.wait(100);
    heard(&game, "Out of the dark I call you");
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn some_heal_themselves_when_little_is_left() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:teleport(at(33586, 32380, 12)) world.monster('White Pale', me:position():offset(2, 0))",
    );
    blow(&game, "White Pale", 1, "COMBAT_ENERGYDAMAGE");
    step(&game, "one('White Pale'):set_health(120)");
    blow(&game, "White Pale", 30, "COMBAT_ENERGYDAMAGE");
    game.wait(50);
    step(
        &game,
        "assert(one('White Pale'):health() > 400, one('White Pale'):health()) one('White Pale'):set_health(80)",
    );
    blow(&game, "White Pale", 10, "COMBAT_ENERGYDAMAGE");
    game.wait(50);
    step(&game, "assert(one('White Pale'):health() < 100, 'twice') one('White Pale'):vanish()
        me:set_max_mana(5000) me:fill_mana(5000) world.monster('Hirintror', me:position():offset(2, 0))");
    game.events();
    blow(&game, "Hirintror", 10, "COMBAT_ENERGYDAMAGE");
    game.wait(50);
    heard(&game, "snirr!");
    step(
        &game,
        "assert(me:mana() < 4970, me:mana()) one('Hirintror'):set_health(250)",
    );
    blow(&game, "Hirintror", 20, "COMBAT_LIFEDRAIN");
    game.wait(50);
    step(&game, "assert(one('Hirintror'):health() > 1000) one('Hirintror'):vanish()
        local boss = world.monster('Gaz\\'haragoth', me:position():offset(3, 0)) boss:set_health(44000)");
    game.events();
    blow(&game, "Gaz'haragoth", 2_000, "COMBAT_ENERGYDAMAGE");
    game.wait(100);
    heard(&game, "begins to draw on the nightmares");
    step(&game, "assert(one('Gaz\\'haragoth'):health() < 100000)");
    game.pass(9);
    step(
        &game,
        "assert(one('Gaz\\'haragoth'):health() > 300000, one('Gaz\\'haragoth'):health()) one('Gaz\\'haragoth'):vanish() for _, it in ipairs(world.creatures_named('Minion of Gaz\\'haragoth')) do it:vanish() end",
    );
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn monsters_turn_into_others() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "local here = me:position()
        world.monster('Egg', here:offset(1, 0)) world.monster('Lesser Death Minion', here:offset(-1, 0))
        world.monster('Minion of Gaz\\'haragoth', here:offset(0, 2)):hurt(1000000)
        local way = world.tile(here:offset(0, 2)):item(20121) assert(way and way:attribute('action_id') == 33542, 'way')",
    );
    game.pass(7);
    game.wait(100);
    step(&game, "there('Greater Death Minion', 1) there('Egg', 1)");
    game.pass(3);
    step(&game, "there('Egg', 0) there('Spawn of the Welter', 1)");
    game.pass(4);
    step(
        &game,
        "there('Greater Death Minion', 0) there('Superior Death Minion', 1)
        for _ = 1, 150 do world.monster('Northern Pike', me:position()):hurt(1000000) end
        local slipped = count('Slippery Northern Pike') assert(slipped > 2 and slipped < 40, slipped)",
    );
    game.pass(47);
    step(
        &game,
        "assert(not world.tile(me:position():offset(0, 2)):item(20121), 'stays')
        world.set_storage(30056, time() + 100) local cobra = world.monster('Cobra Scout', me:position():offset(3, 3))
        assert(cobra:health() == math.floor(cobra:max_health() * 0.75)) world.set_storage(30056, 0)
        cobra = world.monster('Cobra Scout', me:position():offset(3, 3)) assert(cobra:health() == cobra:max_health())
        local lion = world.monster('Lion Commander', me:position():offset(4, 0)) assert(#lion:summons() == 5, #lion:summons())",
    );
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn zavarash_hides_until_something_burns_him() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "local room = world.boss_room_of('Zavarash') room:begin({ me }, room.arrives) there('Zavarash', 2)",
    );
    step(
        &game,
        "for _, it in ipairs(world.creatures_named('Zavarash')) do it:wound({ element = 'life drain', from = 500, to = 500, by = me }) end",
    );
    game.pass(2);
    step(
        &game,
        "local boss = world.boss_room_of('Zavarash').fight.boss
        for _, it in ipairs(world.creatures_named('Zavarash')) do
            assert((it:health() < it:max_health()) == (it == boss), 'hurt ' .. it:health())
        end",
    );
    assert_eq!(seen(&game, "Zavarash"), (1, 1));
    step(
        &game,
        "world.boss_room_of('Zavarash').fight.boss:afflict('fire', 9, { 10, 10, 10 })",
    );
    game.pass(2);
    assert_eq!(seen(&game, "Zavarash"), (0, 2));
    step(
        &game,
        "world.boss_room_of('Zavarash'):empty() there('Zavarash', 0)",
    );
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_world_goes_on_by_itself() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.pass(1);
    step(
        &game,
        "there('Rashid', 1) string.rashid = one('Rashid'):position()
        me:give_mount('Rented Horse') me:set_quest('U9_1.HorseStationWorldChange.Timer', time() + 50) assert(me:has_mount('Rented Horse'))",
    );
    game.pass(61);
    step(&game, "assert(me:has_mount('Rented Horse'), 'too soon')");
    game.later(60);
    game.events();
    game.pass(61);
    heard(&game, "Your contract with your horse expired");
    // A day later he is elsewhere, and there is still one of him.
    game.later(86_400);
    game.wait(86_400_000);
    game.pass(2);
    step(
        &game,
        "there('Rashid', 1) assert(one('Rashid'):position() ~= string.rashid, 'stays')",
    );
    // The sound of a city is told once to each. The parts of the map are not
    // read here.
    step(
        &game,
        "string.part = 'Thais City' world.map_part = function(where) return where == me:position() and string.part or nil end",
    );
    game.events();
    game.pass(8);
    let sounds = |game: &Game| {
        let events = game.events();
        events
            .iter()
            .filter(|it| format!("{it:?}").contains("133, 0,"))
            .count()
    };
    assert_eq!(sounds(&game), 5);
    step(&game, "string.part = 'Elsewhere'");
    game.pass(4);
    assert_eq!(sounds(&game), 5);
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

/// Changes what a character is, and lets it come in once more.
fn come_in(game: &mut Game, change: impl FnOnce(&mut Player)) -> String {
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        change(player.player_mut().unwrap());
    }
    game.events();
    assert!(game.engine.login(game.player, game.now));
    game.wait(600);
    format!("{:?}", game.events())
}

#[test]
#[ignore = "needs the content and the map"]
fn who_comes_in_gets_its_quests_town_and_channels() {
    let mut game = begin();
    step(
        &game,
        "local FIRST, LAST = 'U7_24.TheWhiteRavenMonastery.QuestLog', 'U9_60.BigfootsBurden.Rank'
        assert(me:quest(FIRST) == 1 and me:quest(LAST) == 1440 and me:storage(50960) == 1)
        assert(me:has_outfit('Norseman') or me:has_outfit('Norsewoman'))
        me:set_quest(LAST, 2000) me:set_quest(FIRST, 0) me:set_storage(30057, 0)",
    );
    let (complaints, _guard) = Complaints::listen();
    // Again for another stage: what was gone beyond stays.
    let events = come_in(&mut game, |_| ());
    assert!(events.contains("Adding free quests completed."), "{events}");
    step(&game, "assert(me:quest('U7_24.TheWhiteRavenMonastery.QuestLog') == 1) assert(me:quest('U9_60.BigfootsBurden.Rank') == 2000)
        assert(me:storage(30057) == 1) me:set_town('Edron') me:teleport(world.town('Edron').temple)");
    let events = come_in(&mut game, |_| ());
    assert!(!events.contains("Adding free quests"), "{events}");
    assert!(
        !events.contains("premium time has expired"),
        "with premium: {events}"
    );
    assert_eq!(events.matches("ChannelOffered").count(), 2, "{events}");
    let events = come_in(&mut game, |player| player.premium_until = 0);
    assert!(events.contains("premium time has expired"), "{events}");
    step(
        &game,
        "assert(me:town() == 8 and me:position():distance(world.town('Thais').temple) < 3) me:set_town(2)",
    );
    let events = come_in(&mut game, |player| {
        player.vocation = 4;
        player.level = 7;
        player.magic.level = 3;
    });
    assert!(!events.contains("premium time has expired"), "{events}");
    assert_eq!(events.matches("ChannelOffered").count(), 1, "{events}");
    // A knight learns no more magic than that in Dawnport. Only a new level
    // heals, not one of magic.
    step(&game, "me:set_health(500)");
    game.events();
    let id = game.player;
    game.world.borrow_mut().study(id, 1 << 40);
    game.engine.settle(game.now);
    heard(&game, "You cannot train your magic level any further");
    game.world.borrow_mut().study(id, 1 << 40);
    step(
        &game,
        "assert(me:magic_level() == 4, me:magic_level()) assert(me:health() < 10000, 'healed') me:set_town('Thais')",
    );
    come_in(&mut game, |_| ());
    game.world.borrow_mut().study(id, 1 << 40);
    step(&game, "assert(me:magic_level() > 4)");
    let told = complaints.take();
    let told: Vec<_> = told
        .lines()
        .filter(|it| !it.contains("familiars"))
        .collect();
    assert!(told.is_empty(), "{told:#?}");
}
