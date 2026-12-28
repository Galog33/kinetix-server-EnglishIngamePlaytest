// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Threatened Dreams as its people tell it, the silver of Maeryn and what the
//! rookies are given by Vascalir.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function q(name, value) name = 'U11_40.ThreatenedDreams.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end
    local function told(name, value) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function has(kind, count) assert(me:carries(kind) == count, kind .. ' x' .. me:carries(kind)) end ";

impl Game {
    fn dreams(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }
}

fn ready() -> Game {
    let mut game = strong();
    // The quests that everyone is given come little by little.
    game.live(45_000);
    game.dreams("for _, name in ipairs({ 'QuestLine', 'Mission01.1', 'Mission01.PoacherChest', 'Mission02.1', 'Mission02.KroazurKill', 'Mission02.EnfeebledCount', 'Mission02.FrazzlemawsCount', 'Mission02.FairiesCounter', 'Mission02.DarkMoonMirror', 'Mission03.1', 'Mission03.UnlikelyCouple', 'Mission03.EmptyStarlightVial', 'Mission03.DarkSunCatcher' }) do q(name, 0) end
        for number = 1, 5 do for _, light in ipairs({ 'MoonMirrorPos0', 'StarlightPos0', 'SunCatcherPos0' }) do q('Mission02.' .. light .. number, 0) end end");
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_animals_in_need() {
    let mut game = ready();
    game.hears(
        "Alkestios",
        &["mission", "yes"],
        "camp north of the Green Claw Swamps",
    );
    game.dreams("told('Mission01.1', 1) told('QuestLine', 1)");
    game.hears("Alkestios", &["mission"], "Please search out the camp");
    game.dreams("q('Mission01.PoacherChest', 1)");
    game.hears("Alkestios", &["mission"], "Ahmet in Ankrahmun");
    // Nothing is paid without the book, and only once with it.
    game.bring(3_035, 60);
    game.ask("Ahmet", &["book", "yes"]);
    game.dreams("has(3035, 60) told('Mission01.1', 1)");
    game.bring(25_235, 1);
    game.hears("Ahmet", &["book", "yes"], "I added the story");
    game.dreams("has(25235, 0) has(25239, 1) has(3035, 10) told('Mission01.1', 2)");
    game.hears("Alkestios", &["mission"], "still chasing me");
    game.dreams("q('Mission01.1', 3)");
    game.hears(
        "Alkestios",
        &["mission", "yes"],
        "circle of standing stones",
    );
    game.hears("Ikassis", &["mission", "yes"], "weep bloody tears");
    game.dreams("has(25295, 1) told('Mission01.1', 5)");
    game.hears("Ghostly Wolf", &["mission", "yes"], "Rock");
    game.dreams("told('Mission01.1', 6) q('Mission01.1', 8)");
    game.hears("Ghostly Wolf", &["mission"], "stone's mouth");
    game.dreams("told('Mission01.1', 8) q('Mission01.1', 9)");
    game.hears("Ghostly Wolf", &["mission"], "You redeemed me");
    game.ask("Ikassis", &["mission"]);
    game.dreams("told('Mission01.1', 11)");
    game.hears("A Swan", &["mission", "yes"], "thieving troll");
    game.hears("Chief Grarkharok", &["cloak"], "Tereban in Edron");
    game.dreams("told('Mission01.1', 12)");
    game.ask("Tereban", &["cloak", "yes"]);
    game.dreams("told('Mission01.1', 13) q('Mission01.1', 14)");
    game.hears("A Swan", &["mission"], "five of my feathers");
    game.bring(25_244, 5);
    game.hears("A Swan", &["mission"], "Alkestios");
    game.dreams("has(25244, 0) told('Mission01.1', 15)");
    game.hears("Alkestios", &["mission"], "arcane fae seal");
    game.dreams("told('Mission01.1', 16)");
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_feyrist_in_need() {
    let mut game = ready();
    game.hears("Maelyrra", &["mission", "yes"], "Kill two hundred");
    game.dreams("told('Mission02.1', 1) told('QuestLine', 2) q('Mission02.KroazurKill', 1) q('Mission02.EnfeebledCount', 100) q('Mission02.FrazzlemawsCount', 99)");
    game.hears("Maelyrra", &["mission", "yes"], "have to kill two hundred");
    game.dreams("told('Mission02.1', 1) q('Mission02.FrazzlemawsCount', 100)");
    game.hears("Maelyrra", &["mission", "yes", "yes"], "moon mirror");
    game.dreams(
        "told('Mission02.1', 3) q('Mission02.FairiesCounter', 5) q('Mission02.DarkMoonMirror', 1)",
    );
    game.hears("Maelyrra", &["mission", "yes", "yes"], "three vessels");
    game.dreams("told('Mission02.1', 5)");

    // The mermaid and the faun.
    game.hears("Aurita", &["mission", "yes"], "small fairy village");
    game.ask("Dancing Fairy", &["spell"]);
    game.dreams("told('Mission03.UnlikelyCouple', 2)");
    game.bring(25_782, 1);
    game.ask("Aurita", &["mission"]);
    game.dreams("has(25782, 0) told('Mission03.1', 2)");
    game.hears("Taegen", &["mission"], "raven herb");
    game.dreams("told('Mission03.1', 3)");
    game.bring(5_953, 1);
    game.ask("Taegen", &["mission", "yes"]);
    game.dreams("has(5953, 0) told('Mission03.1', 4)");
    game.hears("Aurita", &["vial"], "take the starlight vial");
    game.hears("Aurita", &["vial"], "already gave you");
    game.dreams("has(25731, 1)");
    game.hears(
        "Taegen",
        &["sun catcher", "yes"],
        "two small enchanted amethysts",
    );
    for gem in [675, 676, 677, 678] {
        game.bring(gem, 2);
    }
    game.hears(
        "Taegen",
        &["sun catcher", "yes"],
        "will craft a sun catcher",
    );
    game.hears("Taegen", &["sun catcher"], "already crafted");
    game.dreams("has(25733, 1) has(675, 0)");

    game.hears("Maelyrra", &["mission", "yes"], "sacred glade");
    game.dreams("told('Mission02.1', 6)");
    game.hears("Maelyrra", &["mission", "yes"], "respective lights");
    for full in [25_730, 25_732, 25_734] {
        game.bring(full, 1);
    }
    game.hears("Maelyrra", &["mission", "yes"], "fifteen arcane sources");
    game.dreams("told('Mission02.1', 7) for number = 1, 5 do for _, light in ipairs({ 'MoonMirrorPos0', 'StarlightPos0', 'SunCatcherPos0' }) do q('Mission02.' .. light .. number, 1) end end");
    game.hears("Maelyrra", &["mission", "yes"], "blossom bag");
    game.dreams("told('Mission02.1', 8) has(25780, 1)");

    // She is only there by day, and here it is night.
    game.old("assert(Game.createNpc('Valindara', Position(33504, 32225, 7)))");
    // A cloak takes a hundred feathers and some hours.
    game.hears("Valindara", &["cloak", "yes"], "not enough");
    game.bring(26_181, 100);
    game.hears("Valindara", &["cloak", "yes"], "takes some time");
    game.dreams("has(26181, 0)");
    game.hears("Valindara", &["cloak"], "still working");
    game.dreams("me:set_data('swan-feather-cloak-ready', time() - 1)");
    game.hears("Valindara", &["cloak"], "just in time");
    game.dreams("has(25779, 1)");
    game.ask("Valindara", &["cloak"]);
    game.dreams("has(25779, 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn dreams_silver_and_trolls() {
    let mut game = ready();
    game.bring(22_058, 1);
    game.hears("Maeryn", &["liquid silver", "yes"], "closed trap");
    game.dreams("has(22058, 1)");
    game.bring(3_481, 1);
    game.hears("Maeryn", &["liquid silver", "yes"], "it is done");
    game.dreams("has(22058, 0) has(3481, 0) has(22074, 1)");
    // Still answers as before.
    game.hears("Maeryn", &["moon"], "13th");
    game.hears("Chief Grarkharok", &["frog", "yes"], "no have dead frog");
    game.bring(5_934, 1);
    game.hears("Chief Grarkharok", &["frog", "yes"], "BUUUURP");
    game.dreams("has(5934, 0)");
}
