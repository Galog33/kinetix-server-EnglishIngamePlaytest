// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Dreamer's Challenge: every riddle on the way, the documents and the tower.

use super::*;

const HELPERS: &str =
    "local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function drop(kind, x, y, z, count) return world.create(kind, count or 1, at(x, y, z)) end
    local KNIGHT, BONES = 'U7_9.NightmareOutfits.Outfits', 'U7_9.BrotherhoodOutfits.Outfits' ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn pull_at(game: &mut Game, x: u16, y: u16, z: u8) {
    let lever = Position::new(x, y, z);
    game.stand_beside(lever);
    game.pull(lever);
}

#[test]
#[ignore = "needs the content and the map"]
fn hugo_the_trees_and_the_pillows() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:set_health(me:max_health()) go(32861, 32240, 9) go(32861, 32239, 9) is(32861, 32240, 9)
        assert(me:health() < me:max_health())
        assert(me:give(3595, 2)) go(32861, 32239, 9) is(32861, 32235, 9) assert(me:carries(3595) == 1)
        go(32861, 32236, 9) is(32861, 32240, 9)",
    );
    // The switch above the trees wants a death ring.
    game.stand_beside(Position::new(32_857, 32_226, 11));
    let switch = Position::new(32_857, 32_225, 11);
    game.throw_down(3_052, switch);
    step(
        &game,
        "assert(has(3636, 32857, 32231, 11) and has(3052, 32857, 32225, 11))",
    );
    game.throw_down(6_299, switch);
    step(
        &game,
        "for y = 32231, 32233 do assert(not has(3636, 32857, y, 11)) end assert(not has(6299, 32857, 32225, 11))
        team[2]:teleport(at(32857, 32232, 11)) go(32857, 32230, 11) is(32819, 32347, 9) is(32857, 32234, 11, team[2])
        for y = 32231, 32233 do assert(has(3636, 32857, y, 11)) end",
    );
    // Rows go to the right and columns down, all the way around.
    step(
        &game,
        "local function row(y) local kinds = {}
            for x = 32818, 32823 do for _, item in ipairs(world.tile(at(x, y, 9)):items()) do
                if item:type() == 900 or item:type() >= 2394 and item:type() <= 2397 then
                    kinds[#kinds + 1] = item:type() == 900 and 2397 or item:type() end end end
            return kinds end
        local before = row(32335) go(32816, 32335, 9) assert(has(430, 32816, 32335, 9)) local later = row(32335)
        assert(#before == 6) for i = 1, 6 do assert(later[i % 6 + 1] == before[i], i) end
        go(32815, 32335, 9) assert(has(431, 32816, 32335, 9))
        local top, last = row(32334), row(32339) go(32820, 32332, 9) assert(row(32334)[3] == last[3] and row(32335)[3] == top[3])
        go(32825, 32347, 9) go(32826, 32347, 9) is(32825, 32347, 9)
        for column = 0, 5 do for line = 0, 5 do
            for _, item in ipairs(world.tile(at(32818 + column, 32334 + line, 9)):items()) do
                if item:type() == 900 or item:type() >= 2394 and item:type() <= 2397 then
                    item:become(2394 + (column > 2 and 2 or 0) + (line > 2 and 1 or 0)) end end end end
        go(32826, 32347, 9) is(32766, 32275, 14)
        local counts = {} for y = 32334, 32339 do for _, kind in ipairs(row(y)) do counts[kind] = (counts[kind] or 0) + 1 end end
        for kind = 2394, 2397 do assert(counts[kind] == 9, kind) end
        go(32825, 32347, 9) go(32826, 32347, 9) is(32825, 32347, 9)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn walls_heroes_and_sacrifices() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:set_health(me:max_health()) go(32762, 32289, 14) go(32762, 32290, 14) is(32762, 32305, 14) go(32762, 32291, 14)",
    );
    for (x, y) in [
        (32_763, 32_291),
        (32_761, 32_291),
        (32_763, 32_289),
        (32_761, 32_289),
    ] {
        let lever = Position::new(x, y, 14);
        step(&game, &format!("go(32762, {y}, 14)"));
        game.pull(lever);
        assert!(game.types_at(lever).contains(&2_773), "{lever}");
    }
    step(
        &game,
        "go(32762, 32289, 14) go(32762, 32290, 14) is(32852, 32287, 14)",
    );
    // The walls come back, and the pillars hurt whoever stays.
    step(&game, "me:set_health(me:max_health()) go(32762, 32291, 14)");
    game.live(9_000);
    step(
        &game,
        "local lost = me:max_health() - me:health() assert(lost > 300 and lost <= 730, lost)
        for x = 32760, 32764 do assert(not world.tile(at(x, 32288, 14)):is_free(), x) end
        assert(has(1272, 32760, 32288, 14) and has(1270, 32764, 32290, 14) and has(2772, 32761, 32289, 14))",
    );

    // The names of the heroes.
    pull_at(&mut game, 32_838, 32_263, 14);
    pull_at(&mut game, 32_838, 32_263, 14);
    step(
        &game,
        "assert(world.tile(at(32838, 32264, 14)):item(3547):count() == 8 and world.tile(at(32839, 32263, 14)):item(3548):count() == 12)",
    );
    pull_at(&mut game, 32_836, 32_278, 14);
    step(&game, "assert(not has(2153, 32835, 32285, 14))");
    pull_at(&mut game, 32_834, 32_285, 14);
    step(&game, "assert(has(2153, 32838, 32285, 14))");
    pull_at(&mut game, 32_834, 32_285, 14);
    step(
        &game,
        "assert(has(6298, 32836, 32288, 14))
        for _, spot in ipairs({ { 32845, 32264 }, { 32843, 32266 }, { 32843, 32268 }, { 32845, 32268 }, { 32844, 32267 }, { 32840, 32269 } }) do
            drop(3548, spot[1], spot[2], 14) end
        for _, spot in ipairs({ { 32841, 32269 }, { 32840, 32268 }, { 32842, 32267 }, { 32845, 32269 } }) do drop(3547, spot[1], spot[2], 14) end",
    );
    let inner = |game: &mut Game| {
        pull_at(game, 32_834, 32_285, 14);
        pull_at(game, 32_834, 32_285, 14);
    };
    inner(&mut game);
    step(
        &game,
        "assert(has(6298, 32836, 32288, 14)) assert(world.tile(at(32845, 32269, 14)):item(3547):remove())",
    );
    inner(&mut game);
    step(
        &game,
        "assert(has(1949, 32836, 32288, 14)) go(32836, 32288, 14) is(32874, 32275, 14) assert(has(6298, 32836, 32288, 14))",
    );

    // The four sacrifices, and what the lever does to the well.
    step(
        &game,
        "drop(3052, 32881, 32267, 14) drop(6299, 32881, 32273, 14) go(32874, 32269, 14)",
    );
    game.lay(2_886, 1, Position::new(32_878, 32_270, 14));
    game.lay(2_118, 1, Position::new(32_884, 32_270, 14));
    game.live(2_000);
    step(&game, "assert(has(1842, 32881, 32270, 14))");
    pull_at(&mut game, 32_873, 32_263, 14);
    game.live(1_500);
    step(
        &game,
        "assert(has(2098, 32874, 32263, 14) and has(1949, 32881, 32270, 14) and not has(3052, 32881, 32267, 14))
        go(32881, 32270, 14) is(32920, 32296, 13) assert(has(1842, 32881, 32270, 14) and has(2094, 32874, 32263, 14) and has(2772, 32873, 32263, 14))",
    );
    pull_at(&mut game, 32_873, 32_263, 14);
    step(&game, "go(32369, 32241, 7)");
    game.live(1_500);
    step(
        &game,
        "assert(has(2772, 32873, 32263, 14) and has(2097, 32875, 32264, 14))
        go(32933, 32270, 13) go(32933, 32269, 13) is(32753, 32344, 14)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn documents_and_the_tower() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let documents = |game: &mut Game| {
        for document in [768, 769, 770] {
            game.use_carried(document, UseOn::Itself { window: 1 });
        }
    };
    step(
        &game,
        "for kind = 768, 770 do assert(me:give(kind, 3)) end assert(me:give(5021, 3)) team[2]:set_quest(BONES, 4) team[2]:set_quest(KNIGHT, 0)",
    );
    documents(&mut game);
    step(
        &game,
        "assert(not me:has_outfit('Nightmare') and me:carries(768) == 3) me:set_quest(KNIGHT, 2)",
    );
    documents(&mut game);
    step(
        &game,
        "assert(me:has_outfit('Nightmare', 1) and not me:has_outfit('Nightmare', 2) and me:carries(768) == 2 and me:carries(770) == 3)
        me:set_quest(KNIGHT, 3)",
    );
    documents(&mut game);
    documents(&mut game);
    step(
        &game,
        "assert(me:has_outfit('Nightmare', 3) and me:carries(770) == 2 and me:carries(768) == 2)
        drop(3028, 32836, 32221, 14, 2)",
    );
    // Only the head of an order writes them, one for each diamond.
    pull_at(&mut game, 32_837, 32_221, 14);
    step(
        &game,
        "assert(not has(768, 32836, 32221, 14)) me:set_quest(KNIGHT, 4)",
    );
    pull_at(&mut game, 32_837, 32_221, 14);
    game.live(4_500);
    pull_at(&mut game, 32_837, 32_221, 14);
    game.live(4_500);
    pull_at(&mut game, 32_837, 32_221, 14);
    step(
        &game,
        "local written = 0 for _, item in ipairs(world.tile(at(32836, 32221, 14)):items()) do if item:type() == 768 then written = written + 1 end end
        assert(written == 2 and not has(3028, 32836, 32221, 14), written)
        me:set_quest(KNIGHT, 2) go(32841, 32226, 14) go(32840, 32226, 14) is(32835, 32225, 14)
        go(32788, 32228, 14) go(32788, 32227, 14) is(32790, 32227, 14)
        go(32821, 32344, 6) go(32822, 32344, 6) is(32360, 31782, 7) assert(me:carries(5021) == 2)
        go(32818, 32346, 5) go(32818, 32347, 5) is(32649, 31925, 11)
        go(32816, 32344, 4) go(32815, 32344, 4) is(32816, 32344, 4) assert(me:carries(5021) == 1)
        me:take(5021, 1) go(32821, 32344, 6) go(32822, 32344, 6) is(32821, 32344, 6)",
    );
    quiet(&complaints);
}
