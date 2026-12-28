// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Children of the Revolution and Wrath of the Emperor, told by the rebels and
//! by the emperor himself.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function c(name, value) name = 'U8_54.ChildrenOfTheRevolution.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end
    local function q(name, value) name = 'U8_6.WrathOfTheEmperor.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end ";

impl Game {
    fn in_wrath(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }

    /// Asks for something and tells how far that leads.
    fn wrath_reaches(&mut self, name: &str, words: &[&str], step: u32) {
        self.ask(name, words);
        self.in_wrath(&format!(
            "assert(q('Questline') == {step}, '{name}: ' .. q('Questline'))"
        ));
    }

    /// Asks the ghost of a priest on one of the floors.
    fn asks_on(&mut self, floor: u8, words: &[&str]) {
        let ghost = self.npc_on("Ghost Of A Priest", floor);
        self.visit(ghost);
        self.talk("hi");
        for word in words {
            self.talk(word);
        }
        self.talk("bye");
    }

    fn children_reach(&mut self, words: &[&str], step: u32) {
        self.ask("Zalamon", words);
        self.in_wrath(&format!(
            "assert(c('Questline') == {step}, 'Zalamon: ' .. c('Questline'))"
        ));
    }
}

const MISSION: &[&str] = &["mission"];
const AGREES: &[&str] = &["mission", "yes"];

