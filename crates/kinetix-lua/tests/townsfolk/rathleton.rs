// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The votes of Oramond, the pipes on the way to Professor Maxxen, the books
//! of Sandomo and those who tell of the First Dragon.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function q(name, value) if value then me:set_quest(name, value) else return me:quest(name) end end
    local function told(name, value) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function o(name, value) return q('U10_50.OramondQuest.' .. name, value) end
    local function r(name, value) return q('U10_30.RoshamuulQuest.' .. name, value) end
    local function has(kind, count) assert(me:carries(kind) == count, kind .. ' x' .. me:carries(kind)) end ";

impl Game {
    fn votes(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }
}

fn ready() -> Game {
    let mut game = strong();
    // The quests that everyone is given come little by little.
    game.live(45_000);
    game.votes(
        "for _, name in ipairs({ 'QuestLine', 'VotingPoints', 'ToTakeRoots.Mission', 'ToTakeRoots.Count', 'ToTakeRoots.Door', 'Probing.Mission', 'Probing.Favours', 'TheAncientSewers.Mission', 'TheAncientSewers.Door', 'TheAncientSewers.Repairs', 'ThePowderOfTheStars.Mission', 'ThePowderOfTheStars.Harvested' }) do o(name, 0) end
        for _, name in ipairs({ 'Mission04', 'Mission05', 'Mission06', 'Mission15' }) do q('U10_50.DarkTrails.' .. name, 0) end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn oramond_votes() {
    let mut game = ready();
    game.hears("Chavis", &["food"], "juicy {roots}");
    game.votes("assert(o('ToTakeRoots.Mission') == 1 and o('QuestLine') == 1)");
    game.hears("Chavis", &["food"], "didn't harvest enough");
    // Counts what one harvests, and one must still have it.
    game.votes("o('ToTakeRoots.Count', 7)");
    game.hears("Chavis", &["food", "yes"], "don't have enough roots");
    game.bring(21_291, 5);
    game.hears("Chavis", &["food", "yes"], "Spend it wisely");
    game.votes(
        "has(21291, 0) assert(o('VotingPoints') == 1 and o('ToTakeRoots.Count') == 2 and o('ToTakeRoots.Door') == 1)",
    );
    game.hears("Chavis", &["food"], "didn't harvest enough");

    for (brother, votes) in [("Elliott", 2), ("Jacob", 3)] {
        game.hears(brother, &["mission", "yes"], "twenty of them");
        game.votes("assert(o('TheAncientSewers.Mission') == 1 and o('TheAncientSewers.Door') == 1) o('TheAncientSewers.Repairs', 19)");
        game.hears(brother, &["mission", "ok"], "19 of twenty");
        game.votes("o('TheAncientSewers.Repairs', 21)");
        game.hears(brother, &["mission", "ok"], "one vote");
        game.votes(&format!(
            "assert(o('VotingPoints') == {votes} and o('TheAncientSewers.Repairs') == 1 and o('TheAncientSewers.Mission') == 22)"
        ));
        game.hears(brother, &["abandoned sewers"], "grant you the permission");
        game.votes(
            "told('U10_50.DarkTrails.Mission04', 1) assert(o('TheAncientSewers.Mission') == 0)",
        );
    }
    game.votes("q('U10_50.DarkTrails.Mission05', 1)");
    game.hears("Elliott", &["abandoned sewers", "report"], "Barazbaz");
    game.votes("told('U10_50.DarkTrails.Mission06', 1)");

    game.ask("Barnabas Dee", &["mission"]);
    game.votes("assert(o('ThePowderOfTheStars.Mission') == 1)");
    game.hears(
        "Barnabas Dee",
        &["mission", "yes"],
        "harvest those 15 doses",
    );
    game.votes("o('ThePowderOfTheStars.Harvested', 15) me:hand(21089, 4)");
    game.hears("Barnabas Dee", &["mission", "yes"], "take this vote");
    game.votes(
        "has(21089, 0) assert(o('VotingPoints') == 4 and o('ThePowderOfTheStars.Harvested') == 0)",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn doubledays_probes() {
    let mut game = ready();
    game.hears("Doubleday", &["exchange"], "help me first");
    game.ask("Doubleday", &["experiment", "yes", "probe", "yes"]);
    game.votes("has(21192, 1) has(21208, 1) assert(o('Probing.Mission') == 1)");
    game.hears("Doubleday", &["probe"], "bring me the printout");
    // Nobody stocks up on them.
    game.hears("Doubleday", &["detector"], "You must wait");
    game.votes("has(21192, 1) has(21208, 1)");
    game.votes("assert(me:take(21208, 1)) me:hand(21301, 1)");
    game.hears("Doubleday", &["probe"], "coloured glooth");
    game.votes(
        "has(21301, 0) has(21192, 0) assert(o('Probing.Favours') == 1 and o('Probing.Mission') == 2) told('U10_50.DarkTrails.OramondTaskProbing', 1)",
    );
    game.hears("Doubleday", &["exchange", "2", "yes"], "reasonable");
    game.votes("assert(o('VotingPoints') == 0 and o('Probing.Favours') == 1)");
    game.hears("Doubleday", &["exchange", "1", "yes"], "gained 1 genuine");
    game.votes("assert(o('VotingPoints') == 1 and o('Probing.Favours') == 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn sandomos_books() {
    let mut game = ready();
    game.votes("for _, name in ipairs({ 'Roshamuul_Mortar_Thrown', 'Roshamuul_Killed_Frazzlemaws', 'Roshamuul_Killed_Silencers', 'Roshamuul_Gold_Record', 'HornsBlown', 'ShrinesDesecrated', 'ChambersUsed', 'SightsKilled' }) do r(name, 0) end");
    game.hears(
        "Sandomo",
        &["gratitude", "repairs"],
        "at least one of the tasks",
    );
    game.hears("Sandomo", &["trade"], "not seem to have enough");
    game.votes("r('Roshamuul_Mortar_Thrown', 2) r('Roshamuul_Killed_Silencers', 30) r('ShrinesDesecrated', 2)");
    game.hears(
        "Sandomo",
        &["gratitude", "repairs", "book", "yes"],
        "250 of righteously",
    );
    game.votes("assert(r('Roshamuul_Gold_Record') == 250 and r('Roshamuul_Mortar_Thrown') == 0)");
    // The next deeds come on top.
    game.votes("r('HornsBlown', 1)");
    game.ask("Sandomo", &["gratitude", "repairs", "book", "yes"]);
    game.hears("Sandomo", &["record"], "350 inquisition gold");
    game.hears("Sandomo", &["trade", "4"], "up to 3 clusters");
    game.votes("has(20062, 0)");
    game.hears("Sandomo", &["trade", "2", "yes"], "150 inquisition gold");
    game.votes("has(20062, 2) assert(r('Roshamuul_Gold_Record') == 150)");
}

#[test]
#[ignore = "needs the content and the map"]
fn who_tells_of_dragons_and_professors() {
    let mut game = ready();
    game.votes("for _, name in ipairs({ 'Questline', 'DragonCounter', 'GelidrazahAccess', 'Feathers' }) do q('U11_02.TheFirstDragon.' .. name, 0) end
        for _, name in ipairs({ 'AccessDoor', 'AccessTeleport1', 'AccessTeleport2', 'AccessTeleport3' }) do q('U10_70.HeroOfRathleton.' .. name, 0) end");
    game.ask(
        "Gelidrazah'S Thirst",
        &["yes", "yes", "tahmehe", "ishara", "svir"],
    );
    game.votes("told('U11_02.TheFirstDragon.GelidrazahAccess', 0)");
    // Whatever the day of the year is.
    game.old("REAL_DATE = os.date os.date = function(format, ...) local now = REAL_DATE(format, ...) if type(now) == 'table' then now.month, now.day = 1, 20 end return now end");
    game.ask("Tamoril", &DRAGON_TALK);
    game.votes(
        "told('U11_02.TheFirstDragon.Questline', 1) q('U11_02.TheFirstDragon.DragonCounter', 90)",
    );
    game.ask("Tamoril", &DRAGON_TALK);
    game.votes("told('U11_02.TheFirstDragon.DragonCounter', 90)");
    game.old("os.date = REAL_DATE");
    game.ask(
        "Gelidrazah'S Thirst",
        &["yes", "yes", "tahmehe", "ishara", "svir"],
    );
    game.votes("told('U11_02.TheFirstDragon.GelidrazahAccess', 1)");

    game.ask("The First Dragon", &["reward"]);
    game.votes("told('U11_02.TheFirstDragon.Feathers', 0) q('U11_02.TheFirstDragon.Feathers', 1)");
    game.hears("The First Dragon", &["reward"], "chests over there");
    game.votes("told('U11_02.TheFirstDragon.Feathers', 2)");

    // Each pipe opens what comes after it.
    let pipes: Vec<_> = {
        let world = game.world.borrow();
        let pipes = world.npcs().filter(|(_, npc)| *npc.name == *"Strange Pipe");
        pipes.map(|(id, _)| id).collect()
    };
    assert_eq!(pipes.len(), 4);
    for (opened, pipe) in (1..).zip(pipes) {
        game.visit(pipe);
        game.talk("hi");
        assert!(!game.talk("years").is_empty());
        game.talk("bye");
        game.votes(&format!("local opened = 0 for _, name in ipairs({{ 'AccessDoor', 'AccessTeleport1', 'AccessTeleport2', 'AccessTeleport3' }}) do opened = opened + q('U10_70.HeroOfRathleton.' .. name) end assert(opened == {opened}, opened)"));
    }
}

const DRAGON_TALK: [&str; 7] = [
    "first dragon",
    "rumours",
    "descendants",
    "draconic incitements",
    "find",
    "yes",
    "yes",
];
