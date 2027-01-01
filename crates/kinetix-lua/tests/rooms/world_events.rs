// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The events of the year that have scripts and the mini world changes, from
//! the start of the server with the event on to the one after it.

use std::{fmt::Write, time::SystemTime};

use kinetix_game::{GameEvent, World};

use super::*;

const HELPERS: &str = "local function count(name) return #world.creatures_named(name) end
    local function one(name) return assert(world.creatures_named(name)[1], 'no ' .. name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name .. ', not ' .. amount) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind) .. ', not ' .. amount) end
    local function same(value, wanted) assert(value == wanted, tostring(value) .. ' is not ' .. tostring(wanted)) end
    local function kept(name, value) if value then world.set_data('world_quest.' .. name, value) end return world.data('world_quest.' .. name) end\n";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// A server that starts while these events are on, and nothing else is.
fn during(events: &[&str]) -> Game {
    open(events, |_| ())
}

fn open(events: &[&str], prepare: impl FnOnce(&mut World)) -> Game {
    let mut year = String::new();
    for name in events {
        write!(
            year,
            "[[event]]\nname = \"{name}\"\ndescription = \"A test.\"\ndays = [[\"2020-01-01\", \"2099-12-31\"]]\n"
        )
        .unwrap();
    }
    let (game, report) = Game::on_a_day("otservbr.otbm", HALL, |world| {
        let now = SystemTime::now().duration_since(SystemTime::UNIX_EPOCH);
        world.set_epoch(now.unwrap().as_secs());
        world.festivals = kinetix_data::festivals::read(&year).unwrap().into();
        prepare(world);
    });
    let mut game = with_friends(game, &report, HALL);
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end
        for kind = 1, 3 do me:give(2854) end",
    );
    game.told();
    game
}

/// The same world as the server starts again, with other events on. The player
/// keeps what the scripts know about it.
fn again(before: &Game, events: &[&str]) -> Game {
    let old = before.world.borrow();
    let data = old.data.clone();
    let mine = old.creature(before.player).unwrap().player().unwrap();
    let mine = mine.data.clone();
    drop(old);
    let game = open(events, |world| world.data = data);
    let mut world = game.world.borrow_mut();
    let me = world.creature_mut(game.player).unwrap();
    me.player_mut().unwrap().data = mine;
    drop(world);
    assert!(game.engine.login(game.player, game.now));
    game
}

/// Goes to someone, greets, says some words and gives the last answer.
fn ask(game: &mut Game, name: &str, words: &[&str]) -> String {
    step(
        game,
        &format!("me:teleport(me:free_place(one([[{name}]]):position(), 1))"),
    );
    let mut said = String::new();
    for &word in ["hi"].iter().chain(words).chain(&["bye"]) {
        game.events();
        let player = game.player;
        game.world.borrow_mut().address(player, word, true);
        game.engine.settle(game.now);
        game.live(4_000);
        if word == "bye" {
            break;
        }
        said = game
            .events()
            .into_iter()
            .filter_map(|event| match event {
                GameEvent::Answered { text, .. } => Some(text.to_string()),
                _ => None,
            })
            .collect();
    }
    said
}

fn hears(game: &mut Game, name: &str, words: &[&str], answer: &str) {
    let said = ask(game, name, words);
    assert!(said.contains(answer), "{name}, {words:?}: {said}");
}

fn rate(game: &Game) -> u16 {
    game.world.borrow().experience_rates(game.player).0
}

/// Nothing went wrong. The monsters of the familiars are not in these tests, and
/// each start complains of them.
fn content(complaints: &Complaints) {
    let told = complaints.take();
    let told: Vec<_> = told
        .lines()
        .filter(|it| !it.contains("familiars"))
        .collect();
    assert!(told.is_empty(), "{told:#?}");
}

/// How much mana comes back in some minutes to who has eaten.
fn recovers(game: &mut Game) -> i64 {
    step(
        game,
        "me:teleport(at(32369, 32241, 7)) me:set_max_mana(100000) me:set_mana(0) me:feed(600)",
    );
    game.live(30_000);
    let before = game.number("me:mana()");
    game.live(240_000);
    game.number("me:mana()") - before
}

/// Another player, as what something is used on.
fn friend(game: &Game, name: &str) -> UseOn {
    UseOn::Creature(game.world.borrow().player_named(name).unwrap())
}