#[test]
#[ignore = "needs the content and the map"]
fn the_children_of_the_revolution_trust_zalamon() {
    let mut game = strong();
    game.children_reach(AGREES, 0);
    game.children_reach(&["mission", "yes", "yes"], 1);
    game.in_wrath("c('Questline', 2)");
    game.children_reach(&["mission", "yes", "yes"], 2);
    game.check("me:hand(637, 1)");
    game.children_reach(&["mission", "yes", "yes"], 3);
    game.check("assert(me:carries(637) == 0)");
    game.children_reach(AGREES, 4);
    game.in_wrath("c('Questline', 5)");
    game.children_reach(MISSION, 6);
    game.children_reach(AGREES, 7);
    game.in_wrath("c('SpyBuilding01', 1) c('SpyBuilding02', 1)");
    game.children_reach(MISSION, 7);
    game.in_wrath("c('SpyBuilding03', 1)");
    game.children_reach(MISSION, 8);
    game.children_reach(&["mission", "yes", "yes"], 9);
    game.hears("Zalamon", &["poison"], "cheat deazz");
    game.in_wrath("c('Questline', 11)");
    game.children_reach(MISSION, 12);
    game.children_reach(AGREES, 13);
    game.in_wrath("c('StrangeSymbols', 1)");
    game.hears("Zalamon", &["symbols", "yes"], "It'zz a riddle");
    game.in_wrath("assert(c('StrangeSymbols') == 2 and c('Mission04') == 3) c('Questline', 17)");
    game.children_reach(AGREES, 18);
    game.children_reach(AGREES, 19);
    game.in_wrath("assert(c('teleportAccess') == 1 and me:carries(10217) == 1) c('Questline', 20)");
    game.children_reach(MISSION, 21);
    game.check("assert(me:carries(10199) == 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_wrath_of_the_emperor_from_crate_to_sceptre() {
    let mut game = strong();
    game.wrath_reaches("Zalamon", &["mission", "yes", "yes"], 0);
    game.in_wrath("c('Questline', 21)");
    game.wrath_reaches("Zalamon", &["mission", "yes", "yes"], 1);
    let crates: &[&str] = &["mission", "yes", "crate", "yes"];
    game.wrath_reaches("Zalamon", crates, 1);
    game.check("me:hand(953, 6) me:hand(5901, 1)");
    game.wrath_reaches("Zalamon", crates, 2);
    game.check("assert(me:carries(11328) == 1 and me:carries(953) == 3 and me:carries(5901) == 0)");
    game.wrath_reaches("Chartan", &["mission", "zalamon"], 3);
    game.wrath_reaches("Chartan", AGREES, 4);
    game.in_wrath("q('Questline', 5)");
    game.wrath_reaches("Chartan", AGREES, 6);
    game.in_wrath("assert(q('TeleportAccess.Rebel') == 1 and q('Mission02') == 3)");

    game.wrath_reaches("Zalamon", AGREES, 7);
    game.check("assert(me:carries(11364) == 1)");
    game.hears("Zalamon", MISSION, "near hizz former domizzile");
    game.in_wrath("q('Questline', 8)");
    game.wrath_reaches("Zalamon", AGREES, 8);
    game.check("me:hand(11367, 1)");
    game.wrath_reaches("Zalamon", AGREES, 9);
    game.wrath_reaches("Zalamon", MISSION, 10);

    // One ghost on each floor, and each asks for its own gift.
    for (floor, part) in [(12, 11_368), (13, 11_369), (14, 11_370)] {
        let first: &[&str] = if floor == 12 {
            &["mission", "mission", "yes"]
        } else {
            AGREES
        };
        game.gold(0);
        game.asks_on(floor, first);
        game.check(&format!("assert(me:carries({part}) == 0)"));
        game.gold(5_000);
        game.asks_on(floor, first);
        game.check(&format!("assert(me:carries({part}) == 1)"));
        game.gold(5_000);
        game.asks_on(floor, first);
        game.check(&format!("assert(me:carries({part}) == 1)"));
    }
    game.in_wrath("q('Questline', 11)");
    game.wrath_reaches("Zalamon", AGREES, 11);
    game.check("me:hand(11371, 1)");
    game.wrath_reaches("Zalamon", AGREES, 12);
    game.wrath_reaches("Zalamon", MISSION, 13);
    game.wrath_reaches("Gate Guardian", AGREES, 22);
    assert_eq!(game.position(), Position::new(33_114, 31_197, 7));
}

#[test]
#[ignore = "needs the content and the map"]
fn the_wrath_of_the_emperor_from_city_to_reward() {
    let mut game = strong();
    game.in_wrath("q('Questline', 22)");
    game.wrath_reaches("Zlak", MISSION, 23);
    game.in_wrath("assert(q('TeleportAccess.Zlak') == 1 and me:has_begun('U8_6.WrathOfTheEmperor.Mission06')) q('Mission06', 3)");
    game.wrath_reaches("Zlak", MISSION, 23);
    game.in_wrath("q('Mission06', 4)");
    game.wrath_reaches("Zlak", MISSION, 24);
    game.in_wrath("assert(me:has_begun('U8_6.WrathOfTheEmperor.Mission07')) q('Mission07', 5)");
    game.wrath_reaches("Zlak", &["mission", "mission"], 24);
    game.in_wrath("q('Mission07', 6)");
    game.wrath_reaches("Zlak", &["mission", "mizzion"], 25);

    game.wrath_reaches("Zizzle", MISSION, 26);
    game.in_wrath("assert(q('TeleportAccess.Zizzle') == 0)");
    game.wrath_reaches("Zizzle", AGREES, 27);
    game.check("assert(me:carries(11372) == 1 and me:carries(11426) == 1)");

    let dragon = "A Sleeping Dragon";
    game.wrath_reaches(
        dragon,
        &["SOLOSARASATIQUARIUM", "west", "take attachment"],
        27,
    );
    game.check("assert(me:data('dragon dream') == nil)");
    game.in_wrath("q('InterdimensionalPotion', 1)");
    game.hears(
        dragon,
        &["SOLOSARASATIQUARIUM", "help"],
        "inside the dragon's dream",
    );
    game.hears(dragon, &["west"], "increase of onyx");
    // A wrong way leads nowhere, and the dream waits for who goes away.
    game.ask(dragon, &["north", "use mirror"]);
    game.check("assert(me:data('dragon dream') == 2)");
    game.ask(
        dragon,
        &[
            "take attachment",
            "east",
            "south",
            "take stand",
            "east",
            "take model",
            "take emeralds",
            "west",
            "north",
            "east",
            "take rubies",
            "north",
            "use attachment",
            "take mirror",
            "north",
            "use model",
            "south",
            "south",
            "west",
            "west",
            "north",
            "west",
        ],
    );
    game.hears(dragon, &["Bastesh"], "huge statue");
    game.wrath_reaches(
        dragon,
        &[
            "take sapphire",
            "east",
            "south",
            "east",
            "use stand",
            "use ruby",
            "use sapphire",
            "use emerald",
            "use mirror",
        ],
        28,
    );
    game.in_wrath("assert(q('TeleportAccess.Zizzle') == 3)");
    game.hears(dragon, &["wayfarer"], "travelled through my dreams");
    game.wrath_reaches(dragon, AGREES, 29);
    game.check("assert(me:carries(10343) == 1)");
    game.wrath_reaches("Zizzle", MISSION, 30);
    game.in_wrath("assert(me:carries(11362) == 1 and q('BossStatus') == 1 and q('TeleportAccess.InnerSanctum') == 1)");

    let emperor = "Awarness Of The Emperor";
    game.wrath_reaches(emperor, AGREES, 30);
    game.in_wrath("q('BossStatus', 5)");
    game.wrath_reaches(emperor, AGREES, 31);
    assert_eq!(game.position(), Position::new(33_360, 31_397, 9));
    game.wrath_reaches(emperor, MISSION, 31);
    game.in_wrath("q('Questline', 32)");
    game.wrath_reaches(emperor, MISSION, 33);
    game.wrath_reaches("Izsh", AGREES, 34);
}

#[test]
#[ignore = "needs the content and the map"]
fn zumtah_wants_to_be_asked_for_the_exit() {
    let mut game = strong();
    let zumtah = "Zumtah";
    let first: &[&str] = &[
        "exit", "no", "yes", "exit", "no", "yes", "exit", "no", "yes",
    ];
    let mut wrong = first.to_vec();
    wrong.extend(["164", "exit", "exit", "exit", "exit", "exit"]);
    game.ask(zumtah, &wrong);
    game.in_wrath("assert(q('ZumtahStatus') == 0)");
    let mut right = first.to_vec();
    right.extend(["278", "exit", "exit", "exit", "exit", "exit"]);
    game.ask(zumtah, &right);
    game.in_wrath("assert(q('ZumtahStatus') == 1 and q('PrisonReleaseStatus') == 1 and me:look() == 348) q('PrisonReleaseStatus', 0) me:end_disguise()");
    game.hears(zumtah, &["exit"], "why did they throw you in here again");
    game.in_wrath("assert(q('PrisonReleaseStatus') == 1 and me:look() == 348)");
    // Who greets a guard is seen.
    game.in_wrath("me:end_disguise() me:hand(11328, 1) q('Questline', 2)");
    game.ask("Lizard Tunnel Guard", &[]);
    game.check("assert(me:carries(11328) == 0)");
    assert_eq!(game.position(), Position::new(33_361, 31_206, 8));
}
