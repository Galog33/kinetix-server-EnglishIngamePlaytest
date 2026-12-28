// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Make Believe, on the map of its own rooms: the portals, the Elite Fanatics
//! and the fights of Mimar Haffar, Maior Domus and Phosphorus.

use super::*;

const HALL: Position = Position::new(34_328, 32_327, 4);

const HELPERS: &str = "
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function all(name) local list = {} for _, one in ipairs(world.creatures_named(name)) do if one:is_monster() and one:exists() and one:health() > 0 then list[#list + 1] = one end end return list end
    local function there(name, amount) assert(#all(name) == amount, #all(name) .. ' of ' .. name) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function finish(one) one:hurt(one:health()) end
    local function hit(one, by, damage) one:wound({ element = 'holy', from = damage or 1000, by = by or me }) end
    local function pull(boss, level)
        local room = world.boss_room_of(boss)
        for index, one in ipairs(team) do one:teleport(room.places[index]) end
        assert(room:pull(me, level))
        assert(room.fight, 'no fight')
    end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn begin() -> Game {
    let mut game = start_on("custom/make-believe.otbm", HALL);
    // What everyone is given comes little by little, and some who come with the
    // time of day have no place on this map.
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:when('dying', function() return false end) end",
    );
    game
}

/// Half a second at a time, as the fights go, and everyone well before each.
fn go_on(game: &mut Game, seconds: u32) {
    for _ in 0..seconds * 2 {
        step(
            game,
            "for _, one in ipairs(team) do one:set_health(one:max_health()) end",
        );
        game.wait(500);
        game.engine.settle(game.now);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_portals() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(34323, 32323, 4) is(34328, 32363, 10)
        go(34328, 32331, 4) go(34328, 32323, 4)",
    );
    let told = game.told();
    let refused = "You have to defeat Mimar Haffar first.";
    assert!(told.iter().any(|it| it == refused), "{told:?}");
    step(
        &game,
        "is(34328, 32327, 4)
        me:open_difficulty('Mimar Haffar', 0) go(34328, 32323, 4) is(34328, 32327, 4)
        me:open_difficulty('Mimar Haffar', 1) go(34328, 32323, 4) is(34330, 32393, 4)
        go(34333, 32323, 4) is(34328, 32327, 4)
        me:open_difficulty('Maior Domus', 3) go(34333, 32323, 4) is(34328, 32456, 4)
        me:set_data('make-believe.fanatics', true) go(34333, 32323, 4) is(34330, 32423, 4)",
    );
    // What the fights need to know of a blow, a challenge and a way.
    step(
        &game,
        "local rat, blow = world.monster('Rat', at(34328, 32449, 4))
        go(34328, 32452, 4) rat:hold(true)
        me:when('hurt', function(event) blow = event return 0 end)
        me:wound({ element = 'agony', from = 10, by = rat })
        assert(blow.element == 'agony' and blow.by == rat and blow.damage == 10)
        me:when('hurt')
        assert(rat:next_step(me:position(), 1) == at(34328, 32450, 4))
        assert(rat:next_step(me:position(), 3) == nil)
        local by
        rat:when('challenged', function(event) by = event.by return false end)
        assert(not me:challenge(rat) and by == me)
        rat:when('challenged') assert(me:challenge(rat))
        rat:when('challenged', function() return false end)",
    );
    // The same for those who still ask in the way of before.
    let ask = "doChallengeCreature(Player('Tester'), Creature('Rat'))";
    let source = format!("assert(not {ask})");
    game.engine.run_old("a challenge", &source).unwrap();
    step(&game, "all('Rat')[1]:vanish()");
    game.pass(1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_portal_in_thais() {
    step(&start(), "assert(has(34111, 32373, 32240, 7))");
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_elite_fanatics() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let lever = Position::new(34_328, 32_459, 4);
    game.stand_beside(lever);
    game.pull(lever);
    go_on(&mut game, 1);
    step(&game, "there('Elite Fanatic', 6)");
    game.pull(lever);
    let told = game.told();
    let refused = "The Elite Fanatics are already here.";
    assert!(told.iter().any(|it| it == refused), "{told:?}");
    // They heal each other, but nothing goes beyond the mark, nor kills a stone.
    step(
        &game,
        "for _, one in ipairs(all('Elite Fanatic')) do for _ = 1, 3 do hit(one, me, 900000) end assert(one:health() == 8000, one:health()) end",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "there('Elite Fanatic', 0) there('Petrified Fanatic', 6)
        for _, one in ipairs(all('Petrified Fanatic')) do
            assert(one:health() < 14000 and one:speed() == 0, one:health() .. ' ' .. one:speed())
            for _ = 1, 3 do hit(one, me, 9000000) end
            assert(one:health() == 1, one:health())
        end
        assert(not has(37000, 34328, 32446, 4))
        for index, one in ipairs(all('Petrified Fanatic')) do
            go(34322 + (index - 1) % 3 * 6, index > 3 and 32454 or 32450, 4, one)
        end",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "assert(has(37000, 34328, 32446, 4))
        go(34328, 32446, 4) is(34330, 32423, 4)
        assert(me:data('make-believe.fanatics') == true)",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "there('Petrified Fanatic', 0) assert(not has(37000, 34328, 32446, 4))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_mimar_haffar() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "pull('Mimar Haffar', 1)");
    step(
        &game,
        "there('Energy Cannon', 2) there('Moonstone Miner', 8) there('Moonsilver Custodian', 8)
        local boss = all('Mimar Haffar')[1]
        local before = boss:health() hit(boss) assert(boss:health() == before)
        local cannon = { [53678] = 0, [53679] = 0 }
        for _, one in ipairs(all('Energy Cannon')) do cannon[one:look_item()] = 1 end
        assert(cannon[53678] == 1 and cannon[53679] == 1)
        me:hold(true)",
    );
    // The crystals of a miner count down from its death on.
    step(&game, "finish(all('Moonstone Miner')[1])");
    go_on(&mut game, 1);
    step(&game, "there('Moonstone Miner', 7)");
    go_on(&mut game, 7);
    step(&game, "there('Moonstone Miner', 8)");

    for cannon in [34_393, 34_407] {
        game.stand_beside(Position::new(cannon, 32_346, 10));
        for _ in 1..=10 {
            step(&game, "assert(me:give(54267, 1))");
            let id = {
                let world = game.world.borrow();
                let at = Position::new(cannon, 32_346, 10);
                world.creatures_at(at).next().unwrap()
            };
            game.use_carried(54_267, UseOn::Creature(id));
            step(&game, "assert(me:carries(54267) == 0)");
        }
    }
    step(
        &game,
        "there('Charged Cannon', 2)
        local boss = all('Mimar Haffar')[1]
        local before = boss:health() hit(boss) assert(boss:health() < before)",
    );
    go_on(&mut game, 47);
    step(
        &game,
        "there('Energy Cannon', 2) there('Charged Cannon', 0)
        local boss = all('Mimar Haffar')[1] assert(boss:position() == at(34400, 32338, 10))
        local before = boss:health() hit(boss) assert(boss:health() == before)
        assert(#all('Trapped Soul') > 0)
        go(34400, 32352, 10) is(34450, 32349, 9)
        go(34450, 32350, 9) go(34450, 32351, 9)",
    );
    let told = game.told();
    let waits = |it: &String| it.starts_with("You have to wait");
    assert!(told.iter().any(waits), "{told:?}");
    quiet(&complaints);
    // Souls that are challenged go along to the tanks, and bless.
    go_on(&mut game, 30);
    step(
        &game,
        "go(34394, 32329, 10)
        assert(#all('Trapped Soul') > 0)
        for _, soul in ipairs(all('Trapped Soul')) do
            go(34394, 32334, 10, soul)
            assert(not me:challenge(soul))
        end",
    );
    go_on(&mut game, 6);
    step(
        &game,
        "assert(me:icon('moon-essence'), 'not blessed')
        for _, one in ipairs(team) do go(34400, 32350, 10, one) end",
    );
    // One that gets to the boss makes him stronger; others leave their cells.
    let charges = "all('Mimar Haffar')[1]:icon('mimar-charges') or 0";
    for _ in 0..30 {
        go_on(&mut game, 10);
        let charges = format!("(function() {HELPERS} return {charges} end)()");
        if game.number(&charges) > 0 {
            break;
        }
    }
    step(
        &game,
        "local below = 0
        for _, one in ipairs(all('Moonsilver Custodian')) do if one:position().z == 10 then below = below + 1 end end
        assert(below > 0, 'no custodian came down')
        local charges = all('Mimar Haffar')[1]:icon('mimar-charges')
        assert(charges and charges > 0, 'no soul came')
        local boss = all('Mimar Haffar')[1] boss:set_immune(false) finish(boss)",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "for _, name in ipairs({ 'Moonsilver Custodian', 'Moonstone Miner', 'Trapped Soul', 'Energy Cannon' }) do there(name, 0) end
        for x = 34444, 34456 do for _, y in ipairs({ 32328, 32352 }) do assert(not has(14159, x, y, 9)) end end
        assert(me:icon('moon-essence') == nil)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_maior_domus() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "pull('Maior Domus', 25)
        there('Moonsilver Guardian', 8)
        local boss = all('Maior Domus')[1]
        boss:set_health(100000) hit(boss) assert(boss:health() == 123000, boss:health())
        -- a sorcerer and a knight
        me:set_vocation(1) team[4]:set_vocation(8)
        for _, one in ipairs(team) do go(34400, 32394, 4, one) end",
    );
    for round in 0..7 {
        step(
            &game,
            "for index, one in ipairs(all('Moonsilver Guardian')) do
                one:credit(index % 2 == 0 and team[4] or me, 100000) finish(one)
            end",
        );
        go_on(&mut game, 5);
        if round < 4 {
            step(
                &game,
                "there('Moonsilver Guardian', 8) assert(not has(53832, 34389, 32389, 4))",
            );
        }
    }
    step(
        &game,
        "assert(has(53832, 34389, 32389, 4), 'west') assert(not has(53832, 34409, 32389, 4), 'east')",
    );
    for _ in 0..5 {
        step(
            &game,
            "for _, one in ipairs(all('Moonsilver Guardian')) do one:credit(me, 100000) finish(one) end",
        );
        go_on(&mut game, 5);
    }
    step(
        &game,
        "assert(has(53832, 34409, 32389, 4), 'east') assert(has(53832, 34399, 32398, 4), 'south')
        there('Moonsilver Guardian', 0)
        for _, one in ipairs(team) do go(34400, 32392, 4, one) end all('Maior Domus')[1]:hold(true)
        me:set_health(me:max_health()) go(34390, 32390, 4)",
    );
    game.pass(1);
    step(
        &game,
        "assert(me:is_ill('roots')) assert(me:icon('plate-skill'))
        assert(me:health() < me:max_health() * 0.9, 'the plate took nothing')
        local cursed = 0
        for _, one in ipairs(team) do if one:icon('domus-curse') then cursed = cursed + 1 assert(one:is_ill('powerless')) end end
        assert(cursed == 2, cursed)
        local boss = all('Maior Domus')[1]
        local before = boss:health() hit(boss) assert(boss:health() < before)",
    );
    go_on(&mut game, 9);
    step(
        &game,
        "for _, one in ipairs(team) do assert(not one:icon('domus-curse')) assert(not one:is_ill('powerless')) end
        assert(all('Maior Domus')[1]:health() < 122000, 'nobody exploded near him') ",
    );
    go_on(&mut game, 12);
    step(
        &game,
        "assert(not me:icon('plate-skill')) assert(has(53823, 34389, 32389, 4))
        local boss = all('Maior Domus')[1]
        boss:set_health(100000) hit(boss) assert(boss:health() == 123000, boss:health())
        go(34400, 32399, 4)",
    );
    go_on(&mut game, 22);
    step(&game, "go(34410, 32390, 4)");
    go_on(&mut game, 22);
    step(
        &game,
        "there('Moonsilver Guardian', 8) go(34400, 32396, 4) local boss = all('Maior Domus')[1] finish(boss)",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "there('Moonsilver Guardian', 0) there('Maior Domus', 0)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn make_believes_phosphorus() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "pull('Phosphorus', 25)
        local boss = all('Phosphorus')[1]
        local before = boss:health() hit(boss) assert(boss:health() == before)
        there('Moonsilver Protector', 4)",
    );
    go_on(&mut game, 9);
    // A mistake gives him a charge, and the same rival comes again.
    step(
        &game,
        "there('Knight Rival', 1) finish(all('Knight Rival')[1])",
    );
    go_on(&mut game, 5);
    step(
        &game,
        "assert(all('Phosphorus')[1]:icon('phosphorus-charges') == 1)",
    );
    let rivals = [
        ("Knight", 34_411, 32_445),
        ("Paladin", 34_400, 32_450),
        ("Sorcerer", 34_411, 32_434),
        ("Druid", 34_388, 32_434),
        ("Monk", 34_388, 32_445),
    ];
    for (name, x, y) in rivals {
        step(
            &game,
            &format!(
                "there('{name} Rival', 1) go({x}, {y}, 4, all('{name} Rival')[1]) finish(all('{name} Rival')[1])"
            ),
        );
        go_on(&mut game, 5);
    }
    step(
        &game,
        "local boss = all('Phosphorus')[1]
        assert(boss:health() == boss:max_health())
        hit(boss) assert(boss:health() < boss:max_health(), 'the test did not begin')
        for _ = 1, 3 do hit(boss, me, 90000000) end assert(boss:health() == 1, boss:health())",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "local boss = all('Phosphorus')[1]
        assert(boss:position() == at(34480, 32440, 4)) assert(boss:health() == boss:max_health())
        there('Moonsilver Protector', 0) assert(has(54608, 34412, 32440, 4))
        go(34411, 32440, 4)",
    );
    let first = Position::new(34_412, 32_440, 4);
    game.use_at(first, 54_608, UseOn::Itself { window: 1 });
    step(
        &game,
        "for _, one in ipairs(team) do local x = one:position().x assert(x > 34430 and x < 34450, x) end
        there('Maior Domus', 1) there('Mimar Haffar', 1) there('Storm', 2)
        assert(not has(54608, 34412, 32440, 4))",
    );
    go_on(&mut game, 1);
    // Out of the middle he gets charges, and it explodes.
    step(
        &game,
        "there('Moonsilver Sentinel', 4) finish(all('Moonsilver Sentinel')[1])
        local domus = all('Maior Domus')[1]
        assert(not me:challenge(domus))
        domus:hold(true) go(34448, 32440, 4, domus)
        for _, one in ipairs(team) do one:hold(true) go(34440, 32440, 4, one) end",
    );
    go_on(&mut game, 4);
    step(
        &game,
        "local domus = all('Maior Domus')[1]
        assert(domus:icon('phosphorus-charges') >= 3)
        domus:set_health(1000)",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "there('Storm', 3) assert(all('Mimar Haffar')[1]:icon('storm-charges') == 1)
        finish(all('Maior Domus')[1])",
    );
    go_on(&mut game, 20);
    step(
        &game,
        "local mimar = all('Mimar Haffar')[1]
        assert(mimar:icon('phosphorus-charges') == 5) finish(mimar)",
    );
    go_on(&mut game, 1);
    step(
        &game,
        "there('Storm', 0) there('Moonsilver Sentinel', 0) assert(has(54608, 34451, 32440, 4)) go(34450, 32440, 4)",
    );
    let second = Position::new(34_451, 32_440, 4);
    game.use_at(second, 54_608, UseOn::Itself { window: 1 });
    step(
        &game,
        "for _, one in ipairs(team) do assert(one:position().x > 34470) one:set_health(one:max_health()) one:hold(false) end
        assert(not me:challenge(all('Phosphorus')[1]))",
    );
    go_on(&mut game, 30);
    step(
        &game,
        "local rifts, cursed, field = 0
        for _, spot in ipairs(world.between(at(34468, 32428, 4), at(34492, 32452, 4))) do
            local tile = world.tile(spot)
            if tile and tile:item(54325) then rifts = rifts + 1 field = field or spot end
        end
        assert(rifts >= 3, rifts .. ' rifts')
        me:set_health(me:max_health()) me:teleport(field)
        assert(not world.tile(field):item(54325)) assert(me:health() < me:max_health() * 0.7, me:health())",
    );
    // Whoever is cursed gets rid of it on the field.
    let mut cured = false;
    for _ in 0..60 {
        go_on(&mut game, 1);
        cured = cured
            || game.number(
                "(function()
                    for _, one in ipairs(team) do
                        if one:icon('phosphorus-curse') then
                            for _, spot in ipairs(world.between(at(34468, 32428, 4), at(34492, 32452, 4))) do
                                local tile = world.tile(spot)
                                if tile and tile:item(54478) then
                                    one:teleport(spot)
                                    return one:icon('phosphorus-curse') and 2 or 1
                                end
                            end
                        end
                    end
                    return 0
                end)()",
            ) == 1;
    }
    assert!(cured, "nobody was cured");
    step(&game, "finish(all('Phosphorus')[1])");
    go_on(&mut game, 1);
    step(
        &game,
        "for x = 34386, 34494 do for y = 32427, 32453 do
            local tile = world.tile(at(x, y, 4))
            for _, kind in ipairs({ 54325, 54478, 54395, 54608 }) do assert(not (tile and tile:item(kind)), kind) end
        end end
        assert(world.boss_room_of('Phosphorus').fight.won)
        there('Disruptive Energy', 0)",
    );
    quiet(&complaints);
}
