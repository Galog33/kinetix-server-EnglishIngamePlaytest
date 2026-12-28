// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Bigfoot's Burden: the ways of the gnomes, the tests of a recruit, the tasks
//! of every day and the three warzones.

use super::*;

const DEATH: &str = "COMBAT_DEATHDAMAGE";

const HELPERS: &str = "local B = 'U9_60.BigfootsBurden.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn begin(step_of_quest: u32) -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 45);
    step(
        &game,
        &format!(
            "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end
            for _, name in ipairs({{ 'Rank', 'WarzoneStatus', 'Warzone1Access', 'Warzone2Access', 'Warzone3Access' }}) do for _, one in ipairs(team) do q(name, 0, one) end end
            q('QuestLine', {step_of_quest})"
        ),
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_ways() {
    let mut game = begin(0);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:hand(16167, 3) go(32628, 31864, 11) go(32628, 31863, 11) is(32628, 31864, 11) assert(me:carries(16167) == 3)
        q('QuestLine', 1) go(32628, 31863, 11) is(32801, 31766, 9) assert(me:carries(16167) == 2)
        go(32786, 31754, 9) is(32195, 31182, 8) assert(me:carries(16167) == 1)
        go(32403, 32818, 6) is(32801, 31766, 9) assert(me:carries(16167) == 0)
        go(32802, 31766, 9) go(32803, 31798, 9) is(32802, 31766, 9)",
    );
    was_told(&game, "You need a teleport crystal");
    // Each place of the gnomes asks for its rank, but not to leave it.
    step(
        &game,
        "go(32795, 31761, 10) is(33000, 31870, 13) go(33000, 31871, 13) is(32795, 31762, 10)
        go(32796, 31780, 10) is(32795, 31762, 10) go(32789, 31796, 10) is(32795, 31762, 10)
        q('Rank', 120) go(32796, 31780, 10) is(32988, 31862, 9) go(32980, 31907, 9) is(32988, 31862, 9)
        q('Rank', 480) go(32980, 31907, 9) is(32904, 31894, 13) q('Rank', 0) go(32904, 31893, 13) is(32979, 31907, 9)
        q('QuestLine', 25) go(32789, 31796, 10) is(32771, 31800, 10)",
    );
    was_told(&game, "Your rank among the Gnomes is too low.");
    // The warzones: the rank, the permission, the crystal and the one before.
    step(
        &game,
        "me:hand(16242, 2) go(33013, 31881, 9) go(33013, 31880, 9) is(33013, 31881, 9)
        q('Rank', 1440) go(33013, 31880, 9) is(33013, 31881, 9)
        q('WarzoneStatus', 1) go(33013, 31880, 9) is(32996, 31922, 10) assert(me:carries(16242) == 1)
        go(33013, 31881, 9) go(33019, 31886, 9) is(33013, 31881, 9)
        q('WarzoneStatus', 2) q('Warzone1Reward', 1) go(33019, 31886, 9) is(33013, 31881, 9)
        q('Warzone1Reward', 0) go(33019, 31886, 9) is(33011, 31943, 11) assert(me:carries(16242) == 0)
        go(33013, 31881, 9) go(33013, 31880, 9) is(33013, 31881, 9)
        q('Warzone1Access', 2) go(33013, 31880, 9) is(32996, 31922, 10)",
    );
    game.pass(1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_examinations() {
    let mut game = begin(8);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(32765, 31760, 10) told(8, 'QuestLine') go(32765, 31763, 10) told(10, 'QuestLine')",
    );
    was_told(&game, "successfully g-rayed");
    // Whoever walks away begins again.
    step(&game, "go(32767, 31771, 10)");
    game.pass(20);
    step(&game, "go(32766, 31771, 10) go(32767, 31771, 10)");
    game.pass(20);
    step(
        &game,
        "told(10, 'QuestLine') assert(count('Strange Slime') == 0)",
    );
    game.pass(9);
    step(
        &game,
        "told(11, 'QuestLine') assert(count('Strange Slime') == 1)",
    );

    // The range: five in a row.
    let cannon = Position::new(32_753, 31_788, 10);
    step(
        &game,
        "go(32753, 31790, 10) go(32753, 31789, 10) is(32753, 31790, 10) q('QuestLine', 13) go(32753, 31789, 10) is(32753, 31789, 10)",
    );
    let mut spared = false;
    for _ in 0..120 {
        if game.number("me:quest('U9_60.BigfootsBurden.QuestLine')") == 14 {
            break;
        }
        let hits = game.number("me:quest('U9_60.BigfootsBurden.Shooting')");
        let there = game.types_at(Position::new(32_753, 31_784, 10));
        if game.types_at(cannon).contains(&15_709) {
            let innocent = there.contains(&15_711);
            if there.contains(&15_710) || (innocent && hits == 2 && !spared) {
                game.use_at(cannon, 15_709, UseOn::Itself { window: 1 });
                spared |= innocent;
                let now = if innocent { 0 } else { hits + 1 };
                step(&game, &format!("told({now}, 'Shooting')"));
            }
        }
        game.pass(1);
    }
    step(&game, "told(14, 'QuestLine') go(32753, 31790, 10)");
    game.pass(5);
    step(
        &game,
        "assert(not has(15710, 32753, 31784, 10) and not has(15711, 32753, 31784, 10))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_endurance_and_melody() {
    let mut game = begin(16);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(32760, 31813, 10) is(32760, 31811, 10) q('QuestLine', 17) go(32760, 31813, 10) is(32759, 31812, 11)
        go(32750, 31797, 11)",
    );
    // Twenty times back, and then it lets pass.
    step(
        &game,
        "local back = 0
        for _ = 1, 60 do
            local here = me:position()
            local place = at(here.x, here.y - 1, here.z)
            me:teleport(place)
            if me:position() ~= place then back = back + 1 end
            if me:position().y <= 31776 then break end
        end
        assert(back == 20, back) go(32750, 31775, 11) is(32760, 31811, 10) told(18, 'QuestLine')",
    );
    let crystals = [
        Position::new(32_776, 31_804, 10),
        Position::new(32_781, 31_807, 10),
        Position::new(32_777, 31_812, 10),
        Position::new(32_771, 31_810, 10),
    ];
    let melody = [2, 1, 4, 4, 3, 1, 2];
    step(&game, "q('QuestLine', 21) q('MelodyStatus', 1)");
    for (number, tone) in (1..).zip(melody) {
        step(&game, &format!("q('MelodyTone{number}', {tone})"));
    }
    let play = |game: &mut Game, tone: usize| {
        game.stand_beside(crystals[tone - 1]);
        game.pull(crystals[tone - 1]);
        game.pass(1);
    };
    play(&mut game, 2);
    play(&mut game, 1);
    step(&game, "told(3, 'MelodyStatus')");
    play(&mut game, 1);
    step(&game, "told(1, 'MelodyStatus')");
    for tone in melody {
        play(&mut game, tone);
    }
    step(&game, "told(22, 'QuestLine')");
    quiet(&complaints);
}

/// Puts someone at a task and stands them on an open tile.
fn at_task(game: &Game, on: &str, tool: u16) -> Position {
    step(
        game,
        &format!(
            "q('QuestLine', 25) go(32771, 31800, 10) q('{on}', 1) if {tool} > 0 then assert(me:hand({tool}, 1)) end"
        ),
    );
    game.position()
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_tasks() {
    let mut game = begin(25);
    let (complaints, _guard) = Complaints::listen();

    let here = at_task(&game, "MissionCrystalKeeper", 15_703);
    let beside = game.free_beside(here).unwrap();
    for done in 1..=6 {
        game.lay(15_712, 1, beside);
        game.use_with(15_703, beside, 15_712);
        step(
            &game,
            &format!("told({}, 'RepairedCrystalCount')", done.min(5)),
        );
        if done < 6 {
            game.use_with(15_703, beside, 15_800);
            step(
                &game,
                &format!(
                    "world.tile(at({}, {}, 10)):item(15800):remove()",
                    beside.x, beside.y
                ),
            );
        }
    }
    step(
        &game,
        &format!(
            "world.tile(at({}, {}, 10)):item(15712):remove()",
            beside.x, beside.y
        ),
    );

    at_task(&game, "MissionRaidersOfTheLostSpark", 15_696);
    game.lay(16_197, 1, beside);
    game.use_with(15_696, beside, 16_197);
    step(&game, "told(0, 'ExtractedCount')");
    game.lay(16_194, 1, beside);
    game.use_with(15_696, beside, 16_194);
    step(&game, "told(1, 'ExtractedCount')");
    assert!(game.types_at(beside).contains(&16_195));

    at_task(&game, "MissionExterminators", 0);
    step(
        &game,
        &format!(
            "assert(world.monster('Wiggler', at({}, {}, 10)))",
            beside.x, beside.y
        ),
    );
    game.hit("Wiggler", 1_000, DEATH);
    step(&game, "told(1, 'ExterminatedCount')");

    at_task(&game, "MissionMushroomDigger", 15_828);
    for done in 1..=4 {
        game.lay(15_830, 1, beside);
        game.use_with(15_828, beside, 15_830);
        step(&game, &format!("told({}, 'MushroomCount')", done.min(3)));
    }
    was_told(&game, "The little pig is stuffed");

    // Only the match of the crystal that came out will do.
    at_task(&game, "MissionMatchmaker", 15_802);
    game.use_carried(15_802, UseOn::Itself { window: 1 });
    let lonely = [15_801, 15_803, 15_804, 15_805, 15_806, 15_807, 15_808];
    let of = lonely
        .iter()
        .position(|&kind| game.number(&format!("me:carries({kind})")) == 1)
        .unwrap();
    let big = |of: usize| 15_809 + u16::try_from(of % 7).unwrap();
    game.lay(big(of + 1), 1, beside);
    game.use_with(lonely[of], beside, big(of + 1));
    step(&game, "told(0, 'MatchmakerStatus')");
    game.lay(big(of), 1, beside);
    game.use_with(lonely[of], beside, big(of));
    step(
        &game,
        &format!(
            "told(1, 'MatchmakerStatus') assert(me:carries({}) == 0)",
            lonely[of]
        ),
    );

    // Spores: the wrong ones ruin what was gathered.
    at_task(&game, "MissionSporeGathering", 15_817);
    for (kit, spores, then) in [
        (15_817, 15_705, 1),
        (15_818, 15_707, 0),
        (15_817, 15_705, 1),
        (15_818, 15_706, 2),
        (15_819, 15_707, 3),
        (15_820, 15_708, 4),
    ] {
        game.lay(spores, 1, beside);
        game.use_with(kit, beside, spores);
        step(
            &game,
            &format!(
                "told({then}, 'SporeCount') assert(me:carries({}) == 1)",
                15_817 + then
            ),
        );
    }
    let puffball = Position::new(beside.x, beside.y, beside.z);
    game.lay(15_704, 1, puffball);
    game.use_at(puffball, 15_704, UseOn::Itself { window: 1 });
    assert!(game.types_at(puffball).contains(&15_816));

    // A whetstone comes sooner or later, and only one of them.
    at_task(&game, "MissionGrindstoneHunt", 0);
    for _ in 0..200 {
        if game.number("me:carries(15826)") > 0 {
            break;
        }
        game.lay(15_825, 1, beside);
        game.use_at(beside, 15_825, UseOn::Itself { window: 1 });
        game.pass(1);
    }
    step(
        &game,
        "told(1, 'GrindstoneStatus') assert(me:carries(15826) == 1)",
    );

    // The bell sends a golem home.
    at_task(&game, "MissionTinkersBell", 15_832);
    for done in 1..=4 {
        step(
            &game,
            &format!(
                "assert(world.monster('Damaged Crystal Golem', at({}, {}, 10)))",
                beside.x, beside.y
            ),
        );
        let golem = game.world.borrow().creatures_named("damaged crystal golem")[0];
        game.use_carried(15_832, UseOn::Creature(golem));
        step(
            &game,
            &format!("told({done}, 'GolemCount') assert(count('Damaged Crystal Golem') == 0)"),
        );
    }

    step(&game, "q('NeedsBeer', 1) me:hand(15794, 1)");
    game.use_carried(15_794, UseOn::Itself { window: 1 });
    step(&game, "told(0, 'NeedsBeer') assert(me:carries(15794) == 0)");
    quiet(&complaints);
}

/// Takes the reward of a warzone, which nobody gets twice.
fn collects(game: &mut Game, warzone: u32, chest: Position, unique: &str) {
    step(
        game,
        &format!("told(1, 'Warzone{warzone}Reward') me:take(16129, me:carries(16129))"),
    );
    game.stand_beside(chest);
    game.pull(chest);
    step(
        game,
        &format!("told(0, 'Warzone{warzone}Reward') assert(me:carries(16129) == 2)"),
    );
    let has = format!("assert(Player('Tester'):hasAchievement(\"{unique}\"))");
    game.engine.run_old("an achievement", &has).unwrap();
    game.pull(chest);
    step(game, "assert(me:carries(16129) == 2)");
    was_told(game, "defends his belongings");
}

/// The master is there, falls, and lets the next warzone be entered.
fn falls(game: &mut Game, name: &str, status: u32) {
    step(
        game,
        &format!("only('{name}') told({}, 'WarzoneStatus')", status - 1),
    );
    game.hit(name, 1_000, DEATH);
    step(
        game,
        &format!(
            "told({status}, 'WarzoneStatus') told({}, 'BossKills') told(0, 'WarzoneStatus', team[2])",
            status - 1
        ),
    );
    stand(game, 61);
    step(game, "is(33001, 31900, 9)");
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_first_warzone() {
    let mut game = begin(30);
    let (complaints, _guard) = Complaints::listen();
    let statue = Position::new(33_101, 31_908, 10);
    step(
        &game,
        "q('Rank', 1440) q('WarzoneStatus', 1) for _, one in ipairs(team) do one:end_boss_wait('Deathstrike') one:teleport(at(33102, 31909, 10)) end",
    );
    game.pull(statue);
    stand(&mut game, 21);
    step(
        &game,
        "local fungi = count('Humongous Fungus') + count('Hideous Fungus') assert(fungi >= 5, fungi)",
    );
    game.pull(statue);
    was_told(&game, "to start again.");
    stand(&mut game, 170);
    step(
        &game,
        "assert(has(15467, 33104, 31908, 10), table.concat(world.tile(at(33104, 31908, 10)):types(), ' '))",
    );
    stand(&mut game, 11);
    step(
        &game,
        "assert(has(1949, 33104, 31908, 10) and not has(15467, 33104, 31908, 10))
        me:teleport(at(33104, 31908, 10)) is(33096, 31955, 10) assert(me:boss_wait_left('Deathstrike') > 70000) none('Deathstrike')",
    );
    stand(&mut game, 61);
    step(&game, "assert(has(15467, 33104, 31908, 10))");
    stand(&mut game, 20);
    falls(&mut game, "Deathstrike", 2);
    collects(
        &mut game,
        1,
        Position::new(33_016, 31_872, 9),
        "Final Strike",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_second_warzone() {
    let mut game = begin(30);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "q('Rank', 1440) q('WarzoneStatus', 2) q('BossKills', 1) for _, one in ipairs(team) do one:end_boss_wait('Gnomevil') one:teleport(at(33095, 31977, 11)) end",
    );
    let parasite = |game: &mut Game| {
        game.engine
            .run_old(
                "a parasite",
                "local weeper = Game.createMonster('Infected Weeper', Position(33094, 31978, 11), true, true)
                local parasite = Game.createMonster('Parasite', Position(33097, 31978, 11), true, true)
                parasite:setMaster(weeper) parasite:setDropLoot(false)",
            )
            .unwrap();
        game.hit("Parasite", 1_000, DEATH);
        step(
            game,
            "for _, one in ipairs(world.creatures_named('Infected Weeper')) do one:vanish() end",
        );
    };
    parasite(&mut game);
    step(
        &game,
        "for y = 31976, 31979 do assert(has(16170, 33098, y, 11)) end",
    );
    // It repairs itself.
    game.live(21_000);
    step(
        &game,
        "for y = 31976, 31979 do assert(has(16169, 33098, y, 11), table.concat(world.tile(at(33098, y, 11)):types(), ' ')) end",
    );
    parasite(&mut game);
    parasite(&mut game);
    step(&game, "assert(has(16171, 33098, 31977, 11))");
    parasite(&mut game);
    step(
        &game,
        "for y = 31976, 31979 do for kind = 16169, 16171 do assert(not has(kind, 33098, y, 11)) end end
        go(33100, 31978, 11) is(33106, 31955, 11) go(33099, 31977, 11, team[2])",
    );
    stand(&mut game, 62);
    step(
        &game,
        "for y = 31976, 31979 do assert(has(16169, 33098, y, 11)) end assert(team[2]:position().x < 33098)",
    );
    falls(&mut game, "Gnomevil", 3);
    collects(
        &mut game,
        2,
        Position::new(33_024, 31_884, 9),
        "Gnomebane's Bane",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn bigfoots_third_warzone() {
    let mut game = begin(30);
    let (complaints, _guard) = Complaints::listen();
    step(&game, "q('Rank', 1440) q('WarzoneStatus', 3) q('BossKills', 2) for _, one in ipairs(team) do one:end_boss_wait('Abyssador') one:teleport(at(33072, 31880, 12)) end
        go(33075, 31878, 12) is(33072, 31877, 12) only('Versperoth') assert(not has(16173, 33075, 31878, 12))");
    game.hit("Versperoth", 40, DEATH);
    stand(&mut game, 21);
    step(
        &game,
        "none('Versperoth') assert(count('Minion of Versperoth') >= 8) assert(has(16172, 33075, 31878, 12))",
    );
    stand(&mut game, 10);
    step(
        &game,
        "local left = only('Versperoth'):health() assert(left < 90000, left)",
    );
    game.hit("Versperoth", 1_000, DEATH);
    step(
        &game,
        "assert(has(1949, 33075, 31878, 12)) go(33075, 31878, 12) is(33083, 31904, 12)",
    );
    stand(&mut game, 62);
    step(
        &game,
        "assert(has(16172, 33075, 31878, 12) and not has(1949, 33075, 31878, 12)) none('Versperoth') none('Minion of Versperoth')",
    );
    stand(&mut game, 20);
    falls(&mut game, "Abyssador", 4);
    step(&game, "told(1, 'DoorGoldenFruits')");
    collects(
        &mut game,
        3,
        Position::new(33_028, 31_900, 9),
        "Death from Below",
    );
    let fruits = Position::new(32_822, 31_744, 10);
    // The door before the chest knows who beat them all.
    let door = Position::new(32_822, 31_745, 10);
    step(
        &game,
        "go(32822, 31746, 10) me:forget_quest(B .. 'DoorGoldenFruits')",
    );
    game.pull(door);
    assert!(game.types_at(door).contains(&6_260));
    step(&game, "q('DoorGoldenFruits', 1)");
    game.pull(door);
    step(&game, "go(32822, 31745, 10)");
    game.pull(fruits);
    step(
        &game,
        "told(5, 'WarzoneStatus') assert(me:carries(3020) == 1)",
    );
    quiet(&complaints);
}
