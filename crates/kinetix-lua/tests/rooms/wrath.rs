// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Wrath of the Emperor: the Lion's Den, the teleport of the rebels, the
//! portals, the Keeper, the four parts of the emperor and the snake god.

use super::*;

const HELPERS: &str = "local W = 'U8_6.WrathOfTheEmperor.'
    local function q(name, value) if value then me:set_quest(W .. name, value) else return me:quest(W .. name) end end
    local function told(value, name) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position())) end
    local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function jailed() is(33361, 31206, 8) assert(me:carries(11328) == 0) end
    local function hidden() me:hand(11328, 1) me:end_disguise() me:disguise_as_item(11328) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// Where the first one with a name stands.
fn place_of(game: &Game, name: &str) -> Position {
    let axis = |axis: &str| {
        game.number(&format!(
            "world.creatures_named('{name}')[1]:position().{axis}"
        ))
    };
    Position::new(
        u16::try_from(axis("x")).unwrap(),
        u16::try_from(axis("y")).unwrap(),
        u8::try_from(axis("z")).unwrap(),
    )
}

/// Where something lies that fell not far from a place.
fn remains(game: &Game, kind: u16, near: Position) -> Position {
    let range = -20_i8..=20;
    let mut places = range
        .clone()
        .flat_map(|y| range.clone().map(move |x| (x, y)));
    let found = places.find_map(|(x, y)| {
        let place = near.offset(x, y, 0)?;
        game.types_at(place).contains(&kind).then_some(place)
    });
    found.unwrap_or_else(|| panic!("no {kind} near {near}"))
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_through_the_lions_den() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    stand(&mut game, 60);
    step(
        &game,
        "q('Questline', 2) assert(me:hand(11328, 1)) go(33387, 31141, 8)",
    );
    game.use_carried(11_328, UseOn::Itself { window: 1 });
    step(&game, "assert(me:look_item() == 11328)");
    // All doors open and close their slits together, every ten seconds.
    step(&game, "local slits = 0 for _, y in ipairs({ 31139, 31134, 31126, 31119, 31118 }) do slits = slits + (has(11257, 33385, y, 8) and 1 or 0) end
        assert(slits == 5 or slits == 0, slits) assert(has(11257, 33380, 31093, 8) == (slits == 5)) me:set_data('open', slits == 5)");
    step(
        &game,
        "local open = me:data('open') go(33386, 31134, 8) if open then jailed() hidden() else is(33386, 31134, 8) end",
    );
    game.pass(10);
    step(
        &game,
        "local open = not me:data('open') go(33387, 31134, 8) if open then jailed() else is(33387, 31134, 8) me:take(11328, 1) end me:end_disguise() me:set_data('open')",
    );
    // Without the crate any door sees.
    step(&game, "go(33386, 31126, 8) jailed() hidden()");

    // A lamp is one step away, and the way passes where none reaches.
    step(
        &game,
        "go(33383, 31112, 8) told(1, 'Message') go(33380, 31110, 8) jailed() hidden() go(33385, 31110, 8) is(33385, 31110, 8)",
    );
    let (first, second, third) = (
        Position::new(33_370, 31_067, 9),
        Position::new(33_359, 31_070, 9),
        Position::new(33_351, 31_069, 9),
    );
    for (switch, x, y) in [
        (first, 33_371, 31_075),
        (second, 33_358, 31_077),
        (third, 33_347, 31_074),
    ] {
        step(&game, &format!("go({x}, {y}, 8) jailed() hidden()"));
        game.stand_beside(switch);
        game.pull(switch);
        step(&game, &format!("go({x}, {y}, 8) is({x}, {y}, 8)"));
        game.pass(28);
        step(
            &game,
            &format!("go(33385, 31110, 8) go({x}, {y}, 8) is({x}, {y}, 8) go(33385, 31110, 8)"),
        );
        game.pass(3);
        step(&game, &format!("go({x}, {y}, 8) jailed() hidden()"));
    }
    // The wall below stays away for ten seconds, and moves who stands there.
    let wall = Position::new(33_349, 31_075, 8);
    step(&game, "assert(has(8291, 33355, 31069, 9))");
    game.stand_beside(wall);
    game.pull(wall);
    step(
        &game,
        "assert(not has(8291, 33355, 31069, 9) and not has(8348, 33355, 31071, 9)) go(33355, 31070, 9) is(33355, 31070, 9)",
    );
    game.pass(11);
    step(
        &game,
        "is(33356, 31069, 9) assert(has(8291, 33355, 31069, 9) and has(8293, 33355, 31070, 9) and has(8348, 33355, 31068, 9) and has(8348, 33355, 31071, 9))",
    );

    step(
        &game,
        "assert(me:look_item() == 11328) go(33323, 31080, 7) assert(me:look_item() == 0)",
    );
    // The way out of the cell gives the crate back.
    step(&game, "me:take(11328, me:carries(11328)) go(33362, 31202, 8) is(33362, 31202, 8) q('PrisonReleaseStatus', 1) me:disguise_as(348)
        go(33362, 31203, 8) go(33362, 31202, 8) is(33359, 31183, 8) assert(me:carries(11328) == 1 and me:look() ~= 348, me:carries(11328) .. ' ' .. me:look()) told(0, 'PrisonReleaseStatus')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_teleport_and_sceptre() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "q('Questline', 4) go(33282, 31038, 10) assert(me:hand(11329, 1))",
    );
    let here = game.position();
    for kind in [11_341, 11_331] {
        game.lay(kind, 1, here);
        let with = if kind == 11_341 { 11_329 } else { 11_344 };
        game.use_with(with, here, kind);
    }
    step(
        &game,
        "for kind, count in pairs({ [11347] = 1, [11329] = 0, [11341] = 0, [11344] = 0, [11331] = 0 }) do assert(me:carries(kind) == count, kind .. ' ' .. me:carries(kind)) end",
    );
    let water = Position::new(33_282, 31_037, 10);
    game.use_with(11_347, water, 10_494);
    step(&game, "assert(me:carries(11333) == 1)");
    let basin = game.number("(function() for x = 33200, 33300 do for y = 31000, 31110 do local tile = world.tile(at(x, y, 10)) if tile and tile:item(11345) then return x * 100000 + y end end end end)()");
    let basin = Position::new(
        u16::try_from(basin / 100_000).unwrap(),
        u16::try_from(basin % 100_000).unwrap(),
        10,
    );
    game.stand_beside(basin);
    game.use_with(11_333, basin, 11_345);
    step(&game, "assert(me:carries(11334) == 1) go(33282, 31038, 10)");
    game.use_with(11_334, water, 10_494);
    step(
        &game,
        "told(5, 'Questline') told(2, 'Mission02') assert(me:carries(11334) == 0 and has(10113, 33282, 31037, 10) and has(10113, 33283, 31035, 10))",
    );
    game.pass(61);
    step(
        &game,
        "assert(has(10494, 33282, 31037, 10) and has(10494, 33283, 31038, 10))",
    );

    // The altar takes three parts, only from who was sent for them.
    let altar = Position::new(32_801, 32_640, 15);
    step(
        &game,
        "q('Questline', 9) for _, part in ipairs({ 11368, 11369, 11370 }) do assert(me:hand(part, 1)) end",
    );
    game.stand_beside(altar);
    game.pull(altar);
    step(&game, "assert(me:carries(11371) == 0) q('Questline', 10)");
    game.pull(altar);
    step(
        &game,
        "assert(me:carries(11371) == 1 and me:carries(11368) + me:carries(11369) + me:carries(11370) == 0) told(11, 'Questline')",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_portals_lifts_and_doors() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "local function way(name, value, x, y, z, a, b, c)
            local from = world.position(x, y + 2, z)
            for _, spot in ipairs({ { 0, 2 }, { 2, 0 }, { 0, -2 }, { -2, 0 }, { 2, 2 }, { -2, 2 }, { 1, 1 }, { 0, 1 }, { 0, -1 }, { -1, 0 }, { 1, 0 } }) do
                local tile = world.tile(at(x + spot[1], y + spot[2], z)) if tile and tile:is_free() then from = at(x + spot[1], y + spot[2], z) break end end
            q('TeleportAccess.' .. name, 0) me:teleport(from) assert(me:position() == from, name .. ' no place')
            me:teleport(at(x, y, z)) assert(me:position() == from, name .. ' let in: ' .. tostring(me:position()))
            q('TeleportAccess.' .. name, value) me:teleport(at(x, y, z)) assert(me:position() == at(a, b, c), name .. ': ' .. tostring(me:position())) end
        way('Rebel', 1, 33136, 31248, 6, 33211, 31065, 9) way('Rebel', 1, 33211, 31067, 9, 33138, 31248, 6)
        way('Zlak', 1, 33216, 31067, 9, 33078, 31219, 8) way('Zlak', 1, 33076, 31218, 8, 33216, 31069, 9)
        way('Zizzle', 1, 33084, 31213, 8, 33094, 31122, 12) way('Zizzle', 3, 33092, 31122, 12, 33083, 31214, 8)
        way('SleepingDragon', 1, 33111, 31123, 12, 33240, 31247, 10) way('SleepingDragon', 2, 33111, 31123, 12, 33028, 31086, 13)
        way('SleepingDragon', 2, 33240, 31249, 10, 33109, 31122, 12)
        way('InnerSanctum', 1, 33238, 31220, 10, 33028, 31086, 13) way('InnerSanctum', 1, 33028, 31084, 13, 33109, 31122, 12)
        way('AwarnessEmperor', 1, 33072, 31150, 15, 33361, 31397, 9) way('AwarnessEmperor', 1, 33360, 31395, 9, 33071, 31152, 15)
        way('AwarnessEmperor', 1, 33365, 31415, 10, 33071, 31152, 15)
        way('BossRoom', 1, 33136, 31249, 6, 33360, 31397, 9) way('BossRoom', 1, 33359, 31395, 9, 33138, 31249, 6)");
    // A scale of corruption for each time.
    step(&game, "q('TeleportAccess.Zizzle', 3) go(33083, 31214, 8) go(33084, 31213, 8) is(33083, 31214, 8) assert(world.create(11673, 1, at(33086, 31214, 8)))
        go(33084, 31213, 8) is(33094, 31122, 12) assert(not has(11673, 33086, 31214, 8)) go(33083, 31214, 8) go(33084, 31213, 8) is(33083, 31214, 8)");
    let lifts = [
        (Position::new(33_078, 31_079, 13), "is(33082, 31110, 2)"),
        (Position::new(33_082, 31_109, 2), "is(33078, 31080, 13)"),
    ];
    step(&game, "go(33078, 31080, 13)");
    for _ in 0..2 {
        for (lever, there) in lifts {
            game.pull(lever);
            step(&game, &format!("local _ = '{lever}' {there}"));
        }
    }
    let door = Position::new(33_093, 31_111, 12);
    step(&game, "go(33093, 31110, 12)");
    game.pull(door);
    step(&game, "is(33093, 31112, 12)");
    game.pull(door);
    step(&game, "is(33093, 31110, 12)");

    // The victims of the ministry count for who was sent, and for the party.
    step(
        &game,
        "q('Questline', 23) q('Mission06', 0) go(33082, 31222, 7)",
    );
    for count in 1..=5 {
        step(&game, "world.monster('Lizard Magistratus', me:position())");
        game.hit("Lizard Magistratus", 200, "COMBAT_HOLYDAMAGE");
        step(&game, &format!("told({}, 'Mission06')", count.min(4)));
    }
    step(
        &game,
        "q('Questline', 24) q('Mission07', 0) go(33082, 31222, 7)",
    );
    for count in 1..=7 {
        step(&game, "world.monster('Lizard Noble', me:position())");
        game.hit("Lizard Noble", 200, "COMBAT_HOLYDAMAGE");
        step(&game, &format!("told({}, 'Mission07')", count.min(6)));
    }
    let wardrobe = Position::new(33_073, 31_173, 8);
    step(&game, "q('Mission12', 0) q('Questline', 33)");
    game.stand_beside(wardrobe);
    game.pull(wardrobe);
    step(&game, "told(0, 'Mission12') q('Questline', 34)");
    game.pull(wardrobe);
    step(
        &game,
        "told(1, 'Mission12') assert(me:has_outfit('Wayfarer', 0))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_keeper_and_his_plants() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    stand(&mut game, 60);
    step(&game, "q('Questline', 7) assert(me:hand(11364, 1))");
    let plant = Position::new(33_168, 31_073, 11);
    let kind = *game.types_at(plant).last().unwrap();
    game.stand_beside(plant);
    for dose in 1..=6 {
        game.use_with(11_364, plant, kind);
        step(
            &game,
            &format!(
                "assert(#world.creatures_named('The Keeper') == {}) assert(me:carries(11364) == {})",
                dose / 6,
                1 - dose / 6
            ),
        );
    }
    // The bright field burns him once and fades.
    step(&game, "local keeper = world.creatures_named('The Keeper')[1] me:set_data('before', keeper:health())
        local field for x = 33156, 33188 do for y = 31056, 31089 do if not field and has(11378, x, y, 11) and world.tile(at(x, y, 11)):is_free() then field = at(x, y, 11) end end end
        keeper:teleport(field) assert(world.tile(field):item(11379) and not world.tile(field):item(11378))");
    game.live(100);
    step(
        &game,
        "local lost = me:data('before') - world.creatures_named('The Keeper')[1]:health() assert(lost >= 7000 and lost <= 8100, lost)",
    );
    let there = place_of(&game, "The Keeper");
    game.stand_beside(there);
    let there = place_of(&game, "The Keeper");
    game.hit("The Keeper", 300, "COMBAT_HOLYDAMAGE");
    game.stand_beside(there);
    game.use_at(there, 11_360, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(me:carries(11367) == 1, me:carries(11367) .. ' at ' .. q('Questline') .. tostring(me:give({ { 11367, 1 } }))) told(8, 'Questline') told(2, 'Mission03')",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_four_parts_of_the_emperor() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    stand(&mut game, 60);
    step(
        &game,
        "q('Questline', 30) q('BossStatus', 1) q('TeleportAccess.Wote10', 0) assert(me:hand(11362, 1))",
    );
    let rooms = [
        (
            "Fury of the Emperor",
            (33_052, 31_083),
            (33_048, 31_085),
            "is(33041, 31086, 15)",
        ),
        (
            "Wrath of the Emperor",
            (33_098, 31_083),
            (33_094, 31_087),
            "is(33091, 31083, 15)",
        ),
        (
            "Scorn of the Emperor",
            (33_101, 31_118),
            (33_095, 31_110),
            "is(33094, 31118, 15)",
        ),
        (
            "Spite of the Emperor",
            (33_059, 31_122),
            (33_048, 31_111),
            "is(33038, 31119, 15)",
        ),
    ];
    for (number, (boss, portal, crystal, inside)) in rooms.into_iter().enumerate() {
        let status = number + 1;
        let enter = format!("go({}, {}, 14)", portal.0, portal.1);
        let next = rooms.get((number + 1) % 4).unwrap().1;
        step(
            &game,
            &format!(
                "q('TeleportAccess.Wote10', 0) go(33070, 31100, 14) is(33070, 31100, 14) go({}, {}, 14) is(33070, 31100, 14) {enter} {inside}",
                next.0, next.1
            ),
        );
        let crystal = Position::new(crystal.0, crystal.1, 15);
        game.stand_beside(crystal);
        game.use_with(11_362, crystal, 11_427);
        step(&game, &format!("only('{boss}') assert(has(10797, {0}, {1}, 15)) team[2]:set_quest(W .. 'BossStatus', {status}) team[2]:set_quest(W .. 'TeleportAccess.Wote10', 0)
            team[2]:teleport(at(33070, 31101, 14)) team[2]:teleport(at({2}, {3}, 14)) is(33070, 31101, 14, team[2])", crystal.x, crystal.y, portal.0, portal.1));
        game.live(100);
        game.hit(boss, 300, "COMBAT_HOLYDAMAGE");
        game.live(500);
        step(
            &game,
            &format!(
                "none('{boss}') assert(has(11427, {}, {}, 15))",
                crystal.x, crystal.y
            ),
        );
        let there = remains(&game, 11_361, crystal);
        game.stand_beside(there);
        game.use_with(11_362, there, 11_361);
        step(
            &game,
            &format!(
                "told({}, 'BossStatus') told({}, 'Mission10')",
                status + 1,
                status + 2
            ),
        );
    }
    // All four portals now lead to who waits below. Later they are open to help others.
    step(
        &game,
        "go(33070, 31100, 14) go(33098, 31083, 14) is(33072, 31151, 15) q('TeleportAccess.Wote10', 1) go(33070, 31100, 14) go(33098, 31083, 14) is(33091, 31083, 15)",
    );
    // Who runs away finds the crystal whole.
    let crystal = Position::new(33_094, 31_087, 15);
    game.stand_beside(crystal);
    game.use_with(11_362, crystal, 11_427);
    step(&game, "only('Wrath of the Emperor') go(33070, 31100, 14)");
    game.live(500);
    step(
        &game,
        "none('Wrath of the Emperor') assert(has(11427, 33094, 31087, 15))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn wrath_snake_god_in_four_forms() {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    stand(&mut game, 60);
    step(
        &game,
        "q('Questline', 31) assert(me:hand(11362, 1)) team[2]:teleport(at(33359, 31408, 9)) team[3]:teleport(at(33360, 31397, 9))",
    );
    let lever = Position::new(33_361, 31_410, 9);
    game.stand_beside(lever);
    game.pull(lever);
    step(
        &game,
        "for index = 1, 2 do assert(team[index]:position():distance(at(33359, 31406, 10)) <= 2, tostring(team[index]:position())) end is(33360, 31397, 9, team[3]) assert(#world.creatures_named('Plaguethrower') >= 4)",
    );
    let mut there = game.position();
    for (form, later) in [
        ("Snake God Essence", "Snake Thing"),
        ("Snake Thing", "Lizard Abomination"),
        ("Lizard Abomination", "Mutated Zalamon"),
        ("Mutated Zalamon", "Snake God Essence"),
    ] {
        step(&game, &format!("only('{form}') none('{later}')"));
        there = place_of(&game, form);
        game.hit(form, 300, "COMBAT_DEATHDAMAGE");
        game.live(500);
    }
    step(
        &game,
        "none('Mutated Zalamon') assert(me:position().z == 10)",
    );
    game.stand_beside(there);
    game.use_with(11_362, there, 11_429);
    step(&game, "told(32, 'Questline') told(2, 'Mission11') team[2]:teleport(at(33365, 31414, 10)) team[2]:set_quest(W .. 'TeleportAccess.AwarnessEmperor', 1)
        team[2]:teleport(at(33365, 31415, 10)) is(33071, 31152, 15, team[2]) go(33360, 31397, 9)");
    // Again, and nobody stays.
    game.stand_beside(lever);
    game.pull(lever);
    step(&game, "only('Snake God Essence') go(33360, 31397, 9)");
    game.live(500);
    step(&game, "none('Snake God Essence')");
    quiet(&complaints);
}
