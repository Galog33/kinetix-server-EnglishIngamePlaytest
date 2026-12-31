// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The ways of the world: the list of passages, shrines, wagons, elevators,
//! levers, Dawnport and the Mummy's Curse.

use super::*;
use kinetix_core::Direction;

const HELPERS: &str =
    "local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function there(kind, x, y, z) assert(world.tile(at(x, y, z)):item(kind), 'no ' .. kind) end
    local function gone(kind, x, y, z) assert(not world.tile(at(x, y, z)):item(kind), kind .. ' is there') end
    -- One step from a tile to the next.
    local function walk(x1, y1, z1, x2, y2, z2) me:teleport(at(x1, y1, z1)) me:teleport(at(x2, y2, z2)) end
    local function lucky() math.random = function(one, two) if not one then return 0 end return two and one or 1 end end
    local function unlucky() math.random = function(one, two) if not one then return 0.999 end return two or one end end ";

const LEVER: u16 = 2_772;
const PULLED: u16 = 2_773;

fn at(x: u16, y: u16, z: u8) -> Position {
    Position::new(x, y, z)
}

fn begin() -> Game {
    let game = start_with_no_quests();
    let mut world = game.world.borrow_mut();
    let player = world.creature_mut(game.player).unwrap();
    let player = player.player_mut().unwrap();
    player.capacity = 10_000_000;
    player.town = 8; // Thais
    drop(world);
    game.step(
        "for slot = 1, 10 do local item = me:worn(slot) if item then item:remove(item:count()) end end me:hand(2854)",
    );
    game
}

impl Game {
    fn step(&self, source: &str) {
        self.fight(&format!("{HELPERS}{source}"));
    }

    fn touch(&mut self, x: u16, y: u16, z: u8, item: u16) {
        self.use_at(at(x, y, z), item, UseOn::Itself { window: 1 });
        self.live(300);
    }

