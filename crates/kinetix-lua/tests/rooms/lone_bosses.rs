// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Bosses that no lever calls: those behind the doors of the Asura Palace, on the
//! altars of Azzilon, in the spider nest and under the full moon.

use super::*;

const HELPERS: &str = "local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function there(name, amount) local found = #world.creatures_named(name) assert(found == amount, found .. ' of ' .. name) end
    local function fall(name) for _, one in ipairs(world.creatures_named(name)) do if one:exists() and one:health() > 0 then one:hurt(one:health()) end end end
    local function achieved(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return true end end return false end
    local function clear(name) for _, one in ipairs(world.creatures_named(name)) do one:vanish() end end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn begin() -> Game {
    let game = start();
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

/// One creature with that name dies at the hands of the player.
fn kill(game: &mut Game, name: &str, beside: (u16, u16, u8)) {
    let (x, y, z) = beside;
    step(
        game,
        &format!(
            "clear('{name}') go({x}, {y}, {z}) assert(world.monster('{name}', at({x}, {y}, {z}):offset(1, 0)))"
        ),
    );
    game.hit(name, 1, "COMBAT_PHYSICALDAMAGE");
    step(game, &format!("fall('{name}')"));
    game.pass(1);
}

#[test]
#[ignore = "needs the content and the map"]
fn asuri_ask_for_their_guards() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let door = Position::new(32_959, 32_679, 2);
    let knock = |game: &mut Game| game.use_at(door, 1_674, UseOn::Itself { window: 1 });
    step(&game, "go(32960, 32679, 2)");
    knock(&mut game);
    step(&game, "is(32960, 32679, 2) there('The Flaming Orchid', 0)");
    for _ in 0..3 {
        kill(&mut game, "Cave Hydra", (32_942, 32_680, 8));
    }
    kill(&mut game, "Greater Fire Elemental", (32_958, 32_675, 4));
    step(&game, "go(32960, 32679, 2)");
    knock(&mut game);
    step(&game, "is(32960, 32679, 2)");
    kill(&mut game, "Greater Fire Elemental", (32_958, 32_675, 4));
    step(&game, "go(32960, 32679, 2)");
    knock(&mut game);
    step(&game, "is(32958, 32679, 2) there('The Flaming Orchid', 1)");
    knock(&mut game);
    step(&game, "is(32960, 32679, 2)");
    game.pass(1);
    step(&game, "there('The Flaming Orchid', 0)");
    knock(&mut game);
    step(&game, "is(32960, 32679, 2)");
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn altars_call_for_ten_offerings() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    for (offer, altar, boss) in [
        (50_101, Position::new(33_770, 32_392, 8), "Malvaroth"),
        (50_054, Position::new(33_824, 32_295, 9), "Twisterror"),
        (50_055, Position::new(33_809, 32_295, 10), "Gralvalon"),
    ] {
        let Position { x, y, z } = altar;
        step(&game, &format!("go({x}, {y} + 1, {z}) me:give({offer}, 9)"));
        game.use_with(offer, altar, 49_407);
        step(
            &game,
            &format!("there('{boss}', 0) assert(me:carries({offer}) == 9) me:give({offer}, 6)"),
        );
        game.use_with(offer, altar, 49_407);
        step(
            &game,
            &format!("there('{boss}', 1) assert(me:carries({offer}) == 5) me:give({offer}, 5)"),
        );
        game.use_with(offer, altar, 49_407);
        step(
            &game,
            &format!("there('{boss}', 1) assert(me:carries({offer}) == 10) clear('{boss}')"),
        );
    }
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn mamma_longlegs_falls_three_times() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "assert(include('mini_changes').open('spider_nest', 'Venore')) there('Mamma Longlegs', 1)",
    );
    for _ in 0..3 {
        step(&game, "assert(not achieved('Nestling'))");
        kill(&mut game, "Mamma Longlegs", (32_749, 32_103, 7));
    }
    step(
        &game,
        "assert(achieved('Nestling')) go(32753, 32105, 7) go(32752, 32105, 7) assert(me:position().x > 32752, tostring(me:position()))",
    );
    game.pass(301);
    step(&game, "there('Mamma Longlegs', 1)");
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn kusuma_and_the_weres_of_the_full_moon() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "go(33711, 32772, 5) go(33711, 32771, 5) is(33712, 32777, 5) there('Kusuma', 1)",
    );
    step(&game, "include('quests/grimvale').is_full_moon = function() return true end
        local real = math.random math.random = function(one, two) return two and one or real(one) end there('Owin', 0)");
    game.pass(61);
    game.later(1_900);
    game.pass(61);
    step(
        &game,
        "there('Owin', 1) there('Ayana the Crimson Curse', 1) there('Tamru the Black', 1)",
    );
    step(
        &game,
        "include('quests/grimvale').is_full_moon = function() return false end",
    );
    game.pass(61);
    step(&game, "there('Owin', 0) there('Tamru the Black', 0)");
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}
