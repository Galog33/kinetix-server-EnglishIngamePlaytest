// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Small deeds that are remembered: mini world changes with something to do for
//! people, daily chores, what is cooked, played and found.

use super::*;

const HELPERS: &str = "local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function there(name, amount) local found = #world.creatures_named(name) assert(found == amount, found .. ' of ' .. name) end
    local function fall(name) for _, one in ipairs(world.creatures_named(name)) do if one:exists() and one:health() > 0 then one:hurt(one:health()) end end end
    local function achieved(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return true end end return false end
    local function has(name) assert(achieved(name), 'no ' .. name) end
    local function lacks(name) assert(not achieved(name), name .. ' too soon') end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local function on_tile(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) end
    local mini = include('mini_changes') local function open(name, choice) return mini.now(name) or mini.open(name, choice) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn begin() -> (Game, Complaints, DefaultGuard) {
    let mut game = start();
    game.pass(1);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end me:hand(2854)",
    );
    let (complaints, guard) = Complaints::listen();
    (game, complaints, guard)
}

fn quiet(complaints: &Complaints) {
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

/// Uses what lies on a tile.
fn press(game: &mut Game, place: Position, type_id: u16) {
    game.now += 2_000;
    println!("{:?}", game.told());
    game.use_at(place, type_id, UseOn::Itself { window: 1 });
}

#[test]
#[ignore = "needs the content and the map"]
fn mini_changes_with_people_open() {
    let (mut game, complaints, _guard) = begin();
    for (name, choice) in [
        ("bank_robbery", "Four Banks"),
        ("bored", "Wyda"),
        ("lumberjack", "Chip"),
        ("noodles_is_gone", "Thais"),
        ("kingsday", "Thais"),
        ("thawing", "Svargrond"),
        ("river_runs_deep", "Zao"),
        ("devovorgas_essence", "Vengoth"),
    ] {
        step(
            &game,
            &format!(
                "assert(open('{name}', '{choice}'), '{name}') assert(mini.now('{name}').cry and mini.now('{name}').board)"
            ),
        );
    }
    game.pass(3);
    step(
        &game,
        "there('Jesse the Wicked', 1) there('Elvira Hammerthrust', 1) there('Robby the Reckless', 1) there('Mornenion', 1)
        there('Chip', 1) there('Noodles', 1) there('Dread Guardian', 1)
        assert(on_tile(13842, 32256, 31079, 5), 'flower') assert(world.region({ areas = { { 33083, 31368, 33322, 31488, 7 } } }))",
    );
    // Rolls of the show of the King come within twenty minutes of each hour.
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn noodles_comes_home_with_its_collar() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "open('noodles_is_gone', 'Thais')");
    game.pass(3);
    step(
        &game,
        "me:hand(14156)
        assert(include('noodles').bring_home(me, { remove = function() return me:take(14156, 1) end }))
        carries(14156, 0) assert(me:data('world.noodles.found') == 1)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn flowers_give_seeds_and_grow_again() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "open('thawing', 'Svargrond') go(32256, 31080, 5)");
    let flower = Position::new(32_256, 31_079, 5);
    press(&mut game, flower, 13_842);
    step(
        &game,
        "assert(on_tile(13843, 32256, 31079, 5), 'harvested')",
    );
    game.wait(4 * 3_600_000 + 1_000);
    step(&game, "assert(on_tile(13842, 32256, 31079, 5), 'grown')");
    // About one of four has seeds.
    for _ in 0..90 {
        step(
            &game,
            "local it = on_tile(13843, 32256, 31079, 5) if it then it:become(13842) end",
        );
        press(&mut game, flower, 13_842);
    }
    step(
        &game,
        "assert(me:carries(13844) >= 10, me:carries(13844)) has('Ice Harvester')",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn essence_opens_the_lair_of_one() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "go(32951, 31520, 7) go(32950, 31520, 7) assert(me:position().z == 7, 'shut') open('devovorgas_essence', 'Vengoth') go(32951, 31520, 7) go(32950, 31520, 7) is(32895, 31512, 10)
        go(32902, 31510, 10) go(32903, 31510, 10) assert(me:position().x >= 32895, 'not paid')
        local essence = include('devovorgas_essence') me:hand(11666, 7) assert(not essence.pay(me, 'Teneshpar')) assert(essence.pay(me, 'Irahsae')) assert(essence.pay(me, 'Irahsae')) carries(11666, 2)
        go(32902, 31510, 10) go(32903, 31510, 10) is(32886, 31514, 10) there('Irahsae', 1) lacks('Slayer of Irahsae')");
    game.hit("Irahsae", 1, "COMBAT_PHYSICALDAMAGE");
    step(&game, "fall('Irahsae')");
    game.pass(1);
    step(
        &game,
        "has('Slayer of Irahsae') go(32887, 31516, 10) is(32895, 31512, 10) go(32902, 31510, 10) go(32903, 31510, 10) assert(me:position() ~= at(32886, 31514, 10), 'paid twice') go(32894, 31515, 10) is(32949, 31521, 7)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn small_things_are_remembered() {
    let (mut game, complaints, _guard) = begin();
    let here = game.position();
    let beside = here.offset(1, 0, 0).unwrap();
    // A crate each hour.
    game.lay(8_745, 1, beside);
    press(&mut game, beside, 8_745);
    let waits = "me:wait_left('usable-crate')";
    let left = game.number(waits);
    assert!(left > 3_500, "{left}: {:?}", game.told());
    // The forbidden fruit and what it lets one read.
    step(&game, "me:hand(24966, 2) me:hand(24972) me:hand(31685, 1)");
    game.use_carried(24_966, UseOn::Itself { window: 1 });
    step(
        &game,
        "has('Forbidden Fruit') lacks('Forbidden Knowledge') carries(24966, 1)",
    );
    game.use_carried(24_966, UseOn::Itself { window: 1 });
    step(&game, "carries(24966, 1)");
    let other = here.offset(-1, 0, 0).unwrap();
    game.lay(24_971, 1, other);
    game.use_with(24_972, other, 24_971);
    step(&game, "has('Forbidden Knowledge') carries(24972, 0)");
    let south = here.offset(0, 1, 0).unwrap();
    game.lay(31_361, 1, south);
    game.use_with(31_685, south, 31_361);
    step(&game, "carries(31685, 0)");
    // A cake for five wishes.
    for _ in 0..5 {
        step(&game, "lacks('Make a Wish') me:hand(6279)");
        game.use_carried(6_279, UseOn::Itself { window: 1 });
        step(&game, "carries(6279, 0) assert(me:take(6278, 1), 'blown')");
    }
    step(&game, "has('Make a Wish')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn cane_pours_and_reed_bakes() {
    let (mut game, complaints, _guard) = begin();
    let here = game.position();
    let still = here.offset(1, 0, 0).unwrap();
    game.lay(5_469, 1, still);
    step(&game, "me:hand(5466, 1)");
    game.use_with(5_466, still, 5_469);
    step(&game, "carries(5466, 0)");
    assert!(
        game.types_at(still).contains(&5_513),
        "{:?}",
        game.types_at(still)
    );
    game.live(16_000);
    assert!(
        game.types_at(still).contains(&5_469),
        "{:?}",
        game.types_at(still)
    );
    let oven = here.offset(-1, 0, 0).unwrap();
    game.lay(2_535, 1, oven);
    step(&game, "me:hand(31914, 1)");
    game.use_with(31_914, oven, 2_535);
    step(&game, "carries(31914, 0) carries(31685, 12)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn curos_has_a_chore_each_day() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "local chores = include('quests/orc_chores')
        chores.start(me, 'milk') assert(not chores.settle(me)) assert(chores.current(me) == 'milk')
        me:hand(2873, 1, 9) assert(chores.settle(me)) has('The Milkman') carries(2873, 0) assert(chores.current(me) == nil) assert(chores.rests(me) > 71000, chores.rests(me)) carries(3031, 650)
        chores.start(me, 'steak') me:hand(10219) assert(chores.settle(me)) carries(10219, 0)
        chores.start(me, 'grave') assert(not chores.settle(me)) go(33138, 31276, 7) go(33139, 31276, 7) assert(chores.is_done(me)) assert(chores.settle(me))
        chores.start(me, 'spirit') go(33298, 31387, 7) me:hand(2948)");
    for _ in 0..40 {
        game.use_carried(2_948, UseOn::Itself { window: 1 });
        game.later(61);
        step(
            &game,
            "for _, name in ipairs({ 'Haunted Treeling', 'Carniphila' }) do for _, one in ipairs(world.creatures_named(name)) do if one:position():distance(me:position()) < 6 then one:vanish() end end end me:set_health(me:max_health()) go(33298, 31387, 7)",
        );
    }
    step(
        &game,
        "local chores = include('quests/orc_chores') assert(chores.is_done(me), 'the spirit ' .. tostring(chores.current(me)) .. ' ' .. tostring(me:position()) .. ' ' .. tostring(me:data('minstrel.played'))) assert(chores.settle(me))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn machine_makes_creatures() {
    let (mut game, complaints, _guard) = begin();
    let counter = Position::new(32_707, 31_146, 10);
    let lever = Position::new(32_707, 31_147, 10);
    step(&game, "go(32707, 31148, 10)");
    game.pull(lever);
    for (item, name) in [(3_582, "Pig"), (5_902, "Wasp"), (5_897, "Wolf")] {
        let before = game.number(&format!("#world.creatures_named('{name}')"));
        game.lay(item, 1, counter);
        game.now += 2_000;
        game.pull(lever);
        assert_eq!(
            game.number(&format!("#world.creatures_named('{name}')")),
            before + 1,
            "{name}"
        );
        assert!(!game.types_at(counter).contains(&item));
    }
    step(
        &game,
        "lacks('Transmutator') for _, name in ipairs({ 'Rotworm', 'Hyaena', 'Deer', 'Lion', 'Chicken', 'Blightwalker', 'Crypt Shambler', 'Dragon Hatchling', 'Lizard Snakecharmer', 'Minotaur', 'Kongra', 'Bat', 'Bear', 'Tortoise', 'Quara Predator', 'Diabolic Imp', 'Water Elemental', 'Carniphila' }) do me:collect_toward('Transmutator', name, 22) end lacks('Transmutator')",
    );
    game.lay(7_786, 1, counter);
    game.now += 2_000;
    game.pull(lever);
    step(&game, "has('Transmutator')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn trench_has_a_frozen_human() {
    let (game, complaints, _guard) = begin();
    step(&game, "local trench = include('quests/frozen_trench')
        go(32366, 31371, 6) go(32366, 31372, 6) assert(me:position().z == 6, 'dry')
        me:set_quest('U7_6.ExplorerSociety.CalassaQuest', 0) assert(not trench.may_begin(me)) me:set_quest('U7_6.ExplorerSociety.CalassaQuest', 3) me:set_quest('U8_0.TheIceIslands.Questline', 35) assert(trench.may_begin(me))
        go(32358, 31394, 12) go(32358, 31393, 12) assert(trench.at(me) == 0) trench.begin(me) assert(not trench.may_begin(me))
        go(32358, 31394, 12) go(32358, 31393, 12) assert(trench.at(me) == trench.FOUND) trench.report(me) has('Sea Scout')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn chaochai_feeds_the_resistance() {
    let (mut game, complaints, _guard) = begin();
    step(
        &game,
        "local rebels = include('quests/rebel_chores') me:set_quest('U8_54.ChildrenOfTheRevolution.Questline', 21) rebels.supplies.start(me, 'supplies') go(33260, 31163, 7)",
    );
    let fish = game.engine.run("the fish", &format!("{TEAM}for _, place in ipairs(world.region({{ areas = {{ {{ 33222, 31146, 33264, 31178, 7, 8 }} }} }}):tiles()) do local tile = world.tile(place) for _, it in ipairs(place.z == 7 and tile:items() or {{}}) do local t = it:type() if t == 6984 or t == 10245 or t == 10246 then me:set_data('test.fx', place.x) me:set_data('test.fy', place.y) me:set_data('test.fz', place.z) me:set_data('test.ft', t) elseif t == 10063 and place.x == 33229 then me:set_data('test.rx', place.x) me:set_data('test.ry', place.y) me:set_data('test.rz', place.z) me:set_data('test.rt', t) end end end"));
    fish.unwrap();
    let part = |game: &Game, name: &str| game.number(&format!("me:data('test.{name}')"));
    for thing in ["f", "r"] {
        let place = Position::new(
            part(&game, &format!("{thing}x")).try_into().unwrap(),
            part(&game, &format!("{thing}y")).try_into().unwrap(),
            part(&game, &format!("{thing}z")).try_into().unwrap(),
        );
        let kind = part(&game, &format!("{thing}t")).try_into().unwrap();
        for _ in 0..2 {
            game.stand_beside(place);
            press(&mut game, place, kind);
        }
    }
    step(
        &game,
        "carries(10218, 2) carries(10247, 1) go(33260, 31160, 7)",
    );
    let bars = game.number("(function() for _, place in ipairs(world.region({ areas = { { 33259, 31157, 33263, 31161, 7 } } }):tiles()) do for _, it in ipairs(world.tile(place):items()) do if it:type() == 2293 or it:type() == 2294 then me:set_data('test.bt', it:type()) me:teleport(place) return place.x * 100000 + place.y end end end end)()");
    let bars_at = Position::new(
        u16::try_from(bars / 100_000).unwrap(),
        u16::try_from(bars % 100_000).unwrap(),
        7,
    );
    let kind = part(&game, "bt").try_into().unwrap();
    game.use_with(10_218, bars_at, kind);
    step(&game, "local rebels = include('quests/rebel_chores') has('Vive la Resistance') carries(10218, 1) assert(rebels.pay_supplies(me)) carries(10218, 0) carries(10247, 0) assert(rebels.supplies.rests(me) > 0) assert(me:carries(3039) + me:carries(3038) + me:carries(3041) + me:carries(10384) == 1)
        rebels.collect.start(me, 'collect') for _, fruit in ipairs({ 12229, 12230, 12231, 12232, 12233, 12234, 12235 }) do me:hand(fruit) end");
    for fruit in 12_229..=12_235 {
        step(
            &game,
            "assert(not include('quests/rebel_chores').collect.is_done(me))",
        );
        game.use_carried(fruit, UseOn::Itself { window: 1 });
    }
    step(
        &game,
        "local rebels = include('quests/rebel_chores') assert(rebels.collect.is_done(me)) local before = me:experience() rebels.pay_collect(me, 'knight') assert(me:experience() > before) assert(rebels.collect.rests(me) > 0)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn boxes_bottles_and_scraps_dress() {
    let (mut game, complaints, _guard) = begin();
    for (item, mount, deed) in [
        (50_063, "Alpha Demonosaur", "Alpha Rider"),
        (54_651, "Radiant Nimbus", "Radiant Nimbus"),
    ] {
        step(&game, &format!("lacks('{deed}') me:hand({item})"));
        game.use_carried(item, UseOn::Itself { window: 1 });
        step(
            &game,
            &format!("carries({item}, 0) assert(me:has_mount('{mount}')) has('{deed}')"),
        );
    }
    for (mount, deed) in [
        ("Reliable Ram", "A reliable Friend"),
        ("Jaracal", "Six Steps Ahead"),
        ("Landsailer", "Sail Away!"),
        ("Blazebringer", "Luminous Kitty"),
        ("Gloom Maw", "Bat Person"),
    ] {
        step(
            &game,
            &format!("lacks('{deed}') assert(me:give_mount('{mount}'))"),
        );
        step(&game, &format!("has('{deed}')"));
    }
    for (outfit, deed) in [
        ("Feral Trapper", "Feral Trapper"),
        ("Captain", "Aye-aye, Captain!"),
    ] {
        step(&game, &format!("me:give_outfit('{outfit}', 1)"));
        step(
            &game,
            &format!("lacks('{deed}') me:give_outfit('{outfit}', 2)"),
        );
        step(&game, &format!("has('{deed}')"));
    }
    step(
        &game,
        "for _ = 1, 4 do me:hand(2854) end me:hand(54640, 5000)",
    );
    game.use_carried(54_640, UseOn::Itself { window: 1 });
    step(
        &game,
        "assert(not me:has_outfit('Illuminated Warrior')) carries(54640, 5000)",
    );
    for name in ["Mimar Haffar", "Maior Domus", "Phosphorus"] {
        let beaten = format!(
            "local me = Player('Tester') me:kv():scoped('boss-difficulty'):set('cleared.' .. MonsterType('{name}'):raceId(), 1)"
        );
        game.engine.run_old("a boss", &beaten).unwrap();
    }
    for left in [2_500, 1_250, 0] {
        step(&game, "lacks('Enlightened, Indeed')");
        game.use_carried(54_640, UseOn::Itself { window: 1 });
        step(
            &game,
            &format!("carries(54640, {left}) assert(me:has_outfit('Illuminated Warrior'))"),
        );
    }
    step(&game, "has('Enlightened, Indeed')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn grizzly_hears_of_every_lair() {
    let (game, complaints, _guard) = begin();
    step(&game, "local hunting = include('quests/hunting_tasks')
        for index, boss in ipairs(hunting.bosses) do hunting.set(me, boss.quest, index < #hunting.bosses and 3 or 1) end
        assert(not hunting.has_beaten_all(me)) hunting.report_bosses(me) lacks('Pwned All Fur')
        for _, boss in ipairs(hunting.bosses) do hunting.set(me, boss.quest, 3) end hunting.set(me, hunting.bosses[1].quest, 2) hunting.set(me, hunting.bosses[1].killed, 1)
        hunting.report_bosses(me) has('Pwned All Fur')");
    quiet(&complaints);
}
