// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Grimvale: silver, traps, the leaders of the were-beasts and Feroxa.

use super::*;
use kinetix_core::{ItemPlace, StoredItem};

const HELPERS: &str = "local B = 'U10_80.GrimvaleQuest.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function free(place) local tile = world.tile(place) return tile and tile:is_free() end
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
        "string.dice = math.random math.random = function(...) return ... and 1 or 0 end",
    );
    game.pass(1);
    game.use_with(3_456, vein, 22_075);
    was_told(&game, "strangely affected to the moon");
    step(
        &game,
        "math.random = string.dice carries(22058, 1) world.create(22076, 1, at(33420, 31585, 10)) go(33420, 31585, 10) assert(me:health() == 1250, me:health())",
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
    step(&game, "q('AncientFeudShortcut', 1)");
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
        "world.set_data('feroxa.day', 20270113) world.set_data('feroxa.comes_at', time() + 5) go(33425, 31538, 11) me:set_quest(B .. 'Blossoms', 1) me:set_quest(B .. 'Beasts', 50) me:set_quest(B .. 'Moon', 1) go(33426, 31538, 11, team[2])",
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
        "is(33419, 31539, 10) told(2, 'Moon') there('Feroxa', 1) go(33426, 31538, 11) go(33430, 31537, 11) is(33419, 31539, 10)
        is(33426, 31538, 11, team[2]) go(33429, 31537, 11, team[2]) go(33430, 31537, 11, team[2]) assert(team[2]:position() ~= at(33419, 31539, 10), 'without helping')",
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

const DEEDS: &str = "local function achieved(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return true end end return false end ";

/// Something the player has with it, to use something else on.
fn held(type_id: u16) -> UseOn {
    UseOn::Thing {
        spot: Spot::Body(0),
        stack: 0,
        type_id,
    }
}

fn deed(game: &Game, source: &str) {
    step(game, &format!("{DEEDS}{source}"));
}

#[test]
#[ignore = "needs the content and the map"]
fn grimvales_nightshade() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "me:hand(2854)");
    on_day(&game, 5);
    game.pass(61);
    touch(&mut game, 33_353, 31_687, 8, 22_063);
    was_told(&game, "currently not blooming");
    on_day(&game, 13);
    game.pass(61);
    for (x, y, z) in [
        (33_353, 31_687, 8),
        (33_314, 31_638, 9),
        (33_384, 31_635, 9),
    ] {
        touch(&mut game, x, y, z, 22_064);
        was_told(&game, "You pick the large blooming blossom");
        game.pass(1);
        game.use_at(Position::new(x, y, z), 22_063, UseOn::Itself { window: 1 });
        was_told(&game, "currently not blooming");
    }
    deed(&game, "carries(22082, 3) told(1, 'Moon')");
    // Each blooms again after half an hour.
    game.pass(61);
    step(&game, "assert(has(22063, 33384, 31635, 9))");
    game.later(30 * 60);
    game.pass(61);
    step(
        &game,
        "assert(has(22064, 33353, 31687, 8) and has(22064, 33384, 31635, 9))",
    );
    on_day(&game, 15);
    game.pass(61);
    step(&game, "assert(has(22063, 33353, 31687, 8))");
    // Whoever kills were-creatures helps.
    for name in ["Werewolf", "Werefox", "Werebear"] {
        step(
            &game,
            &format!("assert(world.monster('{name}', me:position()))"),
        );
        game.hit(name, 200, "COMBAT_HOLYDAMAGE");
    }
    game.pass(1);
    step(&game, "told(3, 'Beasts')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_curse_spreads() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let itself = UseOn::Itself { window: 1 };
    step(&game, "me:hand(2854) q('Spread', 2) q('SanctumAccess', 0)");
    // Four notes, one of each place.
    for (x, y, z, note) in [
        (33_268, 31_830, 3, 27_372),
        (33_268, 31_830, 4, 27_371),
        (33_267, 31_833, 4, 27_443),
        (33_266, 31_848, 8, 27_370),
    ] {
        let place = Position::new(x, y, z);
        let top = *game.types_at(place).last().unwrap();
        touch(&mut game, x, y, z, top);
        was_told(&game, "You have found a");
        step(&game, &format!("carries({note}, 1)"));
        game.pass(1);
        game.use_at(place, top, itself);
        step(&game, &format!("carries({note}, 1)"));
    }
    // The cure: berries, nuggets, dust and the apparatus.
    step(&game, "q('Spread', 3) me:hand(27465) me:hand(3456)");
    for (x, y) in [(33_070, 31_924), (33_122, 31_955), (33_069, 31_986)] {
        assert!(
            game.types_at(Position::new(x, y, 9)).contains(&27_459),
            "{x} {y}"
        );
    }
    touch(&mut game, 33_070, 31_924, 9, 27_459);
    was_told(&game, "You pluck a tuft of shadow bite");
    for (x, y, z, rock) in [(33_051, 32_084, 12, 27_488), (33_039, 32_036, 13, 27_489)] {
        let place = Position::new(x, y, z);
        game.stand_beside(place);
        game.pass(1);
        game.use_with(3_456, place, rock);
        was_told(&game, "You mine some");
    }
    let grinder = Position::new(33_258, 31_826, 5);
    game.stand_beside(grinder);
    for nuggets in [27_444, 27_445] {
        game.pass(1);
        game.use_with(nuggets, grinder, 21_573);
    }
    step(
        &game,
        "carries(27460, 1) carries(27446, 1) carries(27447, 1)",
    );
    let apparatus = Position::new(33_268, 31_830, 2);
    let top = *game.types_at(apparatus).last().unwrap();
    game.stand_beside(apparatus);
    game.pass(1);
    game.use_with(27_446, apparatus, top);
    was_told(&game, "Mind the order");
    for (part, text) in [
        (27_465, "silver dust now"),
        (27_447, "gold dust now"),
        (27_446, "berries now"),
        (27_460, "The cure is complete"),
    ] {
        game.pass(1);
        game.use_with(part, apparatus, top);
        was_told(&game, text);
    }
    step(
        &game,
        "carries(27461, 1) for _, kind in ipairs({ 27465, 27447, 27446, 27460 }) do carries(kind, 0) end",
    );
    // The flame lets nobody in before the five white stones stand like a V.
    step(
        &game,
        "q('Spread', 5) go(33405, 32019, 9) go(33405, 32020, 9) assert(me:position() ~= at(33399, 32026, 9))",
    );
    was_told(&game, "does not let you pass");
    let ground = |game: &Game, x, y| game.types_at(Position::new(x, y, 11))[0];
    for (column, pulls) in [(1u16, 1), (2, 2), (3, 1)] {
        for _ in 0..pulls {
            let lever = Position::new(33_446 + column, 31_573, 11);
            let kind = game
                .types_at(lever)
                .into_iter()
                .find(|it| [9_125, 9_126].contains(it))
                .unwrap();
            touch(&mut game, lever.x, lever.y, 11, kind);
        }
        assert_eq!(ground(&game, 33_446 + column, 31_574 + pulls), 463);
        assert_eq!(ground(&game, 33_446 + column, 31_574), 429);
    }
    step(&game, "told(0, 'SanctumAccess')");
    let lever = Position::new(33_446, 31_573, 11);
    let kind = game
        .types_at(lever)
        .into_iter()
        .find(|it| [9_125, 9_126].contains(it))
        .unwrap();
    touch(&mut game, 33_446, 31_573, 11, kind);
    step(&game, "told(1, 'SanctumAccess')");
    for x in 33_446..=33_450 {
        assert_eq!(ground(&game, x, 31_574), 463);
    }
    step(
        &game,
        "go(33405, 32019, 9) go(33405, 32020, 9) is(33399, 32026, 9) go(33399, 32025, 9) is(33405, 32019, 9)",
    );
    // The basin, the totems and the basin again.
    step(&game, "local found for x = 33343, 33355 do for y = 32071, 32077 do local to = at(x, y, 10) if not found and free(to) then found = to end end end
        assert(found, 'no way to the basin') string.basin = found me:teleport(found) told(6, 'Spread')");
    was_told(&game, "gets tainted");
    step(&game, "q('Spread', 8) me:hand(27499)");
    for (x, y, z) in [
        (33_680, 31_630, 7),
        (32_809, 32_581, 7),
        (32_949, 31_489, 6),
    ] {
        let totem = Position::new(x, y, z);
        game.stand_beside(totem);
        game.pass(1);
        game.use_carried(27_499, itself);
        was_told(&game, "You remove the curse");
    }
    step(
        &game,
        "told(9, 'Spread') carries(27499, 1) me:teleport(string.basin) told(10, 'Spread')",
    );
    was_told(&game, "the curse is lifted");
    // The death portals carry whoever did it all.
    step(
        &game,
        "go(33066, 31977, 9) go(33064, 31977, 9) assert(me:position() ~= at(33429, 32081, 9))",
    );
    step(
        &game,
        "q('Spread', 14) go(33066, 31977, 9) go(33064, 31977, 9) is(33429, 32081, 9) go(33429, 32083, 9) is(33066, 31977, 9)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn an_ancient_feud() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let itself = UseOn::Itself { window: 1 };
    step(&game, "me:hand(2854) q('AncientFeudShortcut', 0) q('AncientFeudDoors', 0) q('Feud', 2)
        local function visit(x0, y0, x1, y1, z)
            for x = x0, x1 do for y = y0, y1 do if free(at(x, y, z)) then return go(x, y, z) end end end
            error('no way to ' .. x0 .. ' ' .. y0)
        end
        visit(33142, 32422, 33157, 32440, 11) visit(33189, 32446, 33194, 32451, 11) told(2, 'Feud') visit(33203, 32430, 33207, 32434, 10) told(3, 'Feud')");
    // The dinner.
    step(
        &game,
        "q('Feud', 6) me:hand(4839) me:hand(33917) for _ = 1, 4 do me:hand(33946) end me:hand(33930, 5)",
    );
    let fire = Position::new(33_160, 32_394, 11);
    let top = *game.types_at(fire).last().unwrap();
    game.stand_beside(fire);
    game.pass(1);
    game.use_with(4_839, fire, top);
    step(&game, "carries(33947, 1) carries(4839, 0)");
    touch(&mut game, 33_136, 32_353, 5, 7_957);
    was_told(&game, "five lion's manes");
    game.pass(1);
    game.use_at(Position::new(33_136, 32_353, 5), 7_957, itself);
    was_told(&game, "nothing left");
    step(&game, "carries(9691, 5)");
    // A rat, salt on it, and into the cask.
    step(
        &game,
        "me:hand(31489) go(33138, 32353, 5) string.dice = math.random math.random = function(...) return ... and 1 or 0 end
        assert(world.monster('Cave Rat', me:position()))",
    );
    let rat = game.creature_near("Cave Rat");
    game.use_carried(31_489, UseOn::Creature(rat));
    was_told(&game, "You caught a cave rat");
    step(
        &game,
        "math.random = string.dice there('Cave Rat', 0) carries(33946, 5)",
    );
    for (before, after) in [
        (33_917, 33_931),
        (33_931, 33_939),
        (33_939, 33_940),
        (33_940, 33_941),
        (33_941, 33_942),
    ] {
        game.use_carried(33_930, held(33_946));
        step(&game, "carries(33916, 1)");
        game.use_carried(33_916, held(before));
        step(
            &game,
            &format!("carries({after}, 1) carries({before}, 0) carries(33916, 0)"),
        );
    }
    step(&game, "carries(33946, 0) carries(33930, 0)");
    // The shrine only burns with a blessed torch.
    let shrine = Position::new(33_191, 32_448, 11);
    let top = *game.types_at(shrine).last().unwrap();
    step(
        &game,
        "q('Feud', 7) me:hand(34017) me:hand(34017) me:hand(21389, 1) me:hand(21389, 1) me:hand(3469)",
    );
    game.stand_beside(shrine);
    game.pass(1);
    game.use_with(34_017, shrine, top);
    was_told(&game, "Maybe holy fire is needed");
    step(&game, "told(8, 'Feud') q('Feud', 9)");
    for _ in 0..2 {
        game.use_carried(3_469, held(21_389));
    }
    step(
        &game,
        "carries(34077, 2) carries(21389, 0) go(33096, 32267, 11)",
    );
    game.use_carried(34_077, held(34_017));
    was_told(&game, "not the right place");
    step(&game, "go(33097, 32267, 11)");
    game.use_carried(34_077, held(34_017));
    was_told(&game, "begins to sparkle");
    step(
        &game,
        "carries(34016, 1) carries(34017, 1) carries(34077, 0)",
    );
    game.stand_beside(shrine);
    game.pass(1);
    game.use_with(34_016, shrine, top);
    was_told(&game, "you burn it down");
    step(&game, "told(10, 'Feud') carries(34016, 0)");
    // The hyaenas count.
    step(&game, "q('Feud', 11)");
    for name in ["Werehyaena", "Werehyaena Shaman"] {
        step(
            &game,
            &format!("assert(world.monster('{name}', me:position()))"),
        );
        game.hit(name, 200, "COMBAT_HOLYDAMAGE");
    }
    game.pass(1);
    step(&game, "told(2, 'Hyaenas') q('Feud', 12)");
    // The column asks for the ring, the statue for four things.
    let column = Position::new(33_092, 32_314, 11);
    let top = *game.types_at(column).last().unwrap();
    touch(&mut game, 33_092, 32_314, 11, top);
    was_told(&game, "not worthy to travel");
    let ring = StoredItem {
        id: 77,
        place: ItemPlace::Body(9),
        type_id: 34_080,
        count: 1,
        attributes: None,
    };
    let me = game.player;
    game.world.borrow_mut().equip(me, vec![ring]);
    game.pass(1);
    game.use_at(column, top, itself);
    step(&game, "is(33090, 32280, 12)");
    let statue = Position::new(33_116, 32_307, 12);
    let top = *game.types_at(statue).last().unwrap();
    touch(&mut game, 33_116, 32_307, 12, top);
    step(
        &game,
        "told(13, 'Feud') told(1, 'AncientFeudDoors') go(33120, 32314, 12) go(33120, 32311, 12) assert(me:position() ~= at(33130, 32324, 12))",
    );
    was_told(&game, "not worthy to see");
    step(&game, "me:hand(34100) me:hand(34101) me:hand(34102)");
    touch(&mut game, 33_116, 32_307, 12, top);
    was_told(&game, "waits for something");
    step(
        &game,
        "told(13, 'Feud') carries(34100, 1) assert(world.monster('Srezz Yellow Eyes', me:position()))",
    );
    game.hit("Srezz Yellow Eyes", 200, "COMBAT_HOLYDAMAGE");
    step(&game, "carries(34103, 1)");
    game.pass(1);
    game.use_at(statue, top, itself);
    step(
        &game,
        "told(14, 'Feud') carries(34100, 0) carries(34103, 0) go(33120, 32314, 12) go(33120, 32311, 12) is(33130, 32324, 12) go(33130, 32321, 12) is(33120, 32314, 12)",
    );
    quiet(&complaints);
}
