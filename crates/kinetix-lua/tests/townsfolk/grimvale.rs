// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who asks for help against the were-sickness, and against the hyaenas.

use super::classics::strong;
use super::*;

const NUMBERS: &str = "local B = 'U10_80.GrimvaleQuest.'
    local function q(name, value) me:set_quest(B .. name, value) end
    local function told(value, name) assert(me:quest(B .. name) == value, name .. ' ' .. me:quest(B .. name)) end ";

fn check(game: &Game, source: &str) {
    game.deed(&format!("{NUMBERS}{source}"));
}

fn say(game: &mut Game, words: &str, expected: &str) {
    let said = game.talk(words).join(" ");
    assert!(said.contains(expected), "{words}: {said}");
}

fn meet(game: &mut Game, name: &str) {
    game.talk("bye");
    let npc = game.npc(name);
    game.visit(npc);
    game.talk("hi");
}

#[test]
#[ignore = "needs the content and the map"]
fn maeryn_needs_blossoms() {
    let mut game = strong();
    meet(&mut game, "Maeryn");
    say(&mut game, "nightshade", "bring more");
    check(&game, "told(1, 'Moon') me:hand(22082, 3)");
    say(&mut game, "nightshade", "Would you give me yours");
    say(&mut game, "yes", "Thank you");
    check(&game, "told(1, 'Blossoms') carries(22082, 0)");
    say(&mut game, "nightshade", "killed 0 of 50");
    check(&game, "q('Beasts', 50)");
    say(&mut game, "nightshade", "will be open for you");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_curse_is_told_from_edron_to_cormaya() {
    let mut game = strong();
    check(&game, "q('Moon', 2)");
    meet(&mut game, "Milos");
    say(&mut game, "curse", "only have to deal with it in theory");
    meet(&mut game, "Daniel Steelsoul");
    say(&mut game, "curse", "Will you help us");
    say(&mut game, "yes", "Ask Milos");
    meet(&mut game, "Milos");
    say(&mut game, "curse", "find my {notes}");
    say(&mut game, "notes", "not all of my notes");
    check(
        &game,
        "for _, note in ipairs({ 27372, 27371, 27443, 27370 }) do me:hand(note) end",
    );
    say(&mut game, "notes", "Now I remember");
    check(
        &game,
        "told(3, 'Spread') carries(27372, 0) carries(27370, 0) carries(27464, 1) carries(27465, 1)",
    );
    say(&mut game, "curse", "First the blossoms");
    check(&game, "carries(27465, 1) me:take(27465, 1)");
    say(&mut game, "curse", "You lost the blossoms");
    check(&game, "carries(27465, 1)");
    meet(&mut game, "Daniel Steelsoul");
    say(&mut game, "potion", "Did you make the cure");
    check(&game, "me:hand(27461)");
    say(&mut game, "potion", "great deed for Edron");
    check(&game, "told(4, 'Spread') carries(27461, 0)");
    meet(&mut game, "Yoem");
    say(&mut game, "curse", "taints our water");
    say(&mut game, "curse", "Did you find the spot");
    check(&game, "told(5, 'Spread') q('Spread', 6)");
    say(&mut game, "curse", "Magical statues");
    meet(&mut game, "Milos");
    say(&mut game, "curse", "golden symbol of Suon");
    check(
        &game,
        "told(8, 'Spread') carries(27499, 1) me:take(27499, 1)",
    );
    say(&mut game, "curse", "You lost the symbol");
    check(&game, "carries(27499, 1) q('Spread', 10)");
    meet(&mut game, "Yoem");
    say(&mut game, "curse", "The water is clean again");
    meet(&mut game, "Daniel Steelsoul");
    say(&mut game, "curse", "five leaders");
    say(&mut game, "curse", "Not all of the five");
    check(
        &game,
        "told(12, 'Spread') q('Spread', 13) lacks('Over the Moon')",
    );
    say(&mut game, "curse", "Take this amulet");
    check(
        &game,
        "told(14, 'Spread') carries(27565, 1) has('Over the Moon')",
    );
    say(&mut game, "curse", "no more sick people");
}

#[test]
#[ignore = "needs the content and the map"]
fn a_king_forgives_domizian() {
    let mut game = strong();
    check(&game, "q('AncientFeudShortcut', 0)");
    meet(&mut game, "Domizian");
    say(&mut game, "curse", "don't talk to strangers");
    meet(&mut game, "Daniel Steelsoul");
    say(&mut game, "lion", "Domizian knows more");
    meet(&mut game, "Domizian");
    say(&mut game, "curse", "Daniel Steelsoul sent you");
    check(
        &game,
        "told(2, 'Feud') q('Sites', 7) q('Feud', 3) DAYLIGHT = world.is_night world.is_night = function() return false end",
    );
    meet(&mut game, "A Skull");
    say(&mut game, "leader", "...");
    check(
        &game,
        "told(3, 'Feud') world.is_night = function() return true end",
    );
    say(&mut game, "undead", "who is their {leader}");
    say(&mut game, "leader", "made of our bones");
    check(&game, "told(4, 'Feud') world.is_night = DAYLIGHT");
    meet(&mut game, "Domizian");
    say(&mut game, "undead", "pact with the undead");
    meet(&mut game, "Rhargu");
    say(&mut game, "curse", "Will you bring food");
    say(&mut game, "yes", "stuff them into this cask");
    check(&game, "told(6, 'Feud') carries(33917, 1) me:take(33917, 1)");
    say(&mut game, "curse", "still hungry");
    say(&mut game, "cask", "Here is another one");
    check(
        &game,
        "carries(33917, 1) me:take(33917, 1) me:hand(33942) me:hand(12310) me:hand(33947) me:hand(9691, 5)",
    );
    say(&mut game, "curse", "will have a feast");
    check(
        &game,
        "told(7, 'Feud') carries(33942, 0) carries(12310, 0) carries(33947, 0) carries(9691, 0) carries(34017, 1) carries(33948, 1) me:take(34017, 1)",
    );
    say(&mut game, "lost torch", "take another one");
    check(&game, "carries(34017, 1) q('Feud', 8)");
    meet(&mut game, "Domizian");
    say(&mut game, "destroy", "has to be blessed");
    check(&game, "told(9, 'Feud') q('Feud', 10)");
    say(&mut game, "curse", "Kill 300 of them");
    check(&game, "q('Hyaenas', 299)");
    say(&mut game, "curse", "killed 299 of 300");
    check(&game, "q('Hyaenas', 300)");
    say(&mut game, "curse", "Take this lion ring");
    check(
        &game,
        "told(12, 'Feud') carries(34080, 1) me:take(34080, 1)",
    );
    say(&mut game, "curse", "You lost the lion ring");
    check(&game, "carries(34080, 1) q('Feud', 14)");
    meet(&mut game, "Heliodor");
    say(&mut game, "curse", "he shall be forgiven");
    check(&game, "told(15, 'Feud') has('Drama in Darama')");
    meet(&mut game, "Domizian");
    say(&mut game, "curse", "I can go home");
    check(
        &game,
        "told(16, 'Feud') told(1, 'AncientFeudShortcut') carries(34218, 1) carries(34217, 1)",
    );
    say(&mut game, "curse", "gave me back my home");
    crate::common::forgive_scripts();
}
