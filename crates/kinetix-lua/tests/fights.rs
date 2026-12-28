// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Tibiadrome and the fights that go through stages, on the real map.
#![allow(clippy::unwrap_used)]

mod common;

use common::Game;
use kinetix_core::Position;
use kinetix_game::{Creature, CreatureId, CreatureKind, Player};

const HALL: Position = Position::new(32_257, 32_203, 11);

/// Runs a script of the server with `me` and `friend` in it.
fn check(game: &Game, source: &str) {
    let source = format!(
        "local me, friend = world.player_named('Tester'), world.player_named('Friend')\n\
         local function at(x, y, z) return world.position(x, y, z) end\n{source}"
    );
    game.run(&source);
    game.engine.settle(game.now);
}

fn start(at: Position) -> Game {
    start_as(0, at)
}

fn start_as(vocation: u8, at: Position) -> Game {
    let (mut game, report) = Game::on_the_real_map();
    let left_out = report.broken.iter().chain(&report.waiting);
    let left_out: Vec<_> = left_out.filter(|it| it.contains("fights/")).collect();
    assert!(left_out.is_empty(), "{left_out:#?}");
    let id = game.player;
    enter(&mut game, id, vocation, 400);
    game.place(at);
    game.told();
    game
}

fn enter(game: &mut Game, id: CreatureId, vocation: u8, level: u32) {
    {
        let mut world = game.world.borrow_mut();
        let creature = world.creature_mut(id).unwrap();
        let player = creature.player_mut().unwrap();
        player.level = level;
        player.premium_until = u32::MAX / 2;
        world.equip(id, Vec::new());
        world.set_vocation(id, vocation);
    }
    assert!(game.engine.login(id, game.now));
    game.wait(1_000);
    game.run(
        "for _, one in ipairs(world.players()) do
            one:set_health(one:max_health())
        end",
    );
}

fn friend(game: &mut Game, at: Position) {
    let mut player = Player::default();
    player.character = 8;
    player.rank = 1;
    let mut creature = Creature::new("Friend", at, 100);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = game.world.borrow_mut().add_creature(creature);
    enter(game, id, 0, 300);
}

