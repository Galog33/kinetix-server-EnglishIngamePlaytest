// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The tasks of Oramond: roots, pollen, leaks and probes, and the room of the
//! Glooth Fairy.

use super::*;

const HELPERS: &str = "local B = 'U10_50.OramondQuest.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
    local function fall(name) for _, one in ipairs(world.creatures_named(name)) do if one:exists() and one:health() > 0 then one:set_immune(false) one:hurt(one:health()) end end end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// The quests that everyone is given come little by little, so they come first.
fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for _, name in ipairs({ 'ToTakeRoots.Mission', 'ToTakeRoots.Count', 'Probing.Mission', 'TheAncientSewers.Repairs', 'TheAncientSewers.Door', 'ThePowderOfTheStars.Harvested' }) do q(name, 0) end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn oramonds_harvests() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let root = Position::new(33_525, 31_909, 7);
    game.stand_beside(root);
    let mut tries = 0;
    while game.number("me:carries(21291)") == 0 {
        assert!(tries < 40);
        tries += 1;
        game.pass(1);
        game.use_at(root, 21_104, UseOn::Itself { window: 1 });
        assert!(game.types_at(root).contains(&21_106));
        game.use_at(root, 21_106, UseOn::Itself { window: 1 });
        was_told(&game, "already been harvested");
        step(
            &game,
            "world.tile(at(33525, 31909, 7)):item(21106):become(21104)",
        );
    }
    step(
        &game,
        "told(1, 'ToTakeRoots.Count') told(1, 'ToTakeRoots.Mission')",
    );
    // They grow back in five minutes, and the flowers in two.
    let bell = Position::new(33_456, 31_884, 10);
    game.use_at(root, 21_104, UseOn::Itself { window: 1 });
    game.stand_beside(bell);
    game.pass(1);
    game.use_at(bell, 21_088, UseOn::Itself { window: 1 });
    step(
        &game,
        "told(1, 'ThePowderOfTheStars.Harvested') assert(me:carries(21089) == 1 and has(21090, 33456, 31884, 10))",
    );
    game.live(125_000);
    assert!(game.types_at(bell).contains(&21_088));
    assert!(game.types_at(root).contains(&21_106));
    game.live(180_000);
    assert!(game.types_at(root).contains(&21_104));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn oramonds_sewers() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let leaks = [(33_523, 31_947, 10, 21_039), (33_525, 31_917, 9, 21_040)];
    for (x, y, z, leak) in leaks {
        let place = Position::new(x, y, z);
        game.stand_beside(place);
        game.pass(1);
        game.use_at(place, leak, UseOn::Itself { window: 1 });
        assert!(game.types_at(place).contains(&21_792));
        // Only counts for who works for the brothers.
        step(
            &game,
            "told(0, 'TheAncientSewers.Repairs') world.tile(at(33525, 31917, 9))",
        );
    }
    game.pass(125);
    step(&game, "q('TheAncientSewers.Door', 1)");
    for (x, y, z, leak) in leaks {
        let place = Position::new(x, y, z);
        game.stand_beside(place);
        game.pass(1);
        game.use_at(place, leak, UseOn::Itself { window: 1 });
    }
    step(&game, "told(2, 'TheAncientSewers.Repairs')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn oramonds_probe() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "me:hand(21192, 1) me:hand(21208, 2)");
    game.use_carried(21_192, UseOn::Itself { window: 1 });
    step(&game, "q('Probing.Mission', 1)");
    game.use_carried(21_192, UseOn::Itself { window: 1 });
    was_told(&game, "NOTHING OF INTEREST HERE");
    game.use_carried(21_208, UseOn::Itself { window: 1 });
    step(&game, "assert(me:carries(21208) == 2)");
    // Walks around until the detector tells.
    let mut found = false;
    'search: for (z, xs, ys) in [
        (10_u8, 33_612..33_680, 31_867..31_984),
        (11, 33_607..33_665, 31_905..31_954),
    ] {
        for y in ys.step_by(10) {
            for x in xs.clone().step_by(10) {
                let place = Position::new(x, y, z);
                if game.number(&format!("world.tile(at({x}, {y}, {z})) and world.tile(at({x}, {y}, {z})):is_free() and 1 or 0")) == 0 {
                    continue;
                }
                step(&game, &format!("go({x}, {y}, {z})"));
                if game.position() != place {
                    continue;
                }
                game.told();
                game.use_carried(21_192, UseOn::Itself { window: 1 });
                if game
                    .told()
                    .iter()
                    .any(|it| it.contains("abnormal glooth structure"))
                {
                    found = true;
                    break 'search;
                }
            }
        }
    }
    assert!(found);
    let here = game.position();
    game.lay(21_208, 1, here);
    game.use_at(here, 21_208, UseOn::Itself { window: 1 });
    assert!(game.types_at(here).contains(&21_211), "{:?}", game.told());
    game.pass(1);
    game.use_at(here, 21_211, UseOn::Itself { window: 1 });
    step(&game, "assert(me:carries(21301) == 1)");
    assert!(game.types_at(here).contains(&21_212));
    game.pass(65);
    assert!(!game.types_at(here).contains(&21_212));
    // Far from there it is lost.
    step(&game, "go(32369, 32241, 7)");
    game.lay(21_208, 1, HALL);
    game.use_at(HALL, 21_208, UseOn::Itself { window: 1 });
    was_told(&game, "not the right spot");
    assert!(!game.types_at(HALL).contains(&21_208));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn oramonds_glooth_fairy() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let lever = Position::new(33_664, 31_936, 9);
    step(
        &game,
        "for index, one in ipairs(team) do go(33662, 31938, 9, one) end go(33690, 31932, 9, team[5])",
    );
    game.stand_beside(lever);
    game.use_at(lever, 8_913, UseOn::Itself { window: 1 });
    was_told(&game, "in one minute");
    game.use_at(lever, 8_913, UseOn::Itself { window: 1 });
    was_told(&game, "You need to wait 15 minutes");
    stand(&mut game, 61);
    step(
        &game,
        "there('Glooth Fairy', 1) for index = 1, 4 do assert(team[index]:position():distance(at(33684, 31932, 9)) <= 2) end assert(team[5]:position():distance(at(33657, 31943, 9)) <= 1)",
    );
    quiet(&complaints);
}
