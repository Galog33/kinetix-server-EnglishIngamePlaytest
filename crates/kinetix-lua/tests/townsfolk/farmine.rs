// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The New Frontier, told by the people of Farmine and Zao, and what the tribe
//! and the orcs ask for afterwards.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function q(name, value) name = 'U8_54.TheNewFrontier.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end
    local function s(name, value) name = 'U8_54.UnnaturalSelection.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end
    local function u(name, value) name = 'U8_54.AnUneasyAlliance.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end ";

impl Game {
    fn told_by(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }

    /// Asks for something and tells how far that leads.
    fn reaches(&mut self, name: &str, words: &[&str], step: u32) {
        self.ask(name, words);
        self.told_by(&format!(
            "assert(q('Questline') == {step}, '{name}: ' .. q('Questline'))"
        ));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn the_new_frontier_from_ongulf_and_back() {
    let mut game = strong();
    let mission: &[&str] = &["mission"];
    let ongulf = "Ongulf";
    game.hears(ongulf, mission, "the {long} story or the {short} version");
    game.hears(ongulf, &["project", "long"], "After centuries");
    game.reaches(ongulf, &["project", "short", "mission"], 1);
    game.reaches(ongulf, mission, 1);
    game.told_by("q('Questline', 2)");
    game.reaches(ongulf, mission, 3);
    game.reaches(ongulf, mission, 4);

    game.gold(100);
    game.hears("Melfar", &["flask"], "out of stock");
    game.reaches("Melfar", &["mission", "yes"], 5);
    game.check("assert(me:carries(9843) == 1)");
    game.hears("Melfar", &["flask", "yes"], "Here you go");
    game.hears("Melfar", &["flask", "yes"], "enough gold");
    game.check("assert(me:carries(9843) == 2)");
    game.told_by("q('Mission02.Beaver1', 1) q('Mission02.Beaver2', 1)");
    game.reaches("Melfar", mission, 5);
    game.told_by("q('Mission02.Beaver3', 1)");
    game.reaches("Melfar", mission, 6);

    game.reaches(ongulf, mission, 7);
    game.reaches(ongulf, mission, 8);
    game.reaches("Lazaran", &["mission", "peace"], 9);
    game.reaches(ongulf, mission, 10);
    game.reaches(ongulf, mission, 11);
    game.told_by("q('Questline', 12)");
    game.reaches(ongulf, mission, 13);
    game.reaches(ongulf, mission, 14);

    // A failure, a word too soon, the gift and another chance.
    for (name, quest, wrong, bribe, right) in [
        ("Leeland", "Leeland", "threaten", 10_028, "reason"),
        ("Angus", "Angus", "plea", 10_011, "threaten"),
        ("Wyrdin", "Wyrdin", "impress", 10_025, "bluff"),
        ("Telas", "Telas", "bluff", 10_027, "plea"),
        ("Humgolf", "Humgolf", "impress", 10_026, "threaten"),
        ("King Tibianus", "KingTibianus", "bluff", 10_009, "flatter"),
    ] {
        let state = |game: &Game, state: u32| {
            game.told_by(&format!(
                "assert(q('Mission05.{quest}') == {state}, '{name} ' .. q('Mission05.{quest}'))"
            ));
        };
        let hail = if quest == "KingTibianus" {
            "hail king"
        } else {
            "hi"
        };
        let npc = game.npc(name);
        game.visit(npc);
        game.talk(hail);
        game.talk(right);
        state(&game, 1);
        game.talk("farmine");
        game.talk(wrong);
        state(&game, 2);
        game.talk("farmine");
        game.talk(right);
        state(&game, 2);
        game.talk("farmine");
        game.talk("yes");
        state(&game, 2);
        game.bring(bribe, 1);
        game.talk("farmine");
        game.talk("yes");
        state(&game, 1);
        game.check(&format!("assert(me:carries({bribe}) == 0)"));
        game.talk(right);
        state(&game, 3);
        game.talk("bye");
        if quest == "Telas" {
            game.reaches(ongulf, mission, 14);
        }
    }
    game.reaches(ongulf, mission, 15);
    game.reaches(ongulf, mission, 16);

    game.reaches("Curos", &["mission", "prove", "test"], 17);
    game.told_by("q('Questline', 18)");
    game.reaches("Curos", mission, 19);
    game.reaches(ongulf, mission, 20);
    game.reaches(ongulf, mission, 21);
    game.told_by("q('Questline', 23)");
    game.hears("Zurak", &["trip"], "You need permission");
    game.reaches("Ztiss", &["guezt", "offer", "work", "yes"], 23);
    game.reaches("Ztiss", &["guezt", "offer", "work", "yes", "yes"], 24);
    game.ask("Zurak", &["trip", "yes"]);
    game.check("local to = me:position() assert(to == world.position(33102, 31056, 7) or to == world.position(33158, 31227, 7), tostring(to))");
    game.reaches("Chrak", &["battle", "yes"], 25);
    game.told_by("assert(q('Mission09.ArenaDoor') == 1) q('Questline', 27)");
    game.reaches("Chrak", mission, 28);
    game.reaches(ongulf, mission, 29);
    game.told_by("assert(q('Mission10.1') == 2 and q('Mission10.MagicCarpetDoor') == 1)");
    game.reaches(ongulf, mission, 29);
}

#[test]
#[ignore = "needs the content and the map"]
fn what_the_tribe_and_the_orcs_want() {
    let mut game = strong();
    let at = |game: &Game, step: u32| {
        game.told_by(&format!("assert(s('Questline') == {step}, s('Questline'))"));
    };
    let lazaran = "Lazaran";
    game.ask(lazaran, &["help", "yes", "mission", "yes"]);
    at(&game, 0);
    game.told_by("q('Mission03', 3) q('Questline', 10)");
    game.ask(lazaran, &["help", "yes", "mission", "yes"]);
    at(&game, 1);
    game.hears(lazaran, &["mission", "yes"], "do not have it");
    game.bring(10_159, 1);
    game.ask(lazaran, &["mission", "yes"]);
    at(&game, 2);
    game.ask(lazaran, &["mission", "yes"]);
    at(&game, 3);
    game.hears(lazaran, &["mission", "yes"], "not seen all");
    game.told_by("s('Mission02', 12)");
    game.ask(lazaran, &["mission", "yes"]);
    at(&game, 4);
    game.ask(lazaran, &["mission", "yes"]);
    at(&game, 5);
    game.told_by("assert(me:carries(10159) == 0) s('Questline', 13)");
    game.ask(lazaran, &["mission"]);
    at(&game, 14);
    game.hears(lazaran, &["mission", "yes"], "brown strange water");
    game.old("me:addItem(3465, 3)");
    game.ask(lazaran, &["mission", "yes"]);
    at(&game, 15);
    game.check("assert(me:carries(10198) == 1 and me:carries(3465) == 0)");

    let alliance = |game: &Game, step: u32| {
        game.told_by(&format!("assert(u('Questline') == {step}, u('Questline'))"));
    };
    game.ask("Curos", &["mission"]);
    alliance(&game, 0);
    game.told_by("q('Mission06', 5)");
    game.ask("Curos", &["mission"]);
    alliance(&game, 1);
    game.ask("Curos", &["mission"]);
    alliance(&game, 1);
    game.told_by("u('QuestDoor', 1)");
    game.ask("Curos", &["mission"]);
    alliance(&game, 2);
    game.ask("Curos", &["mission"]);
    alliance(&game, 3);
    game.told_by("u('Questline', 4)");
    game.ask("Curos", &["mission"]);
    alliance(&game, 5);
    game.check("assert(me:carries(10217) == 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn wyrdin_wants_the_notes_of_timothy() {
    let mut game = strong();
    let way = "U8_4.InServiceOfYalahar.TheWayToYalahar";
    game.ask("Wyrdin", &["mission"]);
    game.check(&format!("assert(me:quest('{way}') == 0)
        me:set_quest('U7_6.ExplorerSociety.QuestLine', 5) me:set_quest('U7_6.ExplorerSociety.JoiningTheExplorers', 5)"));
    game.hears("Wyrdin", &["mission"], "Liberty Bay");
    game.check(&format!(
        "assert(me:quest('{way}') == 1) me:set_quest('{way}', 2)"
    ));
    game.gold(0);
    game.hears("Wyrdin", &["research", "yes"], "do not have them");
    game.bring(9_171, 1);
    game.hears("Wyrdin", &["notes", "yes"], "500 gold pieces");
    game.check(&format!(
        "assert(me:quest('{way}') == 3 and me:carries(9171) == 0)"
    ));
    game.old("assert(me:getMoney() == 500)");
}