/// Lives through some seconds, one at a time.
fn pass(game: &mut Game, seconds: u32) {
    for _ in 0..seconds {
        game.wait(1_000);
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn a_rotation_of_the_tibiadrome_ends_once_for_each_one() {
    let mut game = start(HALL);
    friend(&mut game, HALL);
    check(
        &game,
        "local drome = include('tibiadrome')
        assert(drome.rotation() >= 141 and drome.time_left() > 0 and drome.time_left() <= 14 * 86400)
        assert(#drome.active() == 2)
        drome.beat(me, 10)
        drome.beat(friend, 10)
        local rotation = drome.rotation()
        local scores = drome.scores(rotation)
        assert(#scores == 2, #scores)
        drome.beat(me, 12)
        scores = drome.scores(rotation)
        assert(scores[1].name == 'Tester' and scores[1].level == 12)
        assert(me:data('totals.drome_score') == 12)
        assert(drome.level(me) == 12 and drome.start_level(me) == 12)
        assert(drome.end_rotation() == rotation and drome.rotation() == rotation + 1)
        assert(drome.points(me) == 120 and drome.points(friend) == 100)
        assert(drome.level(me) == 0 and drome.start_level(me) == 7)
        drome.settle(me)
        drome.settle(me)
        assert(drome.points(me) == 120)
        assert(#drome.scores(rotation + 1) == 0)",
    );
    let told = game.told();
    let won = "You ranked 1 and received 120 drome points and 3 potions";
    assert!(told.iter().any(|it| it.contains(won)), "{told:?}");
}

#[test]
#[ignore = "needs the content and the map"]
fn many_in_a_rotation_get_what_their_place_is_worth() {
    let game = start(HALL);
    check(
        &game,
        "local drome = include('tibiadrome')
        local scores = {}
        for rank = 1, 120 do
            scores[rank] = { character = rank, level = 121 - rank }
        end
        local prizes = drome.prizes(scores)
        local potions, raffled = 0, 0
        for rank, prize in ipairs(prizes) do
            assert(prize.points == (121 - rank) * 10 and prize.champion == (rank <= 5))
            potions = potions + (rank <= 20 and prize.potions or 0)
            raffled = raffled + (rank > 20 and prize.potions or 0)
            assert(rank <= 20 or prize.potions <= 1)
        end
        assert(potions == 5 * 3 + 5 * 2 + 10, potions)
        assert(raffled == 20, raffled)",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn drome_points_buy_all_or_nothing() {
    let game = start(HALL);
    check(
        &game,
        "local drome = include('tibiadrome')
        local badge, phant = drome.reward_in('an Arena Badge Replica please'), drome.reward_in('phant')
        assert(badge.price == 250 and phant.price == 8000)
        assert(select(2, drome.buy(me, badge)) == 'points')
        drome.add_points(me, 100000)
        assert(drome.buy(me, badge) and drome.points(me) == 99750)
        assert(drome.buy(me, phant) and drome.points(me) == 91750)
        assert(select(2, drome.buy(me, phant)) == 'owned' and drome.points(me) == 91750)
        local lion = drome.reward_in('lion of war')
        assert(drome.buy(me, lion) and me:has_outfit('Lion of War'))
        assert(select(2, drome.buy(me, lion)) == 'owned')",
    );
    // All but three of the places there are in the inbox.
    game.engine
        .run_old(
            "test",
            "local inbox = Player('Tester'):getStoreInbox()
            for _ = 1, 5000 - 3 - #inbox:getItems() do assert(inbox:addItem(3043, 1)) end",
        )
        .unwrap();
    check(
        &game,
        "local drome = include('tibiadrome')
        local badge, before = drome.reward_in('arena badge replica'), drome.points(me)
        for _ = 1, 3 do assert(drome.buy(me, badge)) end
        assert(select(2, drome.buy(me, badge)) == 'room')
        assert(drome.points(me) == before - 750, drome.points(me))",
    );
    game.told();
}

#[test]
#[ignore = "needs the content and the map"]
fn a_wave_of_the_tibiadrome_is_fought() {
    // An elite knight, as others would not live long enough.
    let mut game = start_as(8, HALL);
    friend(&mut game, HALL);
    let id = game.player;
    let lever = Position::new(32_257, 32_202, 11);
    let itself = kinetix_game::UseOn::Itself { window: 0 };
    // Everything that may go wrong at once.
    check(
        &game,
        "include('tibiadrome').choose_modifiers({ 'somersault', 'goingdown', 'corpses', 'escalated', 'lava', 'beam', 'tanked', 'sorrow', 'roots' })",
    );
    game.use_at(lever, 2_772, itself);
    let told = game.told().join("\n");
    assert!(
        told.contains("Welcome to the Tibiadrome! Starting at wave 1."),
        "{told}"
    );
    game.use_at(lever, 2_773, itself);
    pass(&mut game, 8);
    check(
        &game,
        "local arena = {}
        assert(me:position().y < 32197, tostring(me:position()))
        assert(friend:position() == at(32257, 32203, 11))
        for _, one in ipairs(world.around(at(32255, 32182, 11), 20)) do
            if one:is_monster() then arena[#arena + 1] = one end
        end
        assert(#arena == 4, #arena)
        for _, one in ipairs(arena) do assert(one:max_health() >= 750 * 1.039 - 1) end
        -- One by itself may never be seen by them.
        for _, one in ipairs(arena) do one:teleport(one:free_place(me:position(), 3)) end
        friend:teleport(at(32255, 32187, 11))",
    );
    // Marked fields, seeds and blows for a while. One of its level would fall.
    let (mut told, mut blows) = (String::new(), 0);
    for _ in 0..45 {
        game.live(1_000);
        told += &game.told().join("\n");
        let world = game.world.borrow();
        let me = world.creature(id).unwrap();
        assert!(me.position().y < 32_197, "{told}");
        blows += u32::from(me.health() < me.max_health());
        drop(world);
        check(&game, "me:set_health(me:max_health())");
    }
    assert!(blows > 3, "{blows} blows");
    assert!(
        told.contains("Wave 1! Defeat all creatures within 120 seconds."),
        "{told}"
    );
    check(
        &game,
        "for _, one in ipairs(world.around(at(32255, 32182, 11), 20)) do
            if one:is_monster() then one:hurt(one:health()) end
        end",
    );
    pass(&mut game, 2);
    let told = game.told().join("\n");
    assert!(told.contains("Wave 1 beaten!"), "{told}");
    check(
        &game,
        "local drome = include('tibiadrome')
        assert(drome.level(me) == 1 and drome.start_level(me) == 1)
        me:teleport(at(32256, 32204, 11))",
    );
    pass(&mut game, 1);
    let told = game.told().join("\n");
    assert!(
        told.contains(
            "Your drome level is 1 and your starting level is 0. You can enter again in 1 hour."
        ),
        "{told}"
    );
    check(
        &game,
        "assert(me:health() == me:max_health(), me:health() .. ' of ' .. me:max_health())
        assert(include('tibiadrome').wait_left(me) > 3500)",
    );
    game.stand_beside(lever);
    game.use_at(lever, 2_773, itself);
    let told = game.told().join("\n");
    assert!(told.contains("Tester has to wait 1 hour before"), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn every_reward_for_drome_points_arrives() {
    let game = start(HALL);
    check(
        &game,
        "local drome = include('tibiadrome')
        drome.add_points(me, 1000000)
        for _, reward in ipairs(drome.rewards) do
            assert(drome.buy(me, reward), reward.name)
        end",
    );
    game.engine
        .run_old(
            "test",
            "local count = #Player('Tester'):getStoreInbox():getItems()
            assert(count == 16, count)",
        )
        .unwrap();
}

#[test]
#[ignore = "needs the content and the map"]
fn who_falls_in_the_tibiadrome_does_not_die() {
    let mut game = start(HALL);
    let itself = kinetix_game::UseOn::Itself { window: 0 };
    game.use_at(Position::new(32_257, 32_202, 11), 2_772, itself);
    check(&game, "me:hurt(me:health() + 10)");
    game.wait(100);
    let told = game.told().join("\n");
    assert!(
        told.contains("You have been defeated in the Tibiadrome."),
        "{told}"
    );
    check(
        &game,
        "assert(me:position() == at(32256, 32204, 11) and me:health() == me:max_health())",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn doctor_marrow_lets_the_monster_out() {
    let mut game = start(Position::new(33_836, 32_594, 12));
    check(
        &game,
        "local here = me:position()
        world.boss_room_of('The Monster'):begin({ me }, { here })",
    );
    pass(&mut game, 1);
    let doctor = "local it
        for _, one in ipairs(Game.getSpectators(Position(33838, 32591, 12), false, false, 10, 10, 10, 10)) do
            if one:getName() == 'Doctor Marrow' then it = one end
        end\n";
    let strike =
        "doTargetCombatHealth(Player('Tester'), it, COMBAT_FIREDAMAGE, -900, -900, CONST_ME_NONE)";
    let whole = "assert((it:getHealth() == it:getMaxHealth()) ==";
    game.engine
        .run_old(
            "test",
            &format!("{doctor}{strike} {whole} true, 'it cannot be hurt yet')"),
        )
        .unwrap();
    check(
        &game,
        "assert(#world.creatures_named('Antenna') == 4)
        local doctor, monster = world.creatures_named('Doctor Marrow')[1], world.creatures_named('The Monster')[1]
        assert(monster:icon('the-monster') == 20)
        assert(world.tile(at(33844, 32591, 12)):item(2184))
        for _, antenna in ipairs(world.creatures_named('Antenna')) do antenna:hurt(antenna:health()) end",
    );
    pass(&mut game, 1);
    game.engine
        .run_old(
            "test",
            &format!("{doctor}{strike} {whole} false, 'now it can')"),
        )
        .unwrap();
    check(&game, "world.create(42075, 1, at(33843, 32591, 12))");
    pass(&mut game, 11);
    check(
        &game,
        "assert(#world.creatures_named('Alchemist Container') > 5)
        local monster = world.creatures_named('The Monster')[1]
        monster:teleport(at(33843, 32591, 12))
        assert(monster:icon('the-monster') == 19, monster:icon('the-monster'))",
    );
    // At half of its health it flees and the way is open.
    let half = "it:addHealth(it:getMaxHealth() / 2 + 10 - it:getHealth())";
    game.engine
        .run_old("test", &format!("{doctor}{half} {strike}"))
        .unwrap();
    pass(&mut game, 1);
    check(
        &game,
        "assert(#world.creatures_named('Doctor Marrow') == 0 and not world.tile(at(33844, 32591, 12)):item(2184))
        me:teleport(at(33810, 32587, 12))",
    );
    pass(&mut game, 2);
    check(
        &game,
        "assert(#world.creatures_named('The Monster') == 0, 'nobody is left there')",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn brain_head_wakes_as_somebody_comes_in() {
    let portal = Position::new(31_969, 32_325, 10);
    let mut game = start(Position::new(31_972, 32_325, 10));
    game.place(portal);
    pass(&mut game, 1);
    check(
        &game,
        "assert(me:position():distance(at(31963, 32324, 10)) <= 1, tostring(me:position()))
        assert(#world.creatures_named('Brain Head') == 1 and #world.creatures_named('Cerebellum') == 8)
        assert(me:boss_wait_left('Brain Head') > 35000)",
    );
    friend(&mut game, Position::new(31_973, 32_325, 10));
    pass(&mut game, 30);
    check(&game, "friend:teleport(at(31969, 32324, 10))");
    let told = game.told().join("\n");
    assert!(
        told.contains("There's already someone fighting with Brain Head."),
        "{told}"
    );
    pass(&mut game, 272);
    check(
        &game,
        "assert(#world.creatures_named('Brain Head') == 0)
        assert(me:position():distance(at(31971, 32325, 10)) <= 1, tostring(me:position()))",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn timira_waits_behind_two_rooms() {
    let mut game = start(Position::new(33_790, 32_688, 10));
    check(
        &game,
        "local here = me:position()
        world.boss_room_of('Timira the Many-Headed'):begin({ me }, { here })",
    );
    pass(&mut game, 9);
    check(
        &game,
        "assert(#world.creatures_named('Rogue Naga') == 3 and #world.creatures_named('Corrupt Naga') == 3)
        assert(world.tile(at(33798, 32689, 10)):item(39269))
        assert(me:give(39244) and me:give(39244))",
    );
    let broken = Position::new(33_798, 32_689, 10);
    game.stand_beside(broken);
    for _ in 0..2 {
        game.work_on(39_244, broken, 39_269);
    }
    check(
        &game,
        "assert(world.tile(at(33798, 32689, 10)):item(39268), 'the water is whole')
        assert(world.tile(at(33787, 32699, 10)):item(35500) and world.tile(at(33789, 32699, 10)):item(39390))
        assert(me:carries(39242) == 2)",
    );
    let itself = kinetix_game::UseOn::Itself { window: 0 };
    let chest = Position::new(33_789, 32_699, 10);
    game.stand_beside(chest);
    game.told();
    game.use_at(chest, 39_390, itself);
    game.use_at(chest, 39_390, itself);
    let told = game.told().join("\n");
    assert!(
        told.contains("You have found a") && told.contains("The chest is empty."),
        "{told}"
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn the_magma_bubble_goes_through_its_stages() {
    let mut game = start(Position::new(33_654, 32_907, 15));
    check(
        &game,
        "local here = me:position()
        world.boss_room_of('Magma Bubble'):begin({ me }, { here })",
    );
    pass(&mut game, 4);
    check(
        &game,
        "assert(#world.creatures_named('The End of Days') == 3 and #world.creatures_named('Magma Crystal') == 3)
        local one = world.creatures_named('The End of Days')[1]
        one:set_health(math.floor(one:max_health() / 2) + 1)
        for _, crystal in ipairs(world.creatures_named('Magma Crystal')) do crystal:hurt(crystal:health()) end",
    );
    pass(&mut game, 6);
    check(
        &game,
        "local all = world.creatures_named('The End of Days')
        assert(#all == 8, #all)
        for _, one in ipairs(all) do one:hurt(one:health()) end",
    );
    pass(&mut game, 6);
    check(
        &game,
        "assert(#world.creatures_named('Magma Bubble') == 1)
        world.create(39232, 1, at(33655, 32907, 15))
        me:teleport(at(33655, 32907, 15))
        assert(me:icon('magma-bubble') == 5, tostring(me:icon('magma-bubble')))
        me:teleport(at(33640, 32894, 15))",
    );
    pass(&mut game, 2);
    check(
        &game,
        "assert(me:health() == me:max_health() and me:icon('magma-bubble') == 3)",
    );
    pass(&mut game, 3);
    check(
        &game,
        "assert(me:health() < me:max_health() / 2)
        me:set_health(me:max_health())
        me:teleport(at(33654, 32907, 15))
        local bubble = world.creatures_named('Magma Bubble')[1]
        bubble:hurt(bubble:health())",
    );
    pass(&mut game, 1);
    let told = game.told().join("\n");
    assert!(
        told.contains("has been defeated. You have 60 seconds"),
        "{told}"
    );
    pass(&mut game, 61);
    check(
        &game,
        "assert(me:position():distance(at(33659, 32897, 14)) <= 1 and not me:icon('magma-bubble'))",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn the_inferno_asks_for_two_minutes() {
    let mut game = start(Position::new(34_012, 31_048, 9));
    let demons = "local function demons()
        local count = 0
        for _, one in ipairs(world.around(at(34015, 31065, 9), 34)) do
            if one:is_monster() and (one:name() == 'Brachiodemon' or one:name() == 'Infernal Phantom') and at(34015, 31065, 9):distance(one:position()) <= 30
                and one:position().y >= 31053 and one:position().y <= 31077 then count = count + 1 end
        end
        return count
    end\n";
    game.place(Position::new(34_012, 31_049, 9));
    check(&game, "me:teleport(at(34012, 31056, 9))");
    pass(&mut game, 4);
    check(&game, &format!("{demons}assert(demons() == 12, demons())"));
    pass(&mut game, 10);
    check(&game, &format!("{demons}assert(demons() == 24, demons())"));
    pass(&mut game, 108);
    check(&game, &format!("{demons}assert(demons() == 0, demons())"));
    pass(&mut game, 5);
    check(
        &game,
        "assert(me:position():distance(at(34009, 31083, 9)) <= 1, tostring(me:position()))",
    );
    // Whoever was in there rests for three minutes before going in again.
    let enter = "me:teleport(at(34012, 31048, 9)) me:teleport(at(34012, 31049, 9))";
    let is_at =
        |y| format!("{enter} assert(me:position() == at(34012, {y}, 9), tostring(me:position()))");
    check(&game, &is_at(31_048));
    pass(&mut game, 181);
    check(&game, &is_at(31_049));
}
