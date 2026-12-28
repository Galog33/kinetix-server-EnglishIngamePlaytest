// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Threatened Dreams: poachers, feathers, vessels of light, and Kroazur.

use super::*;

const HELPERS: &str = "local B = 'U11_40.ThreatenedDreams.'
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

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for _, name in ipairs({ 'QuestLine', 'Mission01.1', 'Mission01.PoacherNotes', 'Mission01.FeathersCount', 'Mission02.1', 'Mission02.KroazurKill', 'Mission02.EnfeebledCount', 'Mission02.FrazzlemawsCount', 'Mission02.FairiesCounter', 'Mission03.1', 'Mission03.UnlikelyCouple' }) do q(name, 0) end
        for number = 1, 5 do q('Mission01.Feathers' .. number, 0) q('Mission02.Fairy0' .. number, 0) for _, light in ipairs({ 'MoonMirrorPos0', 'StarlightPos0', 'SunCatcherPos0' }) do q('Mission02.' .. light .. number, 0) end end
        IS_NIGHT = world.is_night",
    );
    game
}

fn night(game: &Game, is_night: bool) {
    step(
        game,
        &format!("world.is_night = function() return {is_night} end"),
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_of_animals() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let pallet = Position::new(32_787, 31_975, 11);
    let table = game.reachable(12_648, pallet, 6);
    step(&game, "me:hand(25235, 1)");
    game.stand_beside(table);
    game.pass(1);
    game.use_with(25_235, table, 12_648);
    step(&game, "carries(25235, 1) q('Mission01.1', 2)");
    game.use_with(25_235, table, 12_648);
    step(&game, "carries(25235, 0) told(3, 'Mission01.1')");
    // The tent and the notes in it.
    step(
        &game,
        "go(32950, 31813, 7) go(32950, 31811, 7) told(3, 'Mission01.1') q('Mission01.1', 6) go(32950, 31813, 7) go(32950, 31811, 7) told(7, 'Mission01.1')",
    );
    let notes = Position::new(32_949, 31_810, 7);
    let top = *game.types_at(notes).last().unwrap();
    for _ in 0..2 {
        game.pass(1);
        game.use_at(notes, top, UseOn::Itself { window: 1 });
        step(&game, "carries(25242, 1)");
    }
    // Five handfuls of feathers.
    step(&game, "q('Mission01.1', 13)");
    step(
        &game,
        "for _, place in ipairs({ at(33200, 31892, 7), at(33265, 32422, 7), at(33262, 32378, 7), at(33257, 32315, 7), at(33249, 32267, 6) }) do me:teleport(place) me:teleport(at(33262, 32381, 7)) me:teleport(place) end",
    );
    step(&game, "carries(25244, 5) told(14, 'Mission01.1')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_of_nightmares() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "q('Mission02.1', 1) go(33619, 32306, 9) go(33619, 32304, 9) is(33591, 32315, 10) there('Kroazur', 1) world.monster('Enfeebled Silencer', at(33591, 32313, 10))",
    );
    game.hit("Enfeebled Silencer", 1_000, "COMBAT_DEATHDAMAGE");
    game.hit("Kroazur", 1_000, "COMBAT_PHYSICALDAMAGE");
    game.pass(1);
    step(
        &game,
        "told(1, 'Mission02.EnfeebledCount') told(1, 'Mission02.KroazurKill')",
    );
    game.pass(61);
    step(&game, "is(33619, 32306, 9) q('Mission02.1', 3)");
    // The fairies in their logs.
    let cages = [
        (33_576, 32_185, 8),
        (33_621, 32_214, 8),
        (33_559, 32_203, 9),
        (33_505, 32_286, 8),
        (33_440, 32_217, 8),
    ];
    for (x, y, z) in cages {
        touch(&mut game, x, y, z, 25_796);
        assert!(game.types_at(Position::new(x, y, z)).contains(&25_797));
    }
    step(&game, "told(5, 'Mission02.FairiesCounter')");
    game.pass(61);
    assert!(
        game.types_at(Position::new(33_440, 32_217, 8))
            .contains(&25_796)
    );
    touch(&mut game, 33_440, 32_217, 8, 25_796);
    step(&game, "told(5, 'Mission02.FairiesCounter')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_of_light() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let lights = [
        (
            25_729,
            25_730,
            25_975,
            true,
            (33_522, 32_212, 7),
            [
                (33_386, 32_215, 7),
                (33_511, 32_320, 6),
                (33_518, 32_193, 7),
                (33_549, 32_219, 7),
                (33_597, 32_182, 7),
            ],
        ),
        (
            25_731,
            25_732,
            25_976,
            true,
            (33_529, 32_300, 4),
            [
                (33_442, 32_201, 7),
                (33_458, 32_299, 7),
                (33_562, 32_256, 7),
                (33_541, 32_244, 7),
                (33_529, 32_187, 7),
            ],
        ),
        (
            25_733,
            25_734,
            25_977,
            false,
            (33_515, 32_168, 7),
            [
                (33_419, 32_242, 7),
                (33_484, 32_192, 7),
                (33_546, 32_155, 7),
                (33_547, 32_206, 7),
                (33_568, 32_243, 7),
            ],
        ),
    ];
    for (empty, full, worn, by_night, (x, y, z), sources) in lights {
        step(
            &game,
            &format!("q('Mission02.1', 6) me:hand({empty}, 1) go({x}, {y}, {z})"),
        );
        night(&game, !by_night);
        game.use_carried(empty, UseOn::Itself { window: 1 });
        step(&game, &format!("carries({empty}, 1)"));
        night(&game, by_night);
        game.use_carried(empty, UseOn::Itself { window: 1 });
        step(&game, &format!("carries({full}, 1) q('Mission02.1', 7)"));
        for (index, (x, y, z)) in sources.into_iter().enumerate() {
            let source = Position::new(x, y, z);
            game.stand_beside(source);
            game.pass(1);
            let top = *game.types_at(source).last().unwrap();
            game.use_with(full, source, top);
            let left = if index == 4 { empty } else { full };
            step(&game, &format!("carries({left}, 1)"));
        }
        // For good, once Feyrist is safe.
        step(&game, &format!("q('Mission02.1', 8) go({x}, {y}, {z})"));
        game.use_carried(empty, UseOn::Itself { window: 1 });
        step(&game, &format!("carries({worn}, 1)"));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_of_a_couple_and_a_cloak() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:hand(2953, 1) me:hand(25782, 1) q('Mission03.UnlikelyCouple', 2)",
    );
    game.use_carried(25_782, UseOn::Itself { window: 1 });
    step(&game, "carries(25782, 0)");
    step(
        &game,
        "local free for x = 33539, 33543 do for y = 32244, 32248 do local tile = world.tile(at(x, y, 7)) if tile and tile:is_free() then free = at(x, y, 7) end end end me:teleport(free)",
    );
    game.use_carried(2_953, UseOn::Itself { window: 1 });
    was_told(&game, "music notes fall of the panpipes");
    step(
        &game,
        "carries(25782, 1) told(3, 'Mission03.UnlikelyCouple')",
    );
    game.use_carried(2_953, UseOn::Itself { window: 1 });
    step(&game, "carries(25782, 1)");

    // A herb that is only there by night.
    let fern = Position::new(33_497, 32_196, 7);
    night(&game, true);
    game.pass(31);
    touch(&mut game, 33_497, 32_196, 7, 25_783);
    step(&game, "carries(5953, 1)");
    game.pass(1);
    game.use_at(fern, 25_783, UseOn::Itself { window: 1 });
    step(&game, "carries(5953, 1)");
    night(&game, false);
    game.pass(31);
    assert!(!game.types_at(fern).contains(&25_783));

    // The swans lose five feathers each, by day.
    step(&game, "q('Mission02.1', 8)
        local swans = { { 33494, 32243 }, { 33495, 32315 }, { 33458, 32291 }, { 33464, 32228 }, { 33500, 32191 }, { 33547, 32222 }, { 33591, 32196 }, { 33531, 32254 } }
        for number, swan in ipairs(swans) do
            local walked = 0
            for x = -2, 2 do for y = -2, 2 do
                local tile = world.tile(at(swan[1] + x, swan[2] + y, 7))
                if tile and tile:is_free() then walked = walked + 1 me:teleport(tile.position) end
            end end
            assert(walked > 0, 'no place beside swan ' .. number)
            carries(26181, 5 * number)
        end");
    quiet(&complaints);
}
