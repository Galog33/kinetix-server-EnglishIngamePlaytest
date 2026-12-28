// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of Grave Danger and the way to them.

use super::*;

const HOLY: &str = "COMBAT_HOLYDAMAGE";
const HOLY_WATER: u16 = 31_612;
const CHESTPLATE: u16 = 31_482;
const REMAINS: [u16; 4] = [31_206, 31_205, 31_204, 31_203];

/// Tester has just been sent to visit the graves.
fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 40);
    game.fight(
        "local Q = 'U12_20.GraveDanger.'
        for _, name in ipairs({ 'Graves.Progress', 'GaffirKilled', 'CustodianKilled', 'QuaidKilled', 'ScarlettKilled', 'FireWall', 'Cobra' }) do
            me:set_quest(Q .. name, 0)
        end
        for _, name in ipairs({ 'Edron', 'DarkCathedral', 'Ghostlands', 'Cormaya', 'FemorHills', 'Ankrahmun', 'Kilmaresh',
            'Vengoth', 'Darashia', 'Thais', 'Orclands', 'IceIslands' }) do
            me:set_quest(Q .. 'Graves.' .. name, 1)
        end",
    );
    game
}

const GRAVES: &str = "local function graves(name, amount)
        local Q = 'U12_20.GraveDanger.Graves.'
        assert(me:quest(Q .. name) == 2, name)
        assert(me:quest(Q .. 'Progress') == amount, me:quest(Q .. 'Progress'))
    end ";