    fn is_at(&self, x: u16, y: u16, z: u8) {
        assert_eq!(self.position(), at(x, y, z));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn every_passage_of_the_list_leads_where_it_says() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Each place is there, leads to a floor, and nowhere that leads on.
    game.step(
        "string.passages = system('passages/passages').passages
        string.places, string.wrong = {}, {}
        local function wrong(number, text) table.insert(string.wrong, number .. ': ' .. text) end
        local steps = {}
        for number, one in ipairs(string.passages) do
            for _, spot in ipairs(type(one.at[1]) == 'table' and one.at or { one.at }) do
                local tile = world.tile(at(unpack(spot)))
                local key = table.concat(spot, ',')
                if not tile or #tile:types() == 0 then wrong(number, 'nothing at ' .. key) end
                if steps[key] then wrong(number, 'twice at ' .. key) end
                steps[key] = not one.use and one.to and 1 or 2
                table.insert(string.places, { number = number, one = one, at = spot })
            end
        end
        for number, one in ipairs(string.passages) do
            for _, name in ipairs({ 'to', 'back' }) do
                local spot = one[name]
                if spot then
                    local tile = world.tile(at(unpack(spot)))
                    if not tile or not tile:is_free() then wrong(number, name .. ' is no floor ' .. table.concat(tile and tile:types() or {}, ' ') .. (function() local free = '' for x = -2, 2 do for y = -2, 2 do local near = world.tile(at(spot[1] + x, spot[2] + y, spot[3])) if near and near:is_free() then free = free .. ' ' .. x .. ',' .. y end end end return free end)()) end
                    if steps[table.concat(spot, ',')] == 1 then wrong(number, name .. ' leads on') end
                end
            end
        end
        assert(#string.wrong == 0, table.concat(string.wrong, ' | '))
        for _, one in ipairs(string.passages) do if one.quest then me:set_quest(one.quest, one.least or 1) end end",
    );
    let places = game.number("#string.places");
    assert!(places > 178, "{places} places");
    for index in 1..=places {
        let one = format!(
            "local it = string.places[{index}] local one, spot = it.one, at(unpack(it.at)) "
        );
        if game.number(&format!("string.places[{index}].one.use and 1 or 0")) == 1 {
            // Something that is used, from beside it.
            let part =
                |game: &Game, part: u8| game.number(&format!("string.places[{index}].at[{part}]"));
            let spot = at(
                part(&game, 1).try_into().unwrap(),
                part(&game, 2).try_into().unwrap(),
                part(&game, 3).try_into().unwrap(),
            );
            let Some(beside) = game.free_beside(spot) else {
                game.step(&format!(
                    "{one} table.insert(string.wrong, it.number .. ': nowhere to stand')"
                ));
                continue;
            };
            game.place(beside);
            let top = *game.types_at(spot).last().unwrap();
            game.use_at(spot, top, UseOn::Itself { window: 1 });
            game.live(300);
        } else {
            game.step(&format!(
                "{one} me:teleport(at(32369, 32300, 7)) me:teleport(spot)"
            ));
        }
        game.step(&format!(
            "{one} local to = one.to and at(unpack(one.to)) or one.town and world.town(one.town).temple
            if to and me:position() ~= to then
                table.insert(string.wrong, it.number .. ' from ' .. tostring(spot) .. ': ' .. tostring(me:position()))
            end
            if one.town and one.citizen and me:town() ~= one.town then table.insert(string.wrong, it.number .. ': no citizen') end
            me:set_town(8)"
        ));
    }
    game.step("assert(#string.wrong == 0, table.concat(string.wrong, ' | '))");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_passage_keeps_out_who_may_not_pass() {
    let mut game = begin();
    // The barbarians' roof, the sorcerers' guild and the turtles.
    game.step(
        "walk(32207, 31135, 7, 32208, 31134, 7) is(32210, 31134, 7)
        me:set_vocation(4) walk(32301, 32267, 7, 32300, 32267, 7) is(32308, 32267, 7)
        me:set_vocation(5) walk(32301, 32267, 7, 32300, 32267, 7) is(32300, 32267, 7)
        walk(32092, 32177, 6, 32092, 32175, 6) is(32092, 32175, 6)
        walk(32340, 32539, 7, 32340, 32537, 7) is(32340, 32540, 7)
        me:set_quest('U7_8.TheShatteredIsles.AccessToLagunaIsland', 1)
        walk(32340, 32539, 7, 32340, 32537, 7) is(32359, 32901, 7)",
    );
    let told = game.told().join(" / ");
    for text in ["Talk to the Jarl about it.", "permission of Marina"] {
        assert!(told.contains(text), "{told}");
    }
    // By level: one goes in, and whoever is weaker may still come out.
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().level = 249;
    }
    game.step("walk(32600, 31868, 9, 32600, 31866, 9) is(32600, 31868, 9)");
    was_told(&game, "You need level 250 to enter.");
    game.step("walk(32600, 31862, 9, 32600, 31864, 9) is(32600, 31867, 9)");
    // Something thrown on a passage is used as anywhere else.
    let beside = game.free_beside(at(33_187, 31_205, 6)).unwrap();
    game.place(beside);
    game.lay(3_031, 1, at(33187, 31205, 6));
    game.touch(33_187, 31_205, 6, 3_031);
    assert_eq!(game.position(), beside);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_shrine_lets_back_to_the_city_one_came_from() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.step(
        "local gates = {
            { 32356, 31780, 9 }, { 32364, 31780, 9 }, { 32356, 31783, 9 }, { 32364, 31783, 9 },
            { 32358, 32242, 6 }, { 33592, 31896, 4 }, { 32784, 31243, 5 }, { 33264, 31837, 9 },
        }
        for _, gate in ipairs(gates) do
            me:teleport(at(32369, 32300, 7)) me:teleport(at(unpack(gate)))
            assert(me:position() ~= at(32369, 32300, 7) and me:position() ~= at(unpack(gate)), gate[1] .. ' leads nowhere')
        end
        is(32192, 31419, 2)
        walk(32193, 31419, 2, 32191, 31419, 2) is(33266, 31835, 9)
        me:set_data('elemental_shrines.city', nil)
        walk(33060, 32715, 5, 33059, 32717, 5) is(32369, 32241, 7)
        for _, one in ipairs({ 32191, 32197 }) do assert(world.tile(at(one, 31419, 2))) end",
    );
    quiet(&complaints);
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().level = 29;
    }
    game.step("walk(32357, 31781, 9, 32356, 31780, 9) is(32357, 31781, 9)");
    was_told(&game, "Only Premium players of level 30 or higher");
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        let player = player.player_mut().unwrap();
        (player.level, player.premium_until) = (30, 0);
    }
    game.step("walk(32357, 31781, 9, 32356, 31780, 9) is(32357, 31781, 9)");
}

