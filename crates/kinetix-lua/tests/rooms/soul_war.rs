// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Soul War: the way in, the taints of Goshnar and his six fights.

use super::*;

const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";

fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 1);
    game
}

/// The boss falls, and someone of the team did it.
fn falls(game: &Game, boss: &str, member: u32) {
    game.fight(&format!(
        "local boss = only([[{boss}]]) boss:credit(team[{member}], 100) boss:hurt(100000000) none([[{boss}]])"
    ));
}

/// Gives the shards of Goshnar to someone of the team, as if defeated.
fn taint(game: &Game, member: u32, count: u32) {
    game.fight(&format!(
        "local names = {{ \"Goshnar's Malice\", \"Goshnar's Greed\", \"Goshnar's Spite\", \"Goshnar's Cruelty\", \"Goshnar's Hatred\" }}
        local bosses = {{}} for index = 1, {count} do bosses[index] = names[index] end
        team[{member}]:set_data('soul_war.taints', {{ bosses = bosses, changed = time() }})"
    ));
}

fn taints_of(game: &Game, member: u32) -> i64 {
    game.number(&format!(
        "#(team[{member}]:data('soul_war.taints') or {{ bosses = {{}} }}).bosses"
    ))
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_ways_open_to_who_earned_them() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "local places = {
            { 33615, at(34009, 31014, 9) }, { 33618, at(33972, 31041, 11) }, { 33621, at(33894, 31019, 8) },
            { 33624, at(33858, 31831, 3) }, { 33627, at(33887, 31188, 10) },
        }
        for _, place in ipairs(places) do
            me:teleport(at(place[1], 31424, 10)) me:teleport(at(place[1], 31422, 10))
            assert(me:position():distance(at(place[1], 31422, 10)) <= 2)
        end
        me:set_data('soul_war.access', true)
        for _, place in ipairs(places) do
            me:teleport(at(place[1], 31422, 10))
            assert(me:position() == place[2], tostring(me:position()))
        end
        me:teleport(at(33611, 31432, 10)) me:teleport(at(33611, 31430, 10))
        assert(me:position().z == 10)",
    );
    was_told(&game, "You still need to defeat");
    taint(&game, 1, 5);
    game.fight("me:teleport(at(33611, 31430, 10)) assert(me:position() == at(33611, 31430, 10))");

    // Hazardous phantoms. What was done is lost as the player leaves.
    game.fight(
        "me:teleport(at(33947, 31109, 8))
        for _ = 1, 20 do
            me:teleport(at(33950, 31109, 8)) assert(me:position().z == 8)
            local one = world.monster('Hazardous Phantom', at(33945, 31109, 8))
            one:credit(me, 100) one:hurt(one:health())
        end
        me:teleport(at(33950, 31109, 8)) assert(me:position() == at(33780, 31634, 14), tostring(me:position()))",
    );
    game.fight("me:teleport(at(33947, 31109, 8)) me:teleport(at(33950, 31109, 8)) assert(me:position().z == 8)");

    // The four shrines.
    let door = Position::new(33_914, 31_032, 12);
    let hive = game.types_at(door)[1];
    game.stand_beside(door);
    game.use_at(door, hive, UseOn::Itself { window: 1 });
    was_told(&game, "activate all the shrines");
    for (x, y, kind) in [
        (33_926, 31_091, 33_019),
        (33_963, 31_078, 33_021),
        (33_970, 30_988, 33_022),
        (33_970, 31_012, 33_024),
    ] {
        let shrine = Position::new(x, y, 13);
        game.stand_beside(shrine);
        game.use_at(shrine, kind, UseOn::Itself { window: 1 });
    }
    game.stand_beside(door);
    game.use_at(door, hive, UseOn::Itself { window: 1 });
    game.fight("assert(me:position() == at(33774, 31604, 14), tostring(me:position()))");

    // The energies of the crater, and the blood of the cloaks.
    game.fight(
        "me:teleport(at(33890, 31873, 3))
        for turn = 1, 40 do
            me:teleport(at(33889, 31873, 3)) assert(me:position().z == 3, turn .. tostring(me:position()))
            world.create(34005, 1, at(33890, 31875, 3)) me:teleport(at(33890, 31873, 3)) me:teleport(at(33890, 31875, 3))
            assert(not world.tile(at(33890, 31875, 3)):item(34005))
        end
        me:teleport(at(33889, 31873, 3)) assert(me:position() == at(33830, 31881, 4), tostring(me:position()))
        local cloak = world.monster('Cloak of Terror', at(33833, 31881, 4))
        cloak:hurt(1)",
    );
    // Apparitions come out of the mirrors.
    let mirror = Position::new(33_949, 31_194, 10);
    game.stand_beside(mirror);
    game.use_at(mirror, 33_782, UseOn::Itself { window: 1 });
    game.fight("only('Mirror Image')");
    game.hit("Mirror Image", 1, PHYSICAL);
    game.pass(1);
    game.fight("none('Mirror Image')");

    // The reward, once.
    game.fight("me:teleport(at(33621, 31418, 10)) me:teleport(at(33621, 31416, 10)) assert(me:position().y > 31415) me:set_data('soul_war.won', true)
        me:teleport(at(33621, 31416, 10)) assert(me:position() == at(33621, 31411, 10))");
    let chest = Position::new(33_620, 31_400, 10);
    game.stand_beside(chest);
    let kind = *game.types_at(chest).last().unwrap();
    game.use_at(chest, kind, UseOn::Itself { window: 1 });
    was_told(&game, "You have found a");
    game.use_at(chest, kind, UseOn::Itself { window: 1 });
    was_told(&game, "The chest is empty.");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_water_rises_and_goes_down() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Until it is high, a raft leads nowhere.
    let mut turns = 0;
    let mut high = 0;
    for _ in 0..5 {
        game.fight("me:teleport(at(33918, 31020, 8)) me:teleport(at(33919, 31020, 8))");
        let crossed = game.number("me:position().x == 33923 and 1 or 0");
        high += crossed;
        turns += 1;
        // Whoever is below is washed away as it rises.
        game.fight("me:teleport(at(33906, 31028, 9))");
        let mut up = false;
        for _ in 0..121 {
            game.pass(1);
            up |= game.number("me:position().z") == 8;
        }
        assert_eq!(up, crossed == 0, "turn {turns}");
    }
    assert!((2..=3).contains(&high), "{high} of {turns}");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_taints_make_it_worse() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.world.borrow_mut().choose_luck(7);
    let hurt = |game: &mut Game| {
        game.fight("me:set_health(me:max_health() - 1000)");
        let before = game.number("me:health()");
        game.engine
            .run_old(
                "a blow",
                "local player = Player('Tester')
                monster = monster or Game.createMonster('Rat', player:getPosition(), true, true)
                monster:setMaxHealth(1000000) monster:addHealth(1000000)
                doTargetCombatHealth(monster, player, COMBAT_LIFEDRAIN, -200, -200, 0, ORIGIN_MELEE)",
            )
            .unwrap();
        game.engine.settle(game.now);
        before - game.number("me:health()")
    };
    game.fight("me:teleport(at(33875, 31870, 5))");
    assert!(hurt(&mut game).abs_diff(200) <= 2);
    taint(&game, 1, 3);
    game.fight("me:teleport(at(33858, 31831, 3)) me:teleport(at(33875, 31870, 5))");
    assert!(hurt(&mut game).abs_diff(230) <= 2);
    // The second calls a monster of the place, about once in 200 blows.
    let known = game.number("#world.creatures_named('Cloak of Terror')");
    for _ in 0..3_000 {
        game.engine
            .run_old(
                "a blow",
                "doTargetCombatHealth(Player('Tester'), monster, COMBAT_LIFEDRAIN, -1, -1, 0, ORIGIN_SPELL)",
            )
            .unwrap();
        game.engine.settle(game.now);
    }
    game.pass(4);
    assert!(game.number("#world.creatures_named('Cloak of Terror')") > known);
    // The fourth heals some, the fifth takes a tenth every five seconds.
    taint(&game, 1, 5);
    game.fight("me:teleport(at(33858, 31831, 3)) me:teleport(at(33875, 31870, 5)) me:set_health(me:max_health())");
    game.pass(11);
    let left = game.number("math.floor(me:health() * 100 / me:max_health())");
    // Two or three times in eleven seconds, and what heals by itself.
    assert!((70..=84).contains(&left), "{left}% left");
    let healed = game.number(
        "(function() local healed = 0
        for _ = 1, 200 do
            local one = world.monster('Vibrant Phantom', me:position())
            one:hurt(one:health(), me)
            if one:exists() and one:health() > 0 then healed = healed + 1 one:vanish() end
        end return healed end)()",
    );
    assert_eq!(healed, 0, "only whoever hits it can bring it back");
    // Outside, nothing of it works.
    game.fight("me:teleport(at(33621, 31427, 10))");
    assert!(hurt(&mut game).abs_diff(200) <= 2);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_malice_and_spite() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The cage has to fall, or Malice grows.
    game.fight("begin(\"Goshnar's Malice\", 1)");
    game.fight("me:set_health(me:max_health())");
    game.hit("Goshnar's Malice", 1, PHYSICAL);
    game.fight(
        "local lost = me:max_health() - me:health() assert(lost > 2000 and lost <= 3500, lost)",
    );
    stand(&mut game, 24);
    game.fight("only('Soul Cage')");
    stand(&mut game, 14);
    game.fight(
        "none('Soul Cage') assert(world.boss_room_of(\"Goshnar's Malice\").malice.percent == 10)",
    );
    // The flood spares whoever is on white.
    let mut spared = 0;
    for _ in 0..45 {
        stand(&mut game, 1);
        spared += game.number(
            "(function() local n = 0 for x = 33702, 33716 do for y = 31592, 31606 do
                local tile = world.tile(at(x, y, 14)) if tile and tile:types()[1] == 409 then n = n + 1 end end end return n end)()",
        );
    }
    assert!(spared >= 6, "{spared}");
    stand(&mut game, 5);
    game.fight(
        "for x = 33702, 33716 do assert(world.tile(at(x, 31600, 14)):types()[1] == 410) end",
    );
    falls(&game, "Goshnar's Malice", 1);
    game.pass(1);
    assert_eq!(taints_of(&game, 1), 1);

    // A fire left alone feeds Spite.
    game.fight("begin(\"Goshnar's Spite\", 2)");
    stand(&mut game, 20);
    game.fight("assert(world.boss_room_of(\"Goshnar's Spite\").spite.percent == 10)");
    game.fight(
        "local room = world.boss_room_of(\"Goshnar's Spite\")
        world.create(33876, 1, at(33744, 31634, 14)) me:teleport(at(33744, 31635, 14)) me:teleport(at(33744, 31634, 14))
        assert(room.soaked[me:name()])
        world.create(33877, 1, at(33742, 31637, 14)) me:teleport(at(33742, 31638, 14)) me:teleport(at(33742, 31637, 14))
        assert(room.tired[me:name()] and not world.tile(at(33742, 31637, 14)):item(33877))",
    );
    falls(&game, "Goshnar's Spite", 2);
    game.pass(1);
    assert_eq!(taints_of(&game, 2), 1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_greed_and_hatred() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin(\"Goshnar's Greed\", 1)");
    game.hit("Goshnar's Greed", 50, PHYSICAL);
    game.fight("near(only(\"Goshnar's Greed\"), 100)");
    // Five beasts later it can be hurt, until the sphere heals it.
    for beast in 0..5 {
        for _ in 0..20 {
            if game.number("#world.creatures_named('Greedbeast')") > 0 {
                break;
            }
            stand(&mut game, 1);
        }
        assert!(
            game.number("#world.creatures_named('Greedbeast')") > 0,
            "beast {beast}"
        );
        game.fight("local one = world.creatures_named('Greedbeast')[1] one:hurt(one:health())");
    }
    game.fight(
        "assert(only(\"Goshnar's Greed\"):position() == at(33741, 31659, 14)) only('Soul Sphere')",
    );
    game.hit("Goshnar's Greed", 40, PHYSICAL);
    game.fight("assert(only(\"Goshnar's Greed\"):health() < 280000)");
    stand(&mut game, 35);
    game.fight("near(only(\"Goshnar's Greed\"), 100, 6) none('Soul Sphere') assert(world.boss_room_of(\"Goshnar's Greed\").fed)");
    // A vortex takes the souls away.
    game.fight(
        "local room = world.boss_room_of(\"Goshnar's Greed\")
        local seen = 0
        for _ in pairs(room.taken) do seen = seen + 1 end
        assert(seen >= 1, seen)",
    );
    game.fight("local room = world.boss_room_of(\"Goshnar's Greed\") room.fed = true only(\"Goshnar's Greed\"):hurt(10000000)");
    game.fight("none(\"Goshnar's Greed\")");

    // The flame grows unless sorrow douses it.
    // Nobody dies of what else goes on there.
    game.fight("begin(\"Goshnar's Hatred\", 1) me:set_immune(true)");
    stand(&mut game, 47);
    game.fight("local room = world.boss_room_of(\"Goshnar's Hatred\")
        assert(room.flame:name() == 'Spark of Burning Hatred', room.flame:name())
        me:teleport(at(33741, 31599, 14)) me:hand(33793, 1) assert(room.dread.of(me) >= 14)
        for _, one in ipairs(world.creatures_named('Symbol of Hatred')) do assert(one:position().y == 31599) end
        world.create(33792, 1, at(33741, 31602, 14)) me:teleport(at(33741, 31603, 14)) me:teleport(at(33741, 31602, 14))
        assert(room.dread.of(me) == 0) room.burns = 1");
    stand(&mut game, 2);
    game.fight("local room = world.boss_room_of(\"Goshnar's Hatred\")
        assert(room.hatred.percent == 10) assert(room.flame:name() == 'Ashes of Burning Hatred', room.flame:name())");
    game.fight("world.boss_room_of(\"Goshnar's Hatred\").dread.set(me, 29)");
    stand(&mut game, 3);
    game.fight("assert(world.boss_room_of(\"Goshnar's Hatred\").dread.of(me) == 30, tostring(me:position()) .. me:health() .. ' ' .. world.boss_room_of(\"Goshnar's Hatred\").dread.of(me))");
    game.fight("only(\"Goshnar's Hatred\"):hurt(10000000) none(\"Goshnar's Hatred\")");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_cruelty_is_fed() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin(\"Goshnar's Cruelty\", 1)");
    stand(&mut game, 16);
    game.fight("local room = world.boss_room_of(\"Goshnar's Cruelty\") assert(room.cruelty.percent == 2) only('Poor Soul'):teleport(at(33856, 31860, 7))");
    stand(&mut game, 5);
    game.fight("me:teleport(at(33856, 31873, 7))");
    game.work_on(33_891, Position::new(33_856, 31_874, 7), 33_890);
    game.fight("local room = world.boss_room_of(\"Goshnar's Cruelty\")
        assert(not world.tile(me:position()):item(33891) and room.cruelty.percent == 0, room.cruelty.percent)");
    stand(&mut game, 75);
    game.fight("only('Mean Maw')");
    falls(&game, "Goshnar's Cruelty", 1);
    game.pass(1);
    assert_eq!(taints_of(&game, 1), 1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn soul_war_megalomania_ends_it() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    for member in 1..=3 {
        taint(&game, member, 5);
    }
    let boss = "world.boss_room_of('Goshnar\\'s Megalomania Purple')";
    game.fight("begin(\"Goshnar's Megalomania Purple\", 2)");
    game.hit("Goshnar's Megalomania", 50, PHYSICAL);
    game.fight(&format!("near({boss}.fight.boss, 100)"));
    for _ in 0..4 {
        for _ in 0..20 {
            if game.number("#world.creatures_named('Aspect of Power')") > 0 {
                break;
            }
            stand(&mut game, 1);
        }
        game.fight("local one = only('Aspect of Power') one:hurt(one:health())");
    }
    game.fight(&format!("assert({boss}.form:find('Green'), {boss}.form)"));
    // A blow does not take it past the mark, where it annihilates.
    game.hit("Goshnar's Megalomania", 100, PHYSICAL);
    game.pass(1);
    game.fight(&format!(
        "near({boss}.fight.boss, 62) assert({boss}.form:find('Blue'))"
    ));
    stand(&mut game, 8);
    game.fight(&format!("assert({boss}.form:find('Purple'))"));
    // Ooze calms the dread, or cleans a splinter; what comes of it feeds the maw.
    stand(&mut game, 40);
    game.fight(&format!(
        "local room = {boss}
        assert(room.dread.of(me) > 0)
        local ooze = world.create(33949, 1, at(33712, 31640, 14))
        me:teleport(at(33713, 31640, 14)) me:teleport(at(33712, 31640, 14))
        assert(room.dread.of(me) == 0 and room.oozed[me:name()])
        local splinter = only('Lesser Splinter of Madness')
        world.create(33949, 1, at(33708, 31640, 14)) splinter:teleport(at(33708, 31640, 14))
        none('Lesser Splinter of Madness') assert(world.tile(at(33708, 31640, 14)):item(33950))
        room.madness.add(20 - room.madness.percent)
        world.create(33984, 1, at(33707, 31639, 14)) me:teleport(at(33707, 31640, 14)) me:teleport(at(33707, 31639, 14))
        assert(room.madness.percent == 15)
        me:teleport(at(33710, 31641, 14))"
    ));
    game.work_on(33_950, Position::new(33_710, 31_642, 14), 33_890);
    game.fight(&format!(
        "assert({boss}.madness.percent == 5, {boss}.madness.percent)"
    ));
    stand(&mut game, 120);
    // Whoever hurt it wins; the others of the team, as if they had failed.
    game.fight(&format!(
        "team[2]:teleport(at(33712, 31634, 14)) {boss}.fight.boss:hurt(100000000)"
    ));
    game.pass(1);
    game.fight("none(\"Goshnar's Megalomania\") assert(me:data('soul_war.won') and not team[2]:data('soul_war.won'))");
    assert_eq!(taints_of(&game, 1), 0);
    assert_eq!(taints_of(&game, 2), 3);

    // Everyone dead: the last two are lost, and those who were away hear later.
    game.fight("begin(\"Goshnar's Megalomania Purple\", 1) world.boss_room_of(\"Goshnar's Megalomania Purple\"):empty()");
    game.fight(&format!("local room = {boss} team[3]:end_boss_wait(\"Goshnar's Megalomania Purple\") room:begin({{ team[3] }}, room.arrives)"));
    game.pass(2);
    game.fight("team[3]:teleport(at(33621, 31427, 10))");
    game.pass(6);
    assert_eq!(taints_of(&game, 3), 3);
    quiet(&complaints);
}