#[test]
#[ignore = "needs the content and the map"]
fn nictros_and_baeloc_take_turns_and_fall_together() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Sir Nictros')");
    stand(&mut game, 17);
    game.hit("Sir Nictros", 60, FIRE);
    game.fight("near(only('Sir Nictros'), 60) assert(only('Sir Nictros'):position().y == 31428)");
    game.fight("assert(only('Sir Baeloc'):position().y >= 31430)");
    game.hit("Sir Baeloc", 60, FIRE);
    game.fight("near(only('Sir Baeloc'), 60) assert(only('Sir Nictros'):position().y >= 31430)");
    // One alone is healed, and does not fall.
    game.hit("Sir Baeloc", 100, FIRE);
    game.fight("near(only('Sir Baeloc'), 12)");
    stand(&mut game, 11);
    game.fight("assert(only('Sir Baeloc'):health() >= 18000 * 3, only('Sir Baeloc'):health())");
    game.hit("Sir Nictros", 100, FIRE);
    game.fight("only('Sir Nictros')");
    // About the same, they do.
    game.fight(
        "for _, one in ipairs({ 'Sir Nictros', 'Sir Baeloc' }) do only(one):set_health(1500) end",
    );
    game.hit("Sir Nictros", 5, FIRE);
    game.hit("Sir Baeloc", 5, FIRE);
    game.fight(&format!(
        "{GRAVES} none('Sir Nictros') none('Sir Baeloc') graves('Darashia', 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn count_vlarkorth_hides_behind_everyones_darkness() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "begin('Count Vlarkorth', 5) assert(#world.creatures_named('Soulless Minion') >= 5)",
    );
    game.hit("Count Vlarkorth", 60, FIRE);
    game.fight(
        "near(only('Count Vlarkorth'), 70)
        for name, amount in pairs({ ['Dark Sorcerer'] = 2, ['Dark Druid'] = 1, ['Dark Paladin'] = 1, ['Dark Knight'] = 1 }) do
            assert(#world.creatures_named(name) == amount, name)
        end",
    );
    game.hit("Count Vlarkorth", 20, HOLY);
    game.fight("assert(only('Count Vlarkorth'):health() >= 210000)");
    let vocations = [0, 1, 2, 3, 0];
    let players: Vec<_> = {
        game.fight(
            "for index, one in ipairs(team) do one:teleport(at(33451 + index, 31436, 13)) end",
        );
        let world = game.world.borrow();
        let row = (33_452..33_457).map(|x| Position::new(x, 31_436, 13));
        row.map(|it| world.creatures_at(it).next().unwrap())
            .collect()
    };
    let count = {
        game.fight("local count = only('Count Vlarkorth') count:hold(true) count:teleport(at(33456, 31438, 13))");
        let world = game.world.borrow();
        world
            .creatures_at(Position::new(33_456, 31_438, 13))
            .next()
            .unwrap()
    };
    // Only the right ones help.
    let tester = game.player;
    for wrong in &REMAINS[1..] {
        let here = game.position();
        game.lay(*wrong, 1, here);
        game.use_at(here, *wrong, UseOn::Creature(count));
        assert!(game.types_at(here).contains(wrong));
    }
    for (player, vocation) in players.iter().zip(vocations) {
        game.hit("Count Vlarkorth", 20, HOLY);
        game.fight("assert(only('Count Vlarkorth'):health() >= 210000)");
        game.player = *player;
        let here = game.position();
        game.fight(&format!(
            "only('Count Vlarkorth'):teleport(at({}, {}, 13))",
            here.x,
            here.y + 1
        ));
        game.lay(REMAINS[vocation], 1, here);
        game.use_at(here, REMAINS[vocation], UseOn::Creature(count));
        assert!(!game.types_at(here).contains(&REMAINS[vocation]));
        game.player = tester;
    }
    game.hit("Count Vlarkorth", 20, HOLY);
    game.fight("near(only('Count Vlarkorth'), 50, 2)");
    game.hit("Count Vlarkorth", 30, HOLY);
    game.fight("near(only('Count Vlarkorth'), 35)");
    // Even if nobody can help him.
    stand(&mut game, 181);
    game.hit("Count Vlarkorth", 200, FIRE);
    game.fight(&format!(
        "{GRAVES} none('Count Vlarkorth') graves('Edron', 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn duke_krule_sets_fire_against_water() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Duke Krule', 5) only('Duke Krule'):hold(true)");
    stand(&mut game, 11);
    game.fight(
        "for _, one in ipairs(team) do
            assert(one:look() == 49 or one:look() == 286, one:look())
        end",
    );
    // All in one place: they hurt each other unless all look the same.
    let mut hurt = false;
    for _ in 0..40 {
        game.fight("for _, one in ipairs(world.creatures_named('Soul Scourge')) do one:vanish() end only('Duke Krule'):teleport(at(33456, 31480, 13))");
        game.fight(
            "for index, one in ipairs(team) do
                one:set_max_health(50000) one:set_health(50000) one:teleport(at(33453 + index, 31466, 13))
            end",
        );
        game.pass(1);
        let source = "local least = 50000
            for _, one in ipairs(team) do least = math.min(least, one:health()) end
            me:set_data('test.least', least)";
        game.fight(source);
        hurt = hurt || game.engine.run("least", "local least = world.player_named('Tester'):data('test.least') assert(least > 48500)").is_err();
    }
    assert!(hurt, "nobody was hurt");
    game.hit("Duke Krule", 200, FIRE);
    game.fight(&format!("{GRAVES} none('Duke Krule') graves('Thais', 1) assert(me:look() ~= 49 and me:look() ~= 286)"));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn earl_osam_channels_until_no_sphere_is_left() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Earl Osam')");
    game.hit("Earl Osam", 50, FIRE);
    game.fight("near(only('Channeling Earl Osam'), 70)");
    game.fight(
        "assert(#world.creatures_named('Magical Sphere') == 4)
        assert(only('Channeling Earl Osam'):position() == at(33488, 31438, 13))
        me:teleport(at(33489, 31438, 13))",
    );
    game.hit("Channeling Earl Osam", 50, FIRE);
    game.fight("assert(only('Channeling Earl Osam'):health() >= 210000)");
    // Three of them fall, and the last one gets there.
    game.fight("for index, one in ipairs(world.creatures_named('Magical Sphere')) do if index > 1 then one:hurt(30000) end end");
    stand(&mut game, 20);
    game.fight("assert(only('Channeling Earl Osam'):health() < 230000 and #world.creatures_named('Magical Sphere') == 1)");
    game.fight("me:teleport(at(33489, 31438, 13))");
    stand(&mut game, 14);
    game.fight(
        "none('Magical Sphere')
        assert(only('Earl Osam'):health() >= 290000, only('Earl Osam'):health())
        assert(me:position():distance(at(33488, 31438, 13)) > 1)",
    );
    game.hit("Earl Osam", 200, FIRE);
    game.fight("near(only('Channeling Earl Osam'), 35, 2) assert(#world.creatures_named('Magical Sphere') == 4)");
    game.fight(
        "for _, one in ipairs(world.creatures_named('Magical Sphere')) do one:hurt(30000) end",
    );
    stand(&mut game, 5);
    game.hit("Earl Osam", 200, FIRE);
    game.fight(&format!("{GRAVES} none('Earl Osam') graves('Cormaya', 1)"));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn lord_azaram_comes_back_once_his_soul_is_stronger() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Lord Azaram')");
    game.hit("Lord Azaram", 40, FIRE);
    game.fight("none('Lord Azaram') only(\"Azaram's Soul\"):hold(true) assert(#world.creatures_named('Tainted Soul Splinter') == 4)");
    game.hit("Azaram's Soul", 40, FIRE);
    // Healed once, and lured twice over what is left of a splinter.
    let heal = "for _, one in ipairs(Game.getSpectators(Player('Tester'):getPosition(), false, false, 30, 30, 30, 30)) do
            if one:getName() == \"Azaram's Soul\" then doTargetCombatHealth(Player('Tester'), one, COMBAT_HEALING, 15000, 15000) end
        end";
    game.engine.run_old("a cure", heal).unwrap();
    game.fight("near(only(\"Azaram's Soul\"), 15) for index, one in ipairs(world.creatures_named('Tainted Soul Splinter')) do if index > 1 then one:hurt(20000) end end");
    game.wait(500);
    let lure = "local soul, done = only(\"Azaram's Soul\"), false
        for x = 33416, 33432 do for y = 31463, 31481 do
            local tile = world.tile(at(x, y, 13))
            if not done and tile and tile:item(31160) then soul:teleport(at(x, y, 13)) done = true end
        end end
        assert(done, 'nothing is left of a splinter')";
    game.fight(lure);
    game.wait(100);
    game.fight("near(only(\"Azaram's Soul\"), 30)");
    game.fight(lure);
    game.wait(100);
    game.fight(
        "near(only('Lord Azaram'), 75) none(\"Azaram's Soul\") none('Tainted Soul Splinter')",
    );
    game.hit("Lord Azaram", 40, FIRE);
    game.fight("near(only(\"Azaram's Soul\"), 45) assert(#world.creatures_named('Tainted Soul Splinter') == 4)");
    for _ in 0..3 {
        game.engine.run_old("a cure", heal).unwrap();
        game.wait(100);
    }
    game.fight("near(only('Lord Azaram'), 50) only('Lord Azaram'):hurt(400000)");
    game.wait(100);
    game.fight("none('Lord Azaram')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn four_knights_raise_king_zelos() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let go = |x: u16, y: u16| format!("me:teleport(at({x}, {y}, 13))");
    game.fight("begin('King Zelos', 5) assert(#world.creatures_named('Risen Soldier') == 7)");
    // Nobody gets to him, and nothing hurts him yet.
    game.fight("me:teleport(at(33443, 31531, 13)) me:teleport(at(33443, 31532, 13)) assert(me:position().y ~= 31536)");
    // Rewar: safe while a fetter stands.
    game.fight(&go(33_463, 31_565));
    game.hit("Rewar The Bloody", 20, HOLY);
    game.fight("near(only('Rewar The Bloody'), 95) assert(#world.creatures_named('Fetter') == 2)");
    game.hit("Rewar The Bloody", 20, HOLY);
    game.fight("near(only('Rewar The Bloody'), 95) for _, one in ipairs(world.creatures_named('Fetter')) do one:hurt(20000) end");
    game.wait(100);
    game.hit("Rewar The Bloody", 20, HOLY);
    game.fight("near(only('Rewar The Bloody'), 90) only('Rewar The Bloody'):hurt(300000)");
    // The Red Knight: only the blood.
    game.fight(&go(33_427, 31_562));
    game.hit("The Red Knight", 20, HOLY);
    game.fight("near(only('The Red Knight'), 100) for _, one in ipairs(world.creatures_named('Vampiric Blood')) do one:hurt(5000) end");
    game.wait(100);
    game.fight("near(only('The Red Knight'), 100)");
    stand(&mut game, 9);
    game.fight(
        "local bloods, knight = world.creatures_named('Vampiric Blood'), only('The Red Knight')
        assert(#bloods == 3, #bloods)
        knight:hold(true) knight:set_health(knight:max_health())
        bloods[1]:teleport(knight:free_place(knight:position(), 1)) bloods[1]:hurt(5000)",
    );
    game.wait(100);
    game.fight("near(only('The Red Knight'), 89, 2) only('The Red Knight'):hurt(300000)");
    // Magnor: four shards with one life.
    game.fight(&go(33_463, 31_533));
    game.hit("Magnor Mournbringer", 200, HOLY);
    game.fight(
        "none('Magnor Mournbringer') assert(#world.creatures_named('Shard Of Magnor') == 4)",
    );
    game.hit("Shard Of Magnor", 50, HOLY);
    game.fight(
        "for _, one in ipairs(world.creatures_named('Shard Of Magnor')) do near(one, 50, 5) end",
    );
    game.hit("Shard Of Magnor", 100, HOLY);
    game.fight("none('Shard Of Magnor')");
    // Nargol: back unless the mass falls in time.
    game.fight(&go(33_423, 31_533));
    game.hit("Nargol The Impaler", 200, HOLY);
    game.fight("none('Nargol The Impaler') only('Regenerating Mass')");
    stand(&mut game, 31);
    game.fight("none('Regenerating Mass') near(only('Nargol The Impaler'), 100)");
    game.fight("me:teleport(at(33443, 31531, 13)) me:teleport(at(33443, 31532, 13)) assert(me:position().y ~= 31536)");
    game.fight(&go(33_423, 31_533));
    game.hit("Nargol The Impaler", 200, HOLY);
    game.hit("Regenerating Mass", 200, HOLY);
    game.fight("me:teleport(at(33443, 31531, 13)) me:teleport(at(33443, 31532, 13)) assert(me:position().y == 31536)");
    // The vortex takes the hex away.
    game.engine
        .run_old("a hex", "local hex = Condition(CONDITION_GREATERHEX) hex:setTicks(60000) Player('Tester'):addCondition(hex)")
        .unwrap();
    game.fight(
        "only('King Zelos'):hold(true) only('King Zelos'):teleport(at(33440, 31548, 13))
        assert(me:is_ill('greater hex')) me:teleport(at(33443, 31545, 13)) assert(not me:is_ill('greater hex'))
        only('Unleashed Hex')",
    );
    game.fight("only('King Zelos'):set_health(only('King Zelos'):max_health())");
    game.hit("King Zelos", 50, HOLY);
    // The clock of a fight is the real one, so barely a second has gone by.
    game.fight("near(only('King Zelos'), 51, 3)");
    game.hit("King Zelos", 80, HOLY);
    game.fight(
        "none('King Zelos') assert(me:quest('U12_20.GraveDanger.Bosses.KingZelos.Killed') == 1)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn scarlett_falls_between_the_mirrors() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Scarlett Etzel') only('Scarlett Etzel'):hurt(10000)");
    game.hit("Scarlett Etzel", 20, HOLY);
    game.fight("near(only('Scarlett Etzel'), 83, 2)");
    let mirrors = [
        (33_390, 32_642, 31_474),
        (33_394, 32_642, 31_475),
        (33_394, 32_646, 31_476),
        (33_390, 32_646, 31_477),
    ];
    let mut before = 100;
    for time in 1..=4 {
        for (x, y, faces) in mirrors {
            let place = Position::new(x, y, 6);
            game.fight(&format!("me:teleport(at({}, {}, 6))", x + 1, y + 1));
            for _ in 0..4 {
                let is = game
                    .types_at(place)
                    .into_iter()
                    .find(|it| (31_474..=31_477).contains(it));
                if is == Some(faces) {
                    break;
                }
                game.use_at(place, is.unwrap(), UseOn::Itself { window: 0 });
            }
            assert!(game.types_at(place).contains(&faces));
        }
        game.fight(
            "me:teleport(at(33398, 32641, 6))
            only('Scarlett Etzel'):teleport(at(33392, 32644, 6))",
        );
        if time == 1 {
            game.fight("only('Scarlett Etzel'):set_health(30000)");
        }
        game.use_at(
            Position::new(33_398, 32_640, 6),
            CHESTPLATE,
            UseOn::Itself { window: 0 },
        );
        game.fight("only('Scarlett Etzel'):teleport(at(33392, 32644, 6))");
        game.hit("Scarlett Etzel", 1, HOLY);
        before -= 25;
        if before > 0 {
            game.fight(&format!("near(only('Scarlett Etzel'), {before})"));
        }
        assert!(
            !game
                .types_at(Position::new(33_398, 32_640, 6))
                .contains(&CHESTPLATE)
        );
        stand(&mut game, 31);
        assert!(
            game.types_at(Position::new(33_398, 32_640, 6))
                .contains(&CHESTPLATE)
        );
    }
    game.fight("none('Scarlett Etzel') assert(me:quest('U12_20.GraveDanger.ScarlettKilled') == 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_graves_and_the_bastion_are_walked() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let grave = Position::new(32_644, 32_394, 8);
    let beside = game.free_beside(grave).expect("a place beside the grave");
    game.fight(&format!(
        "me:teleport(at({}, {}, {}))",
        beside.x, beside.y, beside.z
    ));
    for _ in 0..2 {
        game.work(HOLY_WATER, grave);
        game.fight(&format!("{GRAVES} graves('DarkCathedral', 1)"));
    }
    was_told(&game, "sanctified and is safe");
    // The door to the basement, the fog and the wall of iron.
    let wall = Position::new(33_395, 32_667, 6);
    let pass_wall = |game: &mut Game| {
        game.fight("me:teleport(at(33395, 32668, 6))");
        game.use_at(wall, 31_449, UseOn::Itself { window: 0 });
    };
    pass_wall(&mut game);
    game.fight("assert(me:position().y == 32668)");
    game.fight(
        "for _, name in ipairs({ 'Gaffir', 'Custodian', 'Guard Captain Quaid' }) do
            for _, one in ipairs(world.creatures_named(name)) do one:vanish() end
        end
        me:teleport(at(33396, 32651, 6)) world.monster('Gaffir', at(33396, 32649, 6))",
    );
    game.hit("Gaffir", 300, HOLY);
    game.fight("assert(me:quest('U12_20.GraveDanger.GaffirKilled') == 1) world.monster('Custodian', at(33396, 32649, 6))");
    game.hit("Custodian", 900, HOLY);
    game.fight(
        "assert(me:quest('U12_20.GraveDanger.CustodianKilled') == 1 and me:quest('U12_20.GraveDanger.FireWall') == 1)
        world.monster('Guard Captain Quaid', at(33396, 32649, 6))",
    );
    game.hit("Guard Captain Quaid", 300, HOLY);
    pass_wall(&mut game);
    game.fight("assert(me:position().y == 32666)");
    // The door to the Custodian, and the flames that let through once.
    game.fight("me:teleport(at(33365, 32825, 8))");
    game.use_at(
        Position::new(33_366, 32_825, 8),
        5_736,
        UseOn::Itself { window: 0 },
    );
    game.fight(
        "assert(me:position().x == 33367, tostring(me:position()))
        local function step(x) me:teleport(at(x, 32824, 8)) return me:position().x end
        assert(step(33385) == 33385 and step(33386) == 33387)
        assert(step(33386) == 33385 and me:quest('U12_20.GraveDanger.FireWall') == 0)
        assert(step(33386) == 33385)",
    );
    quiet(&complaints);
}