#[test]
#[ignore = "needs the content and the map"]
fn who_loses_the_premium_wakes_up_in_a_temple_once() {
    let game = begin();
    let come_in = |premium_until, town: Option<&str>| {
        {
            let mut world = game.world.borrow_mut();
            let player = world.creature_mut(game.player).unwrap();
            player.player_mut().unwrap().premium_until = premium_until;
        }
        if let Some(town) = town {
            game.step(&format!("me:set_town('{town}')"));
        }
        game.step("me:teleport(at(32369, 32300, 7))");
        assert!(game.engine.login(game.player, game.now));
        game.engine.settle(game.now);
    };
    let stays = "is(32369, 32300, 7)";
    let temple = |town: &str| format!("assert(me:position() == world.town('{town}').temple)");
    come_in(u32::MAX, Some("Carlin"));
    game.step(stays);
    come_in(0, None);
    game.step(&temple("Carlin"));
    come_in(0, None);
    game.step(stays);
    // One of the towns for premium is left for Thais.
    come_in(u32::MAX, Some("Edron"));
    game.step(stays);
    come_in(0, None);
    game.step(&temple("Thais"));
    come_in(0, None);
    game.step(stays);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_votes_choose_the_dungeon_of_rathleton() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.step("walk(33668, 31887, 5, 33669, 31887, 5) is(33668, 31887, 5)");
    was_told(&game, "at least 50 votes");
    game.step(
        "me:set_data('quests.rathleton', { cast = 50, rank = 0, chosen = {} })
        for won, to in pairs({ ['minotaurs'] = { 31254, 32604, 9 }, ['golems'] = { 31061, 32605, 9 }, ['wrath of evil'] = { 33459, 31715, 9 } }) do
            world.set_data('rathleton.won', { dungeon = won })
            walk(33668, 31887, 5, 33669, 31887, 5) is(unpack(to))
            walk(to[1], to[2], to[3], to[1] + 1, to[2], to[3]) is(33668, 31887, 5)
        end",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_wagons_ask_for_a_ticket_and_the_lost_cavern_does_not() {
    let mut game = begin();
    let wagon = at(32_618, 31_944, 7);
    let kind = *game.types_at(wagon).last().unwrap();
    let beside = game.free_beside(wagon).unwrap();
    game.place(beside);
    game.use_at(wagon, kind, UseOn::Itself { window: 1 });
    assert_eq!(game.position(), beside);
    game.step("me:set_storage(30009, time() + 60)");
    game.live(1_000);
    game.use_at(wagon, kind, UseOn::Itself { window: 1 });
    game.is_at(32_618, 31_899, 9);
    let wagon = at(32_559, 31_851, 7);
    let kind = *game.types_at(wagon).last().unwrap();
    game.step("me:set_storage(30009, 0)");
    game.place(game.free_beside(wagon).unwrap());
    game.live(1_000);
    game.use_at(wagon, kind, UseOn::Itself { window: 1 });
    game.is_at(32_527, 31_842, 9);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_elevators_take_whoever_stands_in_them() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Kazordoon: someone stands before the lever and another pulls it.
    game.step(
        "me:teleport(at(32637, 31882, 7)) team[2]:teleport(at(32636, 31881, 7)) assert(team[2]:position() == at(32636, 31881, 7))",
    );
    let lever = |game: &Game, spot: Position| {
        let there = game.types_at(spot);
        *there
            .iter()
            .find(|&&it| it == LEVER || it == PULLED)
            .unwrap()
    };
    let kind = lever(&game, at(32_637, 31_881, 7));
    game.touch(32_637, 31_881, 7, kind);
    game.step("assert(team[2]:position() == at(32636, 31881, 2), tostring(team[2]:position()))");
    // Venore, twice: the winch, both floors, and what is seen of the shaft.
    for _ in 0..2 {
        let up = game.types_at(at(33_051, 32_099, 6));
        game.step("me:teleport(at(33051, 32098, 7))");
        if up.contains(&17_938) {
            game.touch(33_052, 32_099, 7, 17_944);
        }
        game.step("there(17938, 33051, 32099, 7) there(17942, 33051, 32099, 6) there(17943, 33051, 32099, 7)");
        game.live(1_000);
        game.touch(33_052, 32_099, 7, 17_944);
        game.step("me:teleport(at(33051, 32099, 7)) team[2]:teleport(at(33051, 32098, 6))");
        game.live(1_000);
        game.touch(33_052, 32_099, 7, 17_944);
        game.is_at(33_051, 32_099, 6);
        game.step("there(17938, 33051, 32099, 6) there(17939, 33051, 32099, 6) gone(17942, 33051, 32099, 6) gone(17938, 33051, 32099, 7)");
        game.live(1_000);
        game.touch(33_052, 32_099, 6, 17_940);
        game.is_at(33_051, 32_099, 7);
    }
    was_told(&game, "Step inside the elevator to use it.");
    // Rathleton.
    game.step("me:teleport(at(33638, 31904, 6))");
    if !game.types_at(at(33_638, 31_903, 6)).contains(&21_061) {
        game.touch(33_639, 31_903, 6, 21_058);
        game.live(1_000);
    }
    game.step("there(21061, 33638, 31903, 6) there(21053, 33638, 31903, 5) me:teleport(at(33638, 31903, 6))");
    game.touch(33_639, 31_903, 6, 21_058);
    game.is_at(33_638, 31_903, 5);
    game.step(
        "there(21061, 33638, 31903, 5) there(21057, 33638, 31903, 5) there(21053, 33638, 31903, 6)",
    );
    game.live(1_000);
    game.touch(33_639, 31_903, 5, 21_051);
    game.is_at(33_638, 31_903, 6);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn levers_open_their_way_and_close_it() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Kazordoon: the great stone, and the trap door that lets things fall.
    game.place(at(32_605, 31_907, 3));
    game.touch(32_604, 31_908, 3, LEVER);
    game.step("gone(1787, 32604, 31904, 3) gone(1790, 32605, 31905, 3) team[2]:teleport(at(32604, 31905, 3))");
    game.live(1_000);
    game.touch(32_604, 31_908, 3, PULLED);
    game.step("there(1787, 32604, 31904, 3) there(1789, 32604, 31905, 3) assert(team[2]:position():distance(at(32604, 31906, 3)) <= 1)");
    game.step("team[2]:teleport(at(32605, 31902, 4)) me:teleport(at(32604, 31902, 4))");
    game.touch(32_603, 31_901, 4, LEVER);
    game.step("there(369, 32605, 31902, 4) assert(team[2]:position().z == 5, tostring(team[2]:position()))");
    game.live(1_000);
    game.touch(32_603, 31_901, 4, PULLED);
    game.step("there(416, 32605, 31902, 4)");
    // Rookgaard: the bridge from both sides.
    game.place(at(32_098, 32_205, 8));
    game.touch(32_098, 32_204, 8, LEVER);
    game.step("for x = 32099, 32101 do there(5770, x, 32205, 8) end gone(4634, 32099, 32205, 8) there(2773, 32104, 32204, 8) me:teleport(at(32103, 32205, 8)) team[2]:teleport(at(32100, 32205, 8))");
    game.live(1_000);
    game.touch(32_104, 32_204, 8, PULLED);
    game.step("there(352, 32099, 32205, 8) there(4634, 32099, 32205, 8) there(4611, 32100, 32205, 8) there(4636, 32101, 32205, 8) there(2772, 32098, 32204, 8) assert(team[2]:position() == at(32102, 32205, 8))");
    // The bear room and the katana.
    game.place(at(32_148, 32_106, 11));
    game.touch(32_148, 32_105, 11, LEVER);
    game.step("gone(1791, 32145, 32101, 11)");
    game.live(1_000);
    game.touch(32_148, 32_105, 11, PULLED);
    game.step("there(1791, 32145, 32101, 11) me:teleport(at(32178, 32148, 11))");
    game.touch(32_177, 32_148, 11, 5_107);
    game.step("there(5107, 32177, 32148, 11)");
    let beside = game.free_beside(at(32_182, 32_145, 11)).unwrap();
    game.place(beside);
    game.live(1_000);
    game.touch(32_182, 32_145, 11, LEVER);
    game.step("there(5108, 32177, 32148, 11) me:teleport(at(32178, 32148, 11))");
    game.live(1_000);
    game.touch(32_177, 32_148, 11, 5_108);
    game.step("there(5107, 32177, 32148, 11) there(2772, 32182, 32145, 11)");
    // The Dark Cathedral: all six, and each goes back.
    game.step(
        "me:teleport(at(32615, 32483, 9)) me:teleport(at(32615, 32484, 9)) is(32615, 32483, 9)",
    );
    for lever in [
        at(32_645, 32_465, 9),
        at(32_647, 32_483, 9),
        at(32_619, 32_523, 9),
        at(32_610, 32_523, 9),
        at(32_583, 32_482, 9),
        at(32_584, 32_465, 9),
    ] {
        game.place(game.free_beside(lever).unwrap());
        game.live(1_000);
        game.use_at(lever, LEVER, UseOn::Itself { window: 1 });
        assert!(game.types_at(lever).contains(&PULLED), "{lever}");
    }
    game.step("walk(32615, 32483, 9, 32615, 32484, 9) is(32615, 32485, 10) me:teleport(at(32615, 32484, 10)) is(32615, 32482, 9)");
    game.pass(601);
    game.step("there(2772, 32645, 32465, 9) there(2772, 32584, 32465, 9) walk(32615, 32483, 9, 32615, 32484, 9) is(32615, 32483, 9)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_places_that_ask_for_something() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.step(
        // The Magician Quarter: soil on the way in, nothing on the way out.
        "walk(32908, 31077, 7, 32908, 31078, 7) is(32908, 31081, 7)
        walk(32908, 31081, 7, 32908, 31082, 7) is(32906, 31080, 7)
        me:hand(940, 2)
        walk(32908, 31081, 7, 32908, 31082, 7) is(32908, 31085, 7) assert(me:carries(940) == 1)
        walk(32908, 31084, 7, 32908, 31083, 7) is(32906, 31080, 7)
        walk(32908, 31080, 7, 32908, 31079, 7) is(32908, 31076, 7) assert(me:carries(940) == 0)
        walk(32857, 31054, 9, 32856, 31056, 9) is(32856, 31054, 9)
        world.create(945, 1, at(32859, 31056, 9))
        walk(32857, 31054, 9, 32856, 31056, 9) is(32860, 31061, 9) gone(945, 32859, 31056, 9)
        -- Nobody gets on the chest of a quest, and on any other one does.
        local list = system('quest-chests/chests').chests
        local tried = 0
        for _, chest in ipairs(list) do
            local spot = at(unpack(chest.at))
            local tile = world.tile(spot)
            if tile and (tile:item(2472) or tile:item(2480) or tile:item(2469)) and tile:is_free() then
                tried = tried + 1
                me:teleport(at(32369, 32300, 7)) me:teleport(spot) is(32369, 32300, 7)
            end
        end
        assert(tried > 20, tried .. ' chests')
        walk(32063, 31898, 5, 32063, 31899, 5) is(32063, 31898, 5)
        world.create(2472, 1, at(32370, 32300, 7)) walk(32369, 32300, 7, 32370, 32300, 7) is(32370, 32300, 7)
        world.tile(at(32370, 32300, 7)):item(2472):remove()
        -- The portal of the magistrate, and the dive.
        me:set_data('quests.rathleton', { cast = 50, rank = 0, chosen = {} })
        walk(33668, 31887, 5, 33669, 31887, 5) assert(me:position() ~= at(33668, 31887, 5) and me:position() ~= at(33669, 31887, 5))
        walk(33544, 31861, 7, 33545, 31859, 7) is(33544, 31861, 7)
        assert(me:give(5460)) assert(me:worn(1))
        walk(33544, 31861, 7, 33545, 31859, 7) is(33552, 31775, 13)
        -- The gate of the monks.
        me:set_vocation(1) walk(33603, 31461, 6, 33603, 31459, 6) is(33603, 31461, 6)
        me:set_vocation(9) walk(33603, 31461, 6, 33603, 31459, 6) is(33603, 31459, 6)
        -- Plates hold something open.
        for _, plate in ipairs({ { 32770, 32282, 10, 389, 32771, 32297, 10 }, { 32810, 31595, 5, 1270, 32796, 31594, 5 }, { 32794, 31595, 5, 1270, 32796, 31576, 5 } }) do
            local x, y, z, kind, tx, ty, tz = unpack(plate)
            there(kind, tx, ty, tz)
            me:teleport(at(x, y, z)) gone(kind, tx, ty, tz)
            me:teleport(at(32369, 32300, 7)) there(kind, tx, ty, tz)
        end",
    );
    // The altar that sends what is laid on it.
    game.place(game.free_beside(at(33_148, 32_864, 7)).unwrap());
    game.throw_down(3_031, at(33_148, 32_864, 7));
    game.step("there(3031, 33147, 32864, 7) gone(3031, 33148, 32864, 7)");
    // The secret wall.
    game.place(at(33_038, 32_914, 9));
    let kind = *game.types_at(at(33_038, 32_915, 9)).last().unwrap();
    game.touch(33_038, 32_915, 9, kind);
    game.is_at(33_038, 32_916, 9);
    game.live(1_000);
    game.touch(33_038, 32_915, 9, kind);
    game.is_at(33_038, 32_914, 9);
    // The guild: out through the island and back.
    game.place(at(32_199, 32_310, 7));
    game.touch(32_199, 32_311, 7, 17_318);
    game.is_at(32_292, 32_293, 7);
    game.live(1_000);
    game.step("me:teleport(at(32293, 32293, 7))");
    game.touch(32_294, 32_293, 7, 17_319);
    game.is_at(32_199, 32_309, 7);
    game.step("me:teleport(at(32293, 32293, 7))");
    game.live(1_000);
    game.touch(32_294, 32_293, 7, 17_319);
    game.is_at(32_297, 32_293, 7);
    game.step(
        "me:set_quest('U9_80.AdventurersGuild.Stone', 6) me:teleport(at(32209, 32292, 6))
        assert(me:position() == world.town(6).temple, tostring(me:position()))
        me:teleport(at(32210, 32292, 6)) assert(me:position() == world.town(8).temple)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_vocation_is_tried_out_on_dawnport() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().level = 7;
        world.set_vocation(game.player, 0);
    }
    game.step(
        "local function has(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
        me:set_town(2)
        walk(32063, 31898, 5, 32063, 31900, 5)
        assert(me:vocation() == 1) has(21348, 1) has(21400, 1) has(268, 10) has(3355, 1) has(3577, 1)
        assert(me:worn(5) or me:worn(6)) assert(me:outfit().lookHead == 95)
        -- The same one does nothing, and coming back from behind neither.
        me:take(268, 10) walk(32063, 31898, 5, 32063, 31900, 5) has(268, 0)
        walk(32052, 31889, 5, 32055, 31889, 5) assert(me:vocation() == 1)
        walk(32057, 31889, 5, 32055, 31889, 5) assert(me:vocation() == 3) has(21348, 0) has(3350, 1) assert(me:worn(5):type() == 35562) has(21470, 100) has(268, 5)
        walk(32072, 31889, 5, 32074, 31889, 5) assert(me:vocation() == 4) has(3350, 0) assert(not me:find(35562)) has(3267, 1) has(3412, 1)
        walk(32063, 31883, 5, 32063, 31881, 5) assert(me:vocation() == 2) has(21350, 1)
        walk(32061, 31892, 5, 32060, 31894, 5) assert(me:vocation() == 9) has(50166, 1)
        -- The gifts were for the first time only.
        me:take(268, me:carries(268)) walk(32063, 31898, 5, 32063, 31900, 5) assert(me:vocation() == 1) has(268, 0)
        me:afflict('poison', 5, { 1, 1, 1 }) assert(me:is_ill('poison'))
        me:teleport(at(32064, 31901, 5)) assert(not me:is_ill('poison'))",
    );
    let told = game.told().join(" / ");
    for text in [
        "the Guild has kitted you out",
        "you received a few extra items",
        "You are cured.",
    ] {
        assert!(told.contains(text), "{text}: {told}");
    }
    // The doors open for the vocation that was chosen, and leave the gear out.
    game.place(at(32_055, 31_886, 6));
    game.touch(32_055, 31_885, 6, 11_239);
    game.is_at(32_055, 31_886, 6);
    game.step("me:set_storage(52273, 1)");
    game.live(1_000);
    game.touch(32_055, 31_885, 6, 11_239);
    game.is_at(32_054, 31_883, 6);
    game.step(
        "assert(me:carries(21348) == 0 and me:carries(3355) == 0)
        me:teleport(at(32054, 31884, 6)) is(32054, 31883, 6)
        me:teleport(at(32054, 31880, 6)) is(32054, 31880, 6)
        me:set_quest('U10_55.Dawnport.VocationReward', 1)
        walk(32054, 31881, 6, 32054, 31880, 6) is(32054, 31879, 6)
        walk(32064, 31890, 6, 32064, 31889, 6) is(32063, 31891, 6)
        walk(32063, 31883, 5, 32063, 31881, 5) assert(me:vocation() == 1)",
    );
    // The drawbridge.
    game.place(at(32_106, 31_906, 7));
    game.place(game.free_beside(at(32_104, 31_906, 7)).unwrap());
    game.touch(32_104, 31_906, 7, 9_125);
    game.step("there(5769, 32105, 31903, 7) there(5769, 32106, 31904, 7) team[2]:teleport(at(32105, 31904, 7))");
    game.pass(9);
    game.touch(32_104, 31_906, 7, 9_125);
    game.step("there(4598, 32105, 31903, 7) there(4598, 32106, 31904, 7) assert(team[2]:position():distance(at(32107, 31904, 7)) <= 1)");
    game.pass(9);
    game.step("there(9125, 32104, 31906, 7)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_curse_ends_with_the_last_jar() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let jars = [
        at(32_979, 32_737, 12),
        at(32_991, 32_721, 8),
        at(32_940, 32_778, 9),
        at(32_936, 32_752, 11),
        at(32_985, 32_772, 10),
    ];
    game.step("unlucky()");
    game.place(game.free_beside(jars[0]).unwrap());
    game.use_at(jars[0], 12_511, UseOn::Itself { window: 1 });
    game.step("assert(me:wait_left('mummys_curse') > 3590) lucky()");
    game.live(1_000);
    game.use_at(jars[0], 12_511, UseOn::Itself { window: 1 });
    assert!(game.types_at(jars[0]).contains(&12_511));
    game.later(3_601);
    for jar in jars {
        game.step("there(1603, 32941, 32754, 12)");
        game.place(game.free_beside(jar).unwrap());
        game.live(1_000);
        game.use_at(jar, 12_511, UseOn::Itself { window: 1 });
        assert!(game.types_at(jar).contains(&12_506), "{jar}");
    }
    game.step(
        "for x = 32941, 32944 do gone(1603, x, 32754, 12) end
        assert(#world.creatures_named('Horestis') == 1)",
    );
    // Only who broke a jar gets into his crypt, once for each of them.
    game.step(
        "me:teleport(at(32943, 32778, 12)) team[2]:teleport(at(32942, 32778, 12))
        team[2]:teleport(at(32942, 32782, 12)) assert(team[2]:position().y < 32785, tostring(team[2]:position()))
        assert(me:data('mummys_curse.chances') == 5)
        me:teleport(at(32943, 32782, 12)) assert(me:position().y >= 32785, tostring(me:position()))
        assert(me:data('mummys_curse.chances') == 4) assert(#world.creatures_named('Horestis') == 1)
        me:teleport(at(32943, 32784, 12)) assert(me:position().y < 32782, tostring(me:position()))
        assert(me:data('mummys_curse.chances') == 4)
        world.creatures_named('Horestis')[1]:vanish()
        me:set_data('mummys_curse.chances', 1)
        me:teleport(at(32943, 32782, 12)) assert(me:data('mummys_curse.chances') == nil)
        assert(#world.creatures_named('Horestis') == 1)",
    );
    // Ten minutes later whoever is still there is out, and has no other try.
    game.step("world.creatures_named('Horestis')[1]:vanish()");
    game.live(601_000);
    game.step(
        "assert(me:position().y < 32785, tostring(me:position()))
        me:teleport(at(32943, 32782, 12)) assert(me:position().y < 32785)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_golden_key_wants_five_and_stays_whole_without_them() {
    let mut game = begin();
    let lock = at(33_606, 32_362, 11);
    game.step(
        "me:hand(20273) for index = 1, 4 do team[index]:teleport(at(33606 + index, 32362, 11)) end",
    );
    game.use_with(20_273, lock, 20_307);
    game.step("assert(me:carries(20273) == 1) is(33607, 32362, 11) assert(team[2]:position() == at(33608, 32362, 11)) team[5]:teleport(at(33611, 32362, 11))");
    was_told(&game, "You need 5 qualified players");
    game.use_with(20_273, lock, 20_307);
    game.step(
        "assert(me:carries(20273) == 0) for index, one in ipairs(team) do assert(one:position() == at(33525 + index, 32341, 12)) end
        assert(#world.creatures_named('Prince Drazzak') == 1) assert(me:boss_wait_left('Prince Drazzak') == 0)",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn the_bulltaurs_and_the_walking_plant_are_reached_and_left() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    let level = |level| {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().level = level;
    };
    level(249);
    game.step(
        "walk(32800, 32366, 8, 32799, 32365, 8) assert(me:position() ~= at(32874, 32377, 8))",
    );
    level(250);
    game.step(
        "walk(32800, 32366, 8, 32799, 32365, 8) is(32874, 32377, 8) me:teleport(at(32875, 32376, 8)) is(32800, 32366, 8)",
    );
    // Out of the mouth, over the floors and back to the sea.
    game.step(
        "for _, way in ipairs({
            { 33832, 32021, 7, 33175, 31764, 6 }, { 33810, 31986, 7, 33830, 31986, 8 },
            { 33832, 31986, 8, 33811, 31988, 7 }, { 33812, 32013, 8, 33812, 32010, 9 },
            { 33812, 32012, 9, 33812, 32011, 8 },
        }) do
            there(22761, way[1], way[2], way[3])
            me:teleport(at(way[1], way[2], way[3]))
            is(way[4], way[5], way[6])
            assert(world.tile(me:position()):items()[1], 'no floor')
        end
        me:teleport(at(33815, 31997, 7)) is(33818, 31998, 7)
        me:teleport(at(33817, 31998, 7)) is(33814, 31997, 7)",
    );
    quiet(&complaints);
}

/// Walks a step, as a key does, and gives where that led to.
fn step_from(game: &mut Game, from: Position, way: Direction) -> Position {
    game.step(&format!(
        "me:teleport(at({}, {}, {}))",
        from.x, from.y, from.z
    ));
    game.live(3_000);
    let now = game.now;
    game.world.borrow_mut().follow_path(game.player, [way], now);
    game.engine.settle(now);
    game.live(1_000);
    game.position()
}

#[test]
#[ignore = "needs the content and the map"]
fn scripts_come_before_the_teleports_of_the_map() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.world.borrow_mut().add_speed(game.player, 400);
    // The flame of the map leads into the Last Sanctum by itself.
    let before = at(33_405, 32_019, 9);
    game.step("me:set_quest('U10_80.GrimvaleQuest.SanctumAccess', 0)");
    assert_eq!(step_from(&mut game, before, Direction::South), before);
    game.step("me:set_quest('U10_80.GrimvaleQuest.SanctumAccess', 1)");
    let inside = step_from(&mut game, before, Direction::South);
    assert_eq!(inside, at(33_399, 32_026, 9));
    // Whom the script leaves there is taken on by the stairs.
    let (beside, landing) = (at(32_377, 32_243, 7), at(32_375, 32_243, 6));
    game.step(
        "on.step_in({ position = at(32376, 32243, 7), run = function(step) step.creature:set_quest('U10_80.GrimvaleQuest.SanctumAccess', 7) end })",
    );
    assert_eq!(step_from(&mut game, beside, Direction::West), landing);
    game.step(
        "assert(me:quest('U10_80.GrimvaleQuest.SanctumAccess') == 7, 'the script was not heard')",
    );
    assert_eq!(complaints.take(), "");
}
