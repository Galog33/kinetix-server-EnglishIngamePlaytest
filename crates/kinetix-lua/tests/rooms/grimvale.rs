// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Grimvale: silver, traps, the leaders of the were-beasts and Feroxa.

use super::*;

const HELPERS: &str = "local B = 'U10_80.GrimvaleQuest.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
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

/// It is this day of the month from now on.
fn on_day(game: &Game, day: u8) {
    // What our scripts see is reached through a function of one of them.
    step(game, "string.of_ours = function() end");
    let source = format!(
        "getmetatable(getfenv(string.of_ours)).date = function() return {{ day = {day}, month = 1, year = 2027 }} end"
    );
    game.engine.run_old("a day", &source).unwrap();
}

#[test]
#[ignore = "needs the content and the map"]
fn grimvales_silver() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    on_day(&game, 5);
    let veins = [
        (33_403, 31_559),
        (33_420, 31_583),
        (33_397, 31_584),
        (33_414, 31_593),
        (33_409, 31_578),
        (33_436, 31_607),
    ];
    for (x, y) in veins {
        assert!(game.types_at(Position::new(x, y, 10)).contains(&22_075));
    }
    let vein = Position::new(33_420, 31_583, 10);
    step(&game, "me:hand(3456, 1) me:set_health(1000)");
    game.stand_beside(vein);
    game.pass(1);
    game.use_with(3_456, vein, 22_075);
    was_told(&game, "Only in the light of the full moon");
    on_day(&game, 12);
    // Whoever searches finds, today.
    step(
        &game,
        "RANDOM = math.random math.random = function(...) return ... and 1 or 0 end",
    );
    game.pass(1);
    game.use_with(3_456, vein, 22_075);
    was_told(&game, "strangely affected to the moon");
    step(
        &game,
        "math.random = RANDOM carries(22058, 1) world.create(22076, 1, at(33420, 31585, 10)) go(33420, 31585, 10) assert(me:health() == 1250, me:health())",
    );
    // One mark for each vial.
    step(
        &game,
        "go(33420, 31584, 10) go(33420, 31585, 10) assert(me:health() == 1250)",
    );
    let here = game.position();
    game.lay(3_481, 1, here);
    game.use_with(22_058, here, 3_481);
    assert!(game.types_at(here).contains(&22_074));
    step(&game, "carries(22058, 0)");
    game.pass(1);
    game.use_at(here, 22_074, UseOn::Itself { window: 1 });
    was_told(&game, "Feroxa's room");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn grimvales_leaders() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Nobody goes by the lion's roar yet.
    step(&game, "me:forget_quest(B .. 'AncientFeudShortcut')");
    touch(&mut game, 33_137, 32_352, 5, 33_085);
    was_told(&game, "not worthy to travel");
    step(&game, "q('AncientFeudShortcut', 0)");
    game.pass(1);
    game.use_at(
        Position::new(33_137, 32_352, 5),
        33_085,
        UseOn::Itself { window: 1 },
    );
    step(&game, "is(33117, 32252, 10)");
    for (name, gate, out) in [
        ("Bloodback", (33_167, 31_977, 8), (33_167, 31_978, 8)),
        ("Darkfang", (33_055, 31_910, 9), (33_055, 31_911, 9)),
        ("Sharpclaw", (33_128, 31_971, 9), (33_128, 31_972, 9)),
        ("Shadowpelt", (33_402, 32_097, 9), (33_403, 32_097, 9)),
        ("Black Vixen", (33_442, 32_051, 9), (33_442, 32_052, 9)),
        (
            "Yirkas Blue Scales",
            (33_123, 32_239, 12),
            (33_123, 32_240, 12),
        ),
        (
            "Srezz Yellow Eyes",
            (33_131, 32_252, 12),
            (33_130, 32_252, 12),
        ),
        (
            "Utua Stone Sting",
            (33_123, 32_265, 12),
            (33_123, 32_264, 12),
        ),
        (
            "Katex Blood Tongue",
            (33_114, 32_252, 12),
            (33_115, 32_252, 12),
        ),
    ] {
        let (gx, gy, gz) = gate;
        let (x, y, z) = out;
        step(
            &game,
            &format!(
                "go({x}, {y}, {z}) go({gx}, {gy}, {gz}) there('{name}', 1) assert(me:position() ~= at({x}, {y}, {z}))"
            ),
        );
        // Only one at a time.
        step(
            &game,
            &format!(
                "go({x}, {y}, {z}, team[2]) go({gx}, {gy}, {gz}, team[2]) is({x}, {y}, {z}, team[2])"
            ),
        );
        step(&game, &format!("fall('{name}')"));
        game.pass(61);
        step(
            &game,
            &format!("is({x}, {y}, {z}) go({gx}, {gy}, {gz}) is({x}, {y}, {z}) there('{name}', 0)"),
        );
        was_told(&game, "to face");
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn feroxas_night() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let gate = Position::new(33_430, 31_537, 11);
    let before = game.types_at(gate);
    step(
        &game,
        "world.set_data('feroxa.day', 20270113) world.set_data('feroxa.comes_at', time() + 5) go(33425, 31538, 11)",
    );
    on_day(&game, 13);
    game.pass(70);
    was_told(&game, "drowns in werecreatures");
    game.pass(30 * 60);
    was_told(&game, "Half of the current full moon");
    game.pass(30 * 60);
    was_told(&game, "Feroxa awaits");
    step(&game, "there('Feroxa', 0)");
    game.pass(15 * 60);
    was_told(&game, "You are the contenders");
    step(
        &game,
        "is(33419, 31539, 10) there('Feroxa', 1) go(33426, 31538, 11) go(33430, 31537, 11) is(33419, 31539, 10)",
    );

    // As a woman, and at half of her health a wolf that nothing hurts.
    step(
        &game,
        "local boss = world.creatures_named('Feroxa')[1] boss:hurt(51000)",
    );
    game.pass(2);
    step(
        &game,
        "local boss = world.creatures_named('Feroxa')[1] assert(boss:max_health() == 50000 and boss:health() == 50000) boss:wound({ element = 'fire', from = 5000 }) assert(boss:health() == 50000)",
    );
    // But silver does.
    step(&game, "go(33385, 31545, 11) me:hand(22074, 1)");
    let here = game.position();
    game.lay(22_074, 1, here);
    game.pass(1);
    game.use_at(here, 22_074, UseOn::Itself { window: 1 });
    was_told(&game, "The silvered trap has been set");
    step(
        &game,
        "local boss = world.creatures_named('Feroxa')[1] go(33380, 31545, 11) boss:teleport(at(33385, 31545, 11)) assert(boss:health() == 49000, boss:health()) assert(not has(22059, 33385, 31545, 11))",
    );
    step(&game, "world.creatures_named('Feroxa')[1]:hurt(25000)");
    game.pass(2);
    step(
        &game,
        "local boss = world.creatures_named('Feroxa')[1] assert(boss:max_health() == 150000) fall('Feroxa')",
    );
    game.pass(3);
    step(
        &game,
        "there('Feroxa', 1) assert(world.creatures_named('Feroxa')[1]:max_health() == 130000) fall('Feroxa')",
    );
    game.pass(3);
    step(&game, "there('Feroxa', 0)");
    // The way out of the temple is there again.
    assert_eq!(game.types_at(gate).last(), before.last());
    // And she does not come twice.
    game.pass(120);
    step(&game, "there('Feroxa', 0)");
    quiet(&complaints);
}