#[test]
#[ignore = "needs the content and the map"]
fn witches_brew_and_the_world_learns_more() {
    let mut game = during(&["Bewitched"]);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "there('Minzy', 1) same(kept('bewitched.ingredient.1'), 1) kept('bewitched.brewed.1', 198)
        for x = 32726, 32740 do for y = 31930, 31940 do local tile = world.tile(at(x, y, 12))
            if tile and (tile:item(2320) or tile:item(2321)) then
                for _, by in ipairs({ { 0, 1 }, { 1, 0 }, { 0, -1 }, { -1, 0 } }) do
                    local place = at(x + by[1], y + by[2], 12) local beside = world.tile(place)
                    if beside and beside:is_free() then me:teleport(place) me:set_data('test.x', x) me:set_data('test.y', y) return end
                end
            end
        end end error('no counter')",
    );
    let counter = Position::new(
        u16::try_from(game.number("me:data('test.x')")).unwrap(),
        u16::try_from(game.number("me:data('test.y')")).unwrap(),
        12,
    );
    for _ in 0..3 {
        game.throw_down(9_692, counter);
    }
    // Only the two that were missing are taken.
    assert_eq!(
        game.types_at(counter)
            .iter()
            .filter(|&&it| it == 9_692)
            .count(),
        1
    );
    step(
        &game,
        "same(kept('bewitched.brewed.1'), 200) same(kept('bewitched.progress'), 1) me:give(11982, 2)
        for _, slide in ipairs({ 12023, 12139 }) do for x = 32700, 32760 do for y = 31910, 31960 do for z = 11, 13 do
            local tile = world.tile(at(x, y, z)) if tile and tile:item(slide) then me:set_data('test.x', x) me:set_data('test.y', y) me:set_data('test.z', z) me:set_data('test.kind', slide) end
        end end end end",
    );
    let slide = Position::new(
        u16::try_from(game.number("me:data('test.x')")).unwrap(),
        u16::try_from(game.number("me:data('test.y')")).unwrap(),
        u8::try_from(game.number("me:data('test.z')")).unwrap(),
    );
    let kind = u16::try_from(game.number("me:data('test.kind')")).unwrap();
    game.stand_beside(slide);
    game.use_with(11_982, slide, kind);
    step(&game, "carries(11982, 1)");
    // Ten for the dirt and one for the wood.
    hears(&mut game, "Minzy", &["favour"], "favour is 11.");
    hears(&mut game, "Minzy", &["health", "yes"], "Here you are");
    hears(&mut game, "Minzy", &["2 health", "yes"], "not have enough");
    step(
        &game,
        "carries(266, 1) include('events/bewitched').quest:set_total(me, 'favour', 3000)",
    );
    hears(
        &mut game,
        "Minzy",
        &["distilled ultimate mana"],
        "56 favour points for 1 distilled ultimate mana",
    );
    hears(&mut game, "Minzy", &["white raven", "yes"], "good care");
    hears(&mut game, "Minzy", &["black raven", "yes"], "Only one");
    step(&game, "carries(30373, 1) carries(30371, 0)");
    // The bane bringers come by themselves, and then the next hours.
    for _ in 0..4 {
        game.later(3_601);
        game.wait(20_000);
    }
    step(
        &game,
        "assert(count('Bane Bringer') > 0, 'no wave') kept('bewitched.progress', 12)",
    );
    assert_eq!(rate(&game), 100);
    let game = again(&game, &[]);
    assert_eq!(rate(&game), 150);
    step(
        &game,
        "there('Minzy', 1) same(include('events/bewitched').favour(me), 2000)",
    );
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn berries_are_trodden_in_the_cellar() {
    let mut game = during(&["Annual Autumn Vintage"]);
    let (complaints, _guard) = Complaints::listen();
    hears(&mut game, "Emilie", &["cellar", "yes"], "at least three");
    step(&game, "assert(me:give(12252, 14))");
    hears(&mut game, "Emilie", &["cellar", "yes"], "shoes");
    step(
        &game,
        "is(32588, 31588, 8) local mould
        for x = 32560, 32620 do for y = 31550, 31610 do local tile = world.tile(at(x, y, 8))
            for kind = 7815, 7820 do if not mould and tile and tile:item(kind) then mould = kind me:set_data('test.x', x) me:set_data('test.y', y) me:set_data('test.kind', kind) end end
        end end assert(mould, 'no mould') kept('autumn_vintage.berries', 90)",
    );
    let mould = Position::new(
        u16::try_from(game.number("me:data('test.x')")).unwrap(),
        u16::try_from(game.number("me:data('test.y')")).unwrap(),
        8,
    );
    let kind = u16::try_from(game.number("me:data('test.kind')")).unwrap();
    game.stand_beside(mould);
    for _ in 0..11 {
        game.use_with(12_252, mould, kind);
    }
    // Ten of them are all of a day, and they fill the vat.
    step(
        &game,
        "carries(12252, 4) same(kept('autumn_vintage.berries'), 100)
        string.vat = {} for _, place in ipairs(world.between(at(32572, 31565, 8), at(32593, 31586, 8))) do
            local tile = world.tile(place) if tile and tile:item(12254) then table.insert(string.vat, place) end
        end assert(#string.vat > 20, #string.vat .. ' squares')",
    );
    let tread = "for _, place in ipairs(string.vat) do if not world.tile(place):item(12258) then me:teleport(place) end end";
    let vat = Position::new(
        u16::try_from(game.number("string.vat[1].x")).unwrap(),
        u16::try_from(game.number("string.vat[1].y")).unwrap(),
        8,
    );
    for _ in 0..2 {
        for _ in 0..5 {
            step(&game, tread);
        }
        step(&game, "there('Berrypest', 10) me:give(12275, 10)");
        let berries = game.types_at(vat)[0];
        game.stand_beside(vat);
        for _ in 0..10 {
            step(&game, "me:give(2874, 1)");
            step(
                &game,
                "local vial = me:find(2874) vial:become(2874, 1) me:set_data('test.kind', vial:count())",
            );
            assert_eq!(game.number("me:data('test.kind')"), 1);
            game.use_with(2_874, vat, berries);
            step(&game, "me:take(2874, 1)");
        }
        for _ in 0..10 {
            game.throw_down(12_275, vat);
        }
        assert!(!game.types_at(vat).contains(&12_275));
        step(
            &game,
            "for _, pest in ipairs(world.creatures_named('Berrypest')) do pest:hurt(pest:health()) end",
        );
        game.wait(100);
    }
    for _ in 0..3 {
        step(&game, tread);
    }
    step(
        &game,
        "same(kept('autumn_vintage.progress'), 1) same(kept('autumn_vintage.berries'), 0) kept('autumn_vintage.progress', 40)",
    );
    hears(&mut game, "Gruffy", &["vat"], "40 of 40 vats are done");
    hears(&mut game, "Gruffy", &["thais", "yes"], "Off you go");
    step(&game, "is(32360, 32190, 7)");
    let mut game = again(&game, &[]);
    step(
        &game,
        "local quest = include('events/vintage').quest assert(quest:has_reward()) same(quest:total(me, 'years'), 1)",
    );
    game = again(&game, &[]);
    step(
        &game,
        "same(include('events/vintage').quest:total(me, 'years'), 1)",
    );
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_pumpkin_has_a_present_for_each_fighter() {
    let mut game = during(&["Halloween"]);
    let (complaints, _guard) = Complaints::listen();
    // Four hours after the server save of October 31.
    let ahead = game.number(
        "include('events/days').save_before(time({ year = 2027, month = 10, day = 31, hour = 23 })) + 4 * 3600 + 60 - time()",
    );
    game.later(u32::try_from(ahead).unwrap());
    game.wait(20_000);
    step(
        &game,
        "there('The Halloween Hare', 3) there('The Mutated Pumpkin', 1)
        me:teleport(me:free_place(one('The Mutated Pumpkin'):position(), 1))",
    );
    game.hit("The Mutated Pumpkin", 10, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "local pumpkin = one('The Mutated Pumpkin') pumpkin:set_immune(false) pumpkin:hurt(pumpkin:health())",
    );
    game.wait(100);
    let remains = Position::new(33_278, 32_428, 7);
    assert!(game.types_at(remains).contains(&12_816));
    game.stand_beside(remains);
    step(&game, "me:give(5908)");
    game.told();
    game.use_with(5_908, remains, 12_816);
    step(
        &game,
        "same(me:data('achievements.unlocked.Mutated Presents') ~= nil, true)",
    );
    game.told();
    game.use_with(5_908, remains, 12_816);
    was_told(&game, "did not fight the pumpkin");
    game.wait(30 * 60_000);
    assert!(!game.types_at(remains).contains(&12_816));
    // The hares go with the day; the pumpkin comes back four hours later.
    game.later(4 * 3_600);
    game.wait(20_000);
    step(&game, "there('The Mutated Pumpkin', 1)");
    game.later(20 * 3_600);
    game.wait(20_000);
    step(&game, "there('The Halloween Hare', 0)");
    game.later(3 * 86_400);
    game.wait(20_000);
    step(&game, "there('The Mutated Pumpkin', 0)");
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn basins_burn_until_the_end_and_open_the_hall() {
    let mut game = during(&["The Lightbearer"]);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "for _, basin in ipairs(include('events/lightbearer').basins) do
            assert(world.tile(basin.at):item(8524), basin.name) assert(me:free_place(basin.at, 1), basin.name)
        end",
    );
    hears(&mut game, "Lucius", &["light", "yes"], "Take this torch");
    hears(
        &mut game,
        "Lucius",
        &["light", "yes"],
        "already have a torch",
    );
    let basin = Position::new(32_841, 31_136, 8);
    game.stand_beside(basin);
    game.later(2 * 3_600);
    game.use_with(9_042, basin, 8_524);
    step(
        &game,
        "local shards = me:carries(9615) assert(shards >= 1 and shards <= 3) assert(count('Duskbringer') > 0) me:take(9615, shards)",
    );
    game.told();
    game.use_with(9_042, basin, 8_524);
    was_told(&game, "already lit");
    // The others go out: that one alone has an hour left.
    step(&game, "same(kept('lightbearer.failed'), 0)");
    let lost = again(&game, &["The Lightbearer"]);
    let mut lost = lost;
    lost.later(4 * 3_600);
    lost.wait(30_000);
    step(
        &lost,
        "same(kept('lightbearer.failed'), 1) for _, basin in ipairs(include('events/lightbearer').basins) do assert(world.tile(basin.at):item(2114), basin.name) end",
    );
    hears(&mut lost, "Lucius", &["light"], "We have failed");
    let lost = again(&lost, &[]);
    step(
        &lost,
        "assert(not include('events/lightbearer').quest:is_done()) there('Lucius', 0) there('Spirit of Light', 0)",
    );

    let mut game = again(&game, &[]);
    game.wait(30_000);
    step(
        &game,
        "local light = include('events/lightbearer') assert(light.quest:has_reward()) assert(count('Spirit of Light') > 20, count('Spirit of Light'))
        same(light.count_lit(me), 1) assert(light.may_claim(me))",
    );
    hears(&mut game, "Lucius", &["reward"], "Fafnar awaits");
    step(&game, "is(32441, 31850, 12) me:give(9615, 100)");
    // Only who lit them all goes on.
    step(
        &game,
        "go(32441, 31853, 12) go(32441, 31854, 12) is(32441, 31853, 12)",
    );
    let chest = Position::new(32_446, 31_843, 12);
    let on_chest = |game: &mut Game, chest: Position| {
        game.stand_beside(chest);
        game.told();
        let kind = *game.types_at(chest).last().unwrap();
        game.use_at(chest, kind, UseOn::Itself { window: 1 });
    };
    on_chest(&mut game, chest);
    was_told(&game, "found a brocade backpack");
    step(&game, "carries(9615, 120) same(me:find(8860) ~= nil, true)");
    on_chest(&mut game, chest);
    was_told(&game, "empty");
    step(
        &game,
        "local quest = include('events/lightbearer').quest for index = 1, 10 do quest:set_mark(me, 'basin.' .. index, true) end
        go(32441, 31853, 12) go(32441, 31854, 12) is(32441, 31857, 12)",
    );
    on_chest(&mut game, Position::new(32_437, 31_856, 12));
    was_told(&game, "found a brocade backpack");
    step(&game, "carries(9604, 1)");
    let statue = game.reachable(9_625, Position::new(32_441, 31_850, 12), 10);
    game.stand_beside(statue);
    game.use_at(statue, 9_625, UseOn::Itself { window: 1 });
    step(
        &game,
        "carries(9626, 1) assert(me:find(9626):attribute('description'):find('Tester helped')) me:teleport(one('Lucius'):position())
        for _, lucius in ipairs(world.creatures_named('Lucius')) do if lucius:position().z ~= 7 then lucius:send_away() end end",
    );
    hears(&mut game, "Lucius", &["shards"], "gold");
    hears(
        &mut game,
        "Lucius",
        &["experience", "yes"],
        "light your way",
    );
    step(&game, "carries(9615, 40) string.gold = me:carries(3043)");
    hears(
        &mut game,
        "Lucius",
        &["experience"],
        "each lightbearer a year",
    );
    hears(&mut game, "Lucius", &["gold", "yes"], "Here is your gold");
    step(&game, "carries(9615, 0) same(me:carries(3043), 4)");
    game.later(2 * 86_400);
    game.wait(30_000);
    step(&game, "there('Spirit of Light', 0)");
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn three_wizards_compete_for_followers() {
    let mut game = during(&["The Colours of Magic"]);
    let (complaints, _guard) = Complaints::listen();
    // Enough for the ice only with the luck of Furb.
    let sculpts = |game: &mut Game| {
        let ice = Position::new(HALL.x + 1, HALL.y, HALL.z);
        step(
            game,
            &format!(
                "me:teleport(at({}, {}, {})) me:give(5908) world.create(7441, 1, at({}, {}, {}))
                string.dice = math.random math.random = function(...) return ... and 1 or 0.35 end",
                HALL.x, HALL.y, HALL.z, ice.x, ice.y, ice.z
            ),
        );
        game.use_with(5_908, ice, 7_441);
        step(game, "math.random = string.dice me:take(5908)");
        let types = game.types_at(ice);
        assert!(!types.contains(&7_441));
        types.contains(&7_442)
    };
    assert!(!sculpts(&mut game));
    step(
        &game,
        "there('Nathaniel', 1) there('Friedolin', 1) there('Paulette', 1) me:give(12204)",
    );
    game.use_carried(12_204, UseOn::Itself { window: 1 });
    step(
        &game,
        "carries(12204, 0) carries(12205, 1) same(me:carries(12226) + me:carries(12227) + me:carries(12228), 1)
        for kind = 12226, 12228 do me:take(kind, me:carries(kind)) end
        me:give(12226, 2) team[2]:teleport(me:position()) team[3]:teleport(me:position())
        local magic = include('events/colours_of_magic') assert(magic.mark(team[2], 'red')) assert(magic.mark(team[3], 'yellow'))",
    );
    game.use_carried(12_226, UseOn::Itself { window: 1 });
    step(&game, "carries(12226, 1) carries(12206, 1)");
    game.told();
    game.use_carried(12_226, UseOn::Itself { window: 1 });
    was_told(&game, "only once");
    let red = friend(&game, "Ann");
    game.use_carried(12_206, red);
    was_told(&game, "the same colour");
    let yellow = friend(&game, "Bob");
    game.use_carried(12_206, yellow);
    was_told(&game, "joined Furb of Fun");
    step(
        &game,
        "carries(12206, 0) same(kept('colours_of_magic.votes.orange'), 1)",
    );
    hears(&mut game, "Friedolin", &["status"], "orange is winning");
    hears(
        &mut game,
        "Friedolin",
        &["bonus"],
        "You have 20 bonus points",
    );
    hears(&mut game, "Friedolin", &["luck"], "Here is your figurine");
    hears(
        &mut game,
        "Friedolin",
        &["queen", "jade"],
        "do not have enough",
    );
    hears(&mut game, "Friedolin", &["chess"], "Zaoan chess box");
    hears(&mut game, "Friedolin", &["chess"], "already have");
    hears(&mut game, "Nathaniel", &["bonus"], "not of green colour");
    step(&game, "me:give(12226, 11) me:give(12227, 6)");
    hears(
        &mut game,
        "Friedolin",
        &["exchange"],
        "3 bonus points for you. You have 18 now",
    );
    step(&game, "same(me:carries(12226) + me:carries(12227), 3)");
    let mut game = again(&game, &[]);
    step(
        &game,
        "local magic = include('events/colours_of_magic') same(magic.winner(), 'orange') same(magic.points(me), 18) there('Friedolin', 0)",
    );
    assert!(sculpts(&mut game));
    // The violet one: only some monsters teach more.
    step(
        &game,
        "kept('colours_of_magic.votes.violet', 5) kept('colours_of_magic.until', time() + 1000)",
    );
    let game = again(&game, &[]);
    step(
        &game,
        "same(include('events/colours_of_magic').winner(), 'violet')",
    );
    assert_eq!(rate(&game), 100);
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn golems_a_bridge_and_a_giant_cake() {
    let mut game = during(&["A Piece of Cake"]);
    let (complaints, _guard) = Complaints::listen();
    // The next full hour that is not the one of the server save.
    let ahead = game.number(
        "(function() local save, now = tonumber(setting('globalServerSaveTime'):match('^%d+')), time()
            local ahead = 3600 - now % 3600 + 60 if date('*t', now + ahead).hour == save then ahead = ahead + 3600 end return ahead end)()",
    );
    game.later(u32::try_from(ahead).unwrap());
    game.wait(20_000);
    step(
        &game,
        "assert(count('Cake Golem') >= 90, count('Cake Golem'))
        for _, name in ipairs({ 'Benny', 'Biff', 'Brian', 'Balduin', 'Billy' }) do there(name .. ' The Baker', 1) end
        kept('piece_of_cake.golems', 0) -- some may have walked into one already
        for index, city in ipairs(include('events/piece_of_cake').cities) do world.creatures_named('Cake Golem')[index]:teleport(city.grille) end",
    );
    game.wait(100);
    step(
        &game,
        "same(kept('piece_of_cake.golems'), 5) me:give(12143, 7)",
    );
    hears(
        &mut game,
        "Billy The Baker",
        &["deliver"],
        "These 7 will help",
    );
    hears(
        &mut game,
        "Billy The Baker",
        &["mass"],
        "So far 7 of the 200",
    );
    hears(
        &mut game,
        "Billy The Baker",
        &["base"],
        "So far 5 of the 200",
    );
    step(
        &game,
        "carries(12143, 0) kept('piece_of_cake.mass', 200) kept('piece_of_cake.golems', 200)",
    );
    game.later(600);
    game.wait(20_000);
    step(
        &game,
        "there('Cake Golem', 0) for y = 32053, 32058 do assert(has(12112, 33303, y, 7), 'no bridge') end
        string.pieces = {} for _, place in ipairs(world.between(at(33283, 32067, 7), at(33334, 32108, 7))) do
            local tile = world.tile(place) if tile and tile:item(12085) then table.insert(string.pieces, place) end
        end assert(#string.pieces > 20, #string.pieces)",
    );
    let piece = Position::new(
        u16::try_from(game.number("string.pieces[1].x")).unwrap(),
        u16::try_from(game.number("string.pieces[1].y")).unwrap(),
        7,
    );
    game.stand_beside(piece);
    let before = game.number("me:food_left()");
    game.use_at(piece, 12_085, UseOn::Itself { window: 1 });
    assert_eq!(game.number("me:food_left()") - before, 240);
    assert!(!game.types_at(piece).contains(&12_085));
    // Not all of it was eaten: it grows back, and nobody stays.
    game.later(1_800);
    game.wait(20_000);
    assert!(game.types_at(piece).contains(&12_085));
    step(
        &game,
        "is(33302, 32060, 7) same(kept('piece_of_cake.progress') or 0, 0)",
    );
    for layer in 1..=4 {
        step(
            &game,
            "for _, place in ipairs(string.pieces) do world.tile(place):item(12085):remove() end",
        );
        game.later(1_800);
        game.wait(20_000);
        assert_eq!(
            game.number("world.data('world_quest.piece_of_cake.progress')"),
            layer
        );
        assert_eq!(game.types_at(piece).contains(&12_085), layer < 4);
    }
    let before = recovers(&mut game);
    // The reward and Brutus come with the next start, with the event still on.
    assert_eq!(rate(&game), 100);
    let mut game = again(&game, &["A Piece of Cake"]);
    assert_eq!(rate(&game), 150);
    step(
        &game,
        "there('Brutus The Baker', 1) assert(has(12112, 33303, 32055, 7), 'no bridge')
        string.base = nil for _, place in ipairs(world.between(at(33283, 32067, 7), at(33334, 32108, 7))) do
            local tile = world.tile(place) for kind = 12090, 12095 do if tile and tile:item(kind) then string.base = place end end
        end assert(string.base, 'no base')
        for index, city in ipairs(include('events/piece_of_cake').cities) do me:teleport(string.base) me:teleport(city.grille) end",
    );
    was_told(&game, "You have fed 5 of 5 machines");
    hears(&mut game, "Brutus The Baker", &["one"], "three rewards");
    hears(&mut game, "Brutus The Baker", &["backpack"], "Here it is");
    hears(
        &mut game,
        "Brutus The Baker",
        &["cabinet"],
        "already got a reward",
    );
    hears(
        &mut game,
        "Brutus The Baker",
        &["cupcake", "lemon"],
        "Enjoy",
    );
    step(&game, "carries(20347, 1) carries(28486, 1)");
    let after = recovers(&mut game);
    assert!(
        after * 100 >= before * 118 && after * 100 <= before * 132,
        "{before} {after}"
    );
    game.later(8 * 86_400);
    game.wait(60_000);
    assert_eq!(rate(&game), 100);
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_baby_of_the_demon_mother_has_six_wishes() {
    let mut game = during(&["Demon's Lullaby"]);
    let (complaints, _guard) = Complaints::listen();
    hears(&mut game, "Demon Mother", &["baby", "yes"], "Listen to it");
    hears(&mut game, "Demon Mother", &["baby"], "already have one");
    hears(&mut game, "Demon Mother", &["return"], "not pleased yet");
    let here = game.position();
    for wish in 1..=6 {
        // Each time it wants worms, which are gone afterwards.
        step(
            &game,
            "carries(12178, 1) local quest = include('events/demons_lullaby').quest quest:set_mark(me, 'wish', 3) quest:set_mark(me, 'times', 1)",
        );
        game.use_carried(12_178, UseOn::Itself { window: 1 });
        step(&game, "carries(12179, 1)");
        game.lay(3_492, 1, here);
        let worm = UseOn::Thing {
            spot: Spot::Tile(here),
            stack: game.index_of(here, 3_492),
            type_id: 3_492,
        };
        game.place(here);
        game.use_carried(12_179, worm);
        assert!(!game.types_at(here).contains(&3_492));
        if wish < 6 {
            step(&game, "carries(12180, 1)");
            game.told();
            game.use_carried(12_180, UseOn::Itself { window: 1 });
            was_told(&game, "fast asleep");
            game.later(20 * 3_600 + 1);
            game.use_carried(12_180, UseOn::Itself { window: 1 });
        }
    }
    step(
        &game,
        "carries(12181, 1) kept('demons_lullaby.progress', 499)",
    );
    hears(&mut game, "Demon Mother", &["return"], "Take this doll");
    step(
        &game,
        "carries(12181, 0) same(kept('demons_lullaby.progress'), 500)",
    );
    let game = again(&game, &[]);
    assert_eq!(rate(&game), 150);
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn cities_are_raided_and_visitors_come() {
    let mut game = during(&[
        "April's Fools",
        "Flower Month",
        "Tibia Anniversary",
        "Spring into Life",
        "Christmas",
        "New Year",
        "Valentine's Day",
        "Hot Cuisine",
    ]);
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "there('Santa Claus', 15) there('Rosemarie', 1) there('Ned Nobel', 1) there('Valentina', 1) there('Jean Pierre', 1)
        assert(count('Dragon Hatchling') >= 8, count('Dragon Hatchling')) assert(has(24414, 32300, 32261, 7), 'no table')",
    );
    // Late in the day, the next is the first one of tomorrow.
    let ahead = game.number(
        "(function() local plans = include('events/cities').order(time(), { Rathleton = true }) for _, plan in ipairs(plans) do if plan.starts > time() + 60 then return plan.starts - time() + 1 end end return plans[1].starts + 86400 - time() + 1 end)()",
    );
    game.later(u32::try_from(ahead).unwrap());
    game.wait(20_000);
    for _ in 0..6 {
        game.wait(60_000);
    }
    step(
        &game,
        "assert(count('Undead Jester') >= 48, count('Undead Jester'))",
    );
    game.wait(3_600_000);
    step(&game, "there('Undead Jester', 0)");
    // The dryads come at no fixed hour.
    let mut dryads = 0;
    for _ in 0..12 {
        game.wait(30 * 60_000);
        dryads = dryads.max(game.number("#world.creatures_named('Dryad')"));
    }
    assert!(dryads >= 24, "{dryads}");
    // The thirtieth rag begins the party.
    step(
        &game,
        "world.set_data('tibia_anniversary.rags', 29) me:give(24415)",
    );
    let table = Position::new(32_300, 32_261, 7);
    game.stand_beside(table);
    assert_eq!(rate(&game), 100);
    game.use_with(24_415, table, 24_414);
    assert_eq!(rate(&game), 115);
    step(
        &game,
        "carries(24415, 0) assert(count('Pinata Dragon') > 60, count('Pinata Dragon')) same(world.data('tibia_anniversary.rags'), 0)",
    );
    game.wait(3_600_000);
    assert_eq!(rate(&game), 100);
    step(&game, "there('Pinata Dragon', 0)");
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_boat_only_sails_to_the_perchts_in_its_time() {
    let find = "local function boat(number) for x = 32280, 32360 do for y = 31080, 31140 do local tile = world.tile(at(x, y, 7)) for _, item in ipairs(tile and tile:items() or {}) do if item:action_id() == number then return item, x, y end end end end error('no boat') end ";
    let mut game = during(&["Winterlight Solstice"]);
    let (complaints, _guard) = Complaints::listen();
    let sail = |game: &mut Game| {
        let place = |axis: &str| {
            let source =
                format!("(function() {find} local _, x, y = boat(35744) return {axis} end)()");
            u16::try_from(game.number(&source)).unwrap()
        };
        let boat = Position::new(place("x"), place("y"), 7);
        let kind = u16::try_from(game.number(&format!(
            "(function() {find} return (boat(35744)):type() end)()"
        )));
        game.stand_beside(boat);
        game.told();
        game.use_at(boat, kind.unwrap(), UseOn::Itself { window: 1 });
    };
    sail(&mut game);
    step(
        &game,
        "is(33776, 31111, 7) me:set_speed(400) go(33790, 31105, 9)",
    );
    game.live(2_000);
    super::feaster_of_souls::walk(&mut game, kinetix_core::Direction::South);
    step(&game, "is(33808, 31090, 9)");
    let mut game = again(&game, &[]);
    sail(&mut game);
    was_told(&game, "only sails during");
    step(&game, "go(33776, 31111, 7)");
    assert!(game.engine.login(game.player, game.now));
    step(&game, "is(32326, 31105, 7)");
    content(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn mini_changes_open_their_ways() {
    let mut game = during(&[]);
    let (complaints, _guard) = Complaints::listen();
    // Two who share a glade, one by night and one by day.
    step(
        &game,
        "local night = world.is_night() there('Talila', night and 1 or 0) there('Ghostly Wolf', night and 1 or 0) there('Valindara', night and 0 or 1)",
    );
    let promoted = 5;
    game.world.borrow_mut().set_vocation(game.player, promoted);
    step(
        &game,
        "assert(include('mini_changes').now('nightmare_isle'))",
    );
    for gate in [
        "Ab'Dendriel",
        "Ankrahmun",
        "Carlin",
        "Darashia",
        "Edron",
        "Kazordoon",
        "Liberty Bay",
        "Port Hope",
        "Thais",
        "Venore",
    ] {
        step(
            &game,
            &format!(
                "local gate = assert(include('mini_changes').open('fury_gate', [[{gate}]])) local way
                for x = -12, 12 do for y = -12, 12 do for z = 6, 8 do local tile = world.tile(at(gate.outside.x + x, gate.outside.y + y, z))
                    for _, item in ipairs(tile and tile:items() or {{}}) do if item:action_id() == 9710 then way = tile.position end end end end end
                assert(way, 'no gate') me:teleport(gate.outside) me:teleport(way) is(33290, 31786, 13)"
            ),
        );
    }
    step(
        &game,
        "local changes = include('mini_changes')
        for _, name in ipairs({ 'north of Ankrahmun', 'north of Darashia', 'west of Darashia' }) do assert(changes.open('nightmare_isle', name), name) end
        for _, name in ipairs({ 'Ankrahmun', 'Carlin', 'Liberty Bay' }) do
            for _, one in ipairs(world.creatures_named('Yasir')) do one:send_away() end
            assert(changes.open('oriental_trader', name), name) there('Yasir', 1) end",
    );
    let board = game.reachable(19_236, Position::new(32_210, 32_300, 6), 60);
    game.stand_beside(board);
    game.told();
    game.use_at(board, 19_236, UseOn::Itself { window: 1 });
    was_told(&game, "fury gate");
    content(&complaints);
}
