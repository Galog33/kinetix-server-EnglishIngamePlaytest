// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fee of the barbarian arena and the net of the talking rock.

use super::classics::strong;
use super::*;

#[test]
#[ignore = "needs the content and the map"]
fn arena_fee() {
    let mut game = strong();
    game.live(45_000);
    let told = |game: &Game, name: &str, value: i32| {
        game.check(&format!(
            "local is = me:quest('U8_0.BarbarianArena.{name}') assert(is == {value}, '{name} ' .. is)"
        ));
    };
    game.check(
        "me:set_quest('U8_0.BarbarianTest.Questline', 7)
        for _, name in ipairs({ 'Arena', 'PitDoor' }) do me:set_quest('U8_0.BarbarianArena.' .. name, 0) end
        me:take(3031, me:carries(3031)) me:take(3035, me:carries(3035)) me:take(3043, me:carries(3043))",
    );
    game.hears("Halvar", &["fight"], "barbarian test");
    game.check("me:set_quest('U8_0.BarbarianTest.Questline', 8)");
    game.old("Player('Tester'):setBankBalance(0)");
    game.hears("Halvar", &["fight"], "is 1000 gold");
    game.hears("Halvar", &["fight", "no"], "Come back");
    game.hears("Halvar", &["fight", "yes"], "not have enough money");
    told(&game, "PitDoor", 0);
    game.old("Player('Tester'):setBankBalance(6500)");
    game.hears("Halvar", &["pit", "yes"], "As you wish");
    told(&game, "PitDoor", 1);
    told(&game, "Arena", 1);
    told(&game, "QuestLogGreenhorn", 1);
    game.old(
        "assert(Player('Tester'):getBankBalance() == 5500, Player('Tester'):getBankBalance())",
    );
    game.hears("Halvar", &["fight"], "already paid");
    game.check("me:set_quest('U8_0.BarbarianArena.PitDoor', 0) me:set_quest('U8_0.BarbarianArena.Arena', 2)");
    game.hears("Halvar", &["challenge", "yes"], "As you wish");
    game.old("assert(Player('Tester'):getBankBalance() == 500, Player('Tester'):getBankBalance())");
    game.check("me:set_quest('U8_0.BarbarianArena.PitDoor', 0) me:set_quest('U8_0.BarbarianArena.Arena', 4)");
    game.hears("Halvar", &["arena"], "all {difficulty levels}");
}

#[test]
#[ignore = "needs the content and the map"]
fn rock_and_its_net() {
    let mut game = strong();
    game.live(45_000);
    game.hears("Alternative Rock", &["help", "no"], "stay");
    game.hears("Alternative Rock", &["help", "yes"], "Take this soul net");
    game.check("assert(me:carries(14020) == 1)");
    game.hears("Alternative Rock", &["help", "yes"], "already have a net");
    game.check("assert(me:carries(14020) == 1)");
}
