// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who has something to do for people for a day, or once a day.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function achieved(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return true end end return false end
    local function has(name) assert(achieved(name), 'no ' .. name) end
    local function lacks(name) assert(not achieved(name), name .. ' too soon') end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local mini = include('mini_changes')
    local function open(name, choice) return mini.now(name) or mini.open(name, choice) end ";

impl Game {
    pub(super) fn deed(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }
}

/// Without any of the changes that this day drew.
fn quiet_day() -> Game {
    let mut game = strong();
    game.live(3_000);
    game.deed("for _, name in ipairs({ 'bank_robbery', 'bored', 'lumberjack', 'noodles_is_gone', 'kingsday', 'devovorgas_essence' }) do mini.close(name) end include('bank_robbery')");
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn robbed_banks_take_the_bag_back() {
    let mut game = quiet_day();
    game.deed("assert(mini.open('bank_robbery', 'Four Banks'))");
    let banker = game.npc("Suzy");
    game.visit(banker);
    let said = game.talk("hi").join(" ");
    assert!(said.contains("We have been robbed"), "{said}");
    assert_eq!(game.talk("balance"), Vec::<String>::new());
    game.deed("me:hand(include('bank_robbery').BAG or 13429)");
    let said = game.talk("hi").join(" ");
    assert!(said.contains("what's that bag"), "{said}");
    let said = game.talk("yes").join(" ");
    assert!(said.contains("Thanks to you"), "{said}");
    game.deed("has('Honest Finder') carries(13429, 0) assert(mini.now('bank_robbery'))");
    game.talk("bye");
    let said = game.talk("hi").join(" ");
    assert!(said.contains("back in business"), "{said}");
    assert!(!game.talk("balance").is_empty());
    game.talk("bye");
    for name in ["Eva", "Finarfin", "Rokyn", "Naji"] {
        game.deed("me:hand(13429)");
        let said = game.ask(name, &["yes"]);
        println!("{name}: {said}");
    }
    game.deed("assert(not mini.now('bank_robbery'), 'all four are back')");
}

#[test]
#[ignore = "needs the content and the map"]
fn noodles_king_and_queen() {
    let mut game = quiet_day();
    let king = game.npc("King Tibianus");
    game.visit(king);
    game.talk("hail king");
    let said = game.talk("noodles").join(" ");
    assert!(!said.contains("AGAIN"), "{said}");
    game.talk("bye");
    game.deed("lacks('Loyal Subject') mini.open('noodles_is_gone', 'Thais') mini.open('kingsday', 'Thais')");
    // Only who is new to him is greeted.
    game.place(Position::new(32_369, 32_241, 7));
    game.live(3_000);
    game.visit(king);
    let said = game.talk("hail king").join(" ");
    assert!(said.contains("loyal subject"), "{said}");
    game.deed("has('Loyal Subject')");
    let said = game.talk("noodles").join(" ");
    assert!(said.contains("AGAIN"), "{said}");
    game.talk("leash");
    game.talk("leash");
    game.deed("carries(14156, 1) assert(include('noodles').bring_home(me, { remove = function() return me:take(14156, 1) end }))");
    let said = game.talk("noodles").join(" ");
    assert!(said.contains("loyal citizens"), "{said}");
    game.talk("reward");
    game.deed("has('Dog Sitter') assert(me:carries(3035) == 5 or me:carries(12570) == 1)");
    let said = game.talk("reward").join(" ");
    assert!(!said.contains("treasury"), "{said}");
    // Who said goodbye is greeted again without leaving the room.
    let said = game.talk("bye").join(" ");
    assert!(said.contains("Good bye"), "{said}");
    let said = game.talk("hail king").join(" ");
    assert!(said.contains("loyal subject"), "{said}");
    game.talk("bye");

    let queen = game.npc("Queen Eloise");
    game.visit(queen);
    game.talk("hail queen");
    game.deed("mini.open('lumberjack', 'Chip')");
    let said = game.talk("lumberjack").join(" ");
    assert!(said.contains("How would you know"), "{said}");
    game.talk("bye");
    game.ask("Chip", &["job"]);
    game.visit(queen);
    game.live(2_000);
    game.talk("hail queen");
    let said = game.talk("chip").join(" ");
    assert!(said.contains("Are you serious"), "{said}");
    game.talk("yes");
    game.deed("has('Whistle-Blower') assert(not mini.now('lumberjack'))");
    let said = game.talk("lumberjack").join(" ");
    assert!(said.contains("amazons"), "{said}");
}

#[test]
#[ignore = "needs the content and the map"]
fn guides_know_every_territory() {
    let mut game = strong();
    let guides = [
        "Alexena",
        "Behil",
        "Davina",
        "Edna",
        "Elena",
        "Jonathan",
        "Luke",
        "Rahlkora",
        "Thelandil",
        "Tiko",
    ];
    for name in guides {
        game.deed("lacks('Territorial')");
        println!(
            "{name}: {}",
            game.ask(&format!("Guide {name}"), &["map", "yes"])
        );
    }
    game.deed("has('Territorial')");
}

#[test]
#[ignore = "needs the content and the map"]
fn curos_asks_once_a_day() {
    let mut game = strong();
    game.live(45_000);
    game.deed("me:set_quest('U8_54.AnUneasyAlliance.Questline', 5)");
    let said = game.ask("Curos", &["mission"]);
    assert!(said.contains("minor tasks"), "{said}");
    game.ask("Curos", &["mission", "yes"]);
    game.deed("local chores = include('quests/orc_chores') assert(chores.current(me), 'none was given') chores.start(me, 'milk')");
    let said = game.ask("Curos", &["task", "yes"]);
    assert!(said.contains("I see nothing"), "{said}");
    game.deed("me:hand(2873, 1, 9)");
    let said = game.ask("Curos", &["task", "yes"]);
    assert!(said.contains("source of all life"), "{said}");
    game.deed("has('The Milkman')");
    let said = game.ask("Curos", &["mission"]);
    assert!(said.contains("enough for today"), "{said}");
}

#[test]
#[ignore = "needs the content and the map"]
fn resistance_asks_again() {
    let mut game = strong();
    game.live(45_000);
    game.deed("me:set_quest('U8_54.ChildrenOfTheRevolution.Questline', 21) me:set_quest('U8_6.WrathOfTheEmperor.Mission11', 0)");
    let said = game.ask("Zalamon", &["task"]);
    assert!(said.contains("zzuppliezz"), "{said}");
    let said = game.ask("Zalamon", &["supplies"]);
    assert!(said.contains("prizzoned"), "{said}");
    let said = game.ask("Zalamon", &["supplies", "yes"]);
    assert!(said.contains("not all we need"), "{said}");
    game.deed("local rebels = include('quests/rebel_chores') rebels.supplies.advance(me, 'supplies') me:hand(10247) me:hand(10218)");
    let said = game.ask("Zalamon", &["supplies", "yes", "yes"]);
    assert!(said.contains("How kind"), "{said}");
    let said = game.ask("Zalamon", &["supplies"]);
    assert!(said.contains("anozzer day"), "{said}");
    game.ask("Zalamon", &["strike", "yes"]);
    game.deed("local rebels = include('quests/rebel_chores') assert(rebels.strike.current(me)) rebels.strike.advance(me, 'strike')");
    let said = game.ask("Zalamon", &["strike"]);
    assert!(said.contains("great blow"), "{said}");
    game.deed("me:set_quest('U8_6.WrathOfTheEmperor.Mission11', 2)");
    let said = game.ask("Zalamon", &["task"]);
    assert!(!said.contains("zzuppliezz"), "{said}");
    let said = game.ask("Chartan", &["task"]);
    assert!(said.contains("{collect}"), "{said}");
    game.ask("Chartan", &["collect", "yes"]);
    game.deed("local rebels = include('quests/rebel_chores') assert(rebels.collect.current(me), 'collect') rebels.collect.advance(me, 'collect')");
    let said = game.ask("Chartan", &["collect"]);
    assert!(said.contains("barely ztand"), "{said}");
    game.deed("has('Extreme Degustation')");
}

#[test]
#[ignore = "needs the content and the map"]
fn lurik_sends_to_the_trench() {
    let mut game = strong();
    game.live(45_000);
    game.deed("me:set_quest('U7_6.ExplorerSociety.CalassaQuest', 3) me:set_quest('U7_6.ExplorerSociety.TheIslandofDragons', 59) me:set_quest('U8_0.TheIceIslands.Questline', 35)");
    let said = game.ask("Lurik", &["mission"]);
    assert!(said.contains("Tyrsung"), "{said}");
    game.ask("Lurik", &["mission", "yes"]);
    game.deed("local trench = include('quests/frozen_trench') assert(trench.at(me) == 1) assert(trench.find(me))");
    let said = game.ask("Lurik", &["mission"]);
    assert!(said.contains("horrible news"), "{said}");
    game.deed("has('Sea Scout')");
}

#[test]
#[ignore = "needs the content and the map"]
fn lynda_asks_whose_the_heart_is() {
    let mut game = strong();
    let said = game.ask("Lynda", &["marriage"]);
    assert!(!said.contains("married already"), "{said}");
    game.old("setPlayerMarriageStatus(me:getGuid(), 2)");
    game.ask("Lynda", &["marriage", "yes"]);
    for _ in 0..5 {
        game.deed("lacks('Heartbreaker')");
        let said = game.ask("Lynda", &["marriage", "no"]);
        assert!(said.contains("someone else"), "{said}");
    }
    game.deed("has('Heartbreaker')");
}

#[test]
#[ignore = "needs the content and the map"]
fn ottokar_counts_the_medicine_pouches() {
    let mut game = quiet_day();
    game.deed("me:hand(12517)");
    let said = game.ask("Ottokar", &["medicine", "yes"]);
    assert!(said.contains("Here you are"), "{said}");
    game.deed("carries(12517, 0) carries(12413, 1) assert(include('world_changes').counter('swamp_fever.pouches').get() == 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn orockle_leads_the_war_against_the_hive() {
    const HIVE: &str = "local hive = include('quests/hive')";
    let mut game = quiet_day();
    let orockle = game.npc("Orockle");
    game.visit(orockle);
    let said = game.talk("hi").join(" ");
    assert!(said.contains("Greetings pilgrim"), "{said}");
    let said = game.talk("mission").join(" ");
    assert!(
        said.contains("blind the hive") && !said.contains("recent success"),
        "{said}"
    );
    assert!(game.talk("kill").join(" ").contains("too well defended"));
    for (word, told, name, item) in [
        ("blind", "antennae", "Blind", 13_974),
        ("digestion", "digestion chambers", "Digestion", 13_976),
        ("acid", "dissolver", "Acid", 14_253),
        ("disable", "spawn pores", "Disable", 14_051),
    ] {
        let said = game.talk(word).join(" ");
        assert!(said.contains(told), "{said}");
        let said = game.talk("yes").join(" ");
        assert!(said.contains("Fine."), "{said}");
        game.deed(&format!(
            "{HIVE} assert(hive.is_on(me, '{name}')) carries({item}, 1)"
        ));
        assert!(
            game.talk(word)
                .join(" ")
                .contains("already on this mission")
        );
    }
    // Quits, keeps what was done and has to wait to quit again.
    game.deed(&format!("{HIVE} hive.advance(me, 'Blind')"));
    game.talk("quit");
    assert!(game.talk("yes").join(" ").contains("So be it"));
    game.deed(&format!("{HIVE} assert(not hive.has_mission(me))"));
    game.talk("blind");
    game.talk("yes");
    game.deed("assert(me:quest('U9_4.TheHive.BlindCount') == 1)");
    game.talk("quit");
    assert!(game.talk("yes").join(" ").contains("30 minutes"));
    // Told about it, for the tenth time.
    game.deed(&format!(
        "{HIVE} for _ = 1, 7 do hive.advance(me, 'Blind') end assert(hive.is_done(me, 'Blind'))
        me:set_quest('U9_4.TheHive.BlindTimes', 9) lacks('Minor Disturbance')
        me:set_quest('U9_4.TheHive.WarExperience', 299)"
    ));
    let said = game.talk("mission").join(" ");
    assert!(said.contains("Well done"), "{said}");
    game.deed(&format!("{HIVE} has('Minor Disturbance') lacks('Dazzler') has('Hive Fighter') lacks('Hive War Veteran')
        assert(hive.actions() == 1) assert(me:quest('U9_4.TheHive.WarExperience') == 300) assert(hive.favour(me) == 1)
        assert(me:has_outfit('Insectoid') and not me:has_outfit('Insectoid', 1))"));
    // The second stage has two more.
    game.deed("include('world_changes').counter('hive.stage').set(1)");
    assert!(game.talk("mission").join(" ").contains("recent success"));
    game.talk("break");
    game.talk("yes");
    game.deed(&format!("{HIVE} carries(14054, 1) for _ = 1, 5 do hive.advance(me, 'Break') end
        me:set_quest('U9_4.TheHive.BreakTimes', 99) me:set_quest('U9_4.TheHive.WarExperience', 998)"));
    game.talk("break");
    game.deed("has('Manic') has('Confusion') has('Headache') has('Hive War Veteran') has('Bane of the Hive')");
    // What it is paid with.
    game.talk("reward");
    assert!(game.talk("yes").join(" ").contains("not done enough"));
    game.deed("me:set_quest('U9_4.TheHive.Favour', 60)");
    assert!(game.talk("reward").join(" ").contains("(60/50)"));
    assert!(game.talk("yes").join(" ").contains("wear off after a week"));
    game.deed(&format!(
        "{HIVE} assert(hive.smells_of_it(me) and hive.favour(me) == 10)"
    ));
    let guide = game.ask("Guide Alexena", &["hive"]);
    assert!(
        guide.contains("structure to the east") && guide.contains("2 actions"),
        "{guide}"
    );
}
