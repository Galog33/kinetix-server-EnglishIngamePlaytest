// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Bigfoot's Burden, told by the gnomes: the recruitment, the questions of
//! Gnomerik, the tasks of each rank, the tokens and the warzones.

use super::classics::strong;
use super::*;

const NAMES: &str = "local function q(name, value) name = 'U9_60.BigfootsBurden.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end
    local function told(name, value) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function has(kind, count) assert(me:carries(kind) == count, kind .. ' x' .. me:carries(kind)) end ";

impl Game {
    fn gnomes(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }

    fn gets_to(&mut self, name: &str, words: &[&str], step: u32) {
        let said = self.ask(name, words);
        self.gnomes(&format!(
            "assert(q('QuestLine') == {step}, [[{name}: {said} ]] .. q('QuestLine'))"
        ));
    }
}

/// The right answer of each question of Gnomerik.
const RIGHT: &str = "acbdddbdaaccdaad";

fn at_level(game: &Game, level: u32) {
    let mut world = game.world.borrow_mut();
    let player = world.creature_mut(game.player).unwrap();
    player.player_mut().unwrap().level = level;
}

fn recruit(level: u32) -> Game {
    let mut game = strong();
    // The quests that everyone is given come little by little.
    game.live(45_000);
    game.gnomes(
        "for _, name in ipairs({ 'QuestLine', 'QuestLineComplete', 'Rank', 'Shooting', 'NeedsBeer', 'WarzoneStatus', 'Warzone1Access', 'Warzone2Access', 'Warzone3Access' }) do
            me:forget_quest('U9_60.BigfootsBurden.' .. name)
        end",
    );
    at_level(&game, level);
    game
}

/// Takes the whole test of Gnomerik, with this many right answers.
fn takes_the_test(game: &mut Game, right: usize) -> String {
    let npc = game.npc("Gnomerik");
    game.visit(npc);
    game.talk("hi");
    for (number, letter) in RIGHT.char_indices() {
        game.talk("test");
        let wrong = if letter == 'a' { "b" } else { "a" };
        let letter = letter.to_string();
        let said = game.talk(if number < right { &letter } else { wrong });
        let is_wrong = said.concat().contains("Wrong answer!");
        assert_eq!(is_wrong, number >= right, "{number}: {said:?}");
    }
    let said = game.talk("results").concat();
    game.talk("bye");
    said
}

#[test]
#[ignore = "needs the content and the map"]
fn gnomes_take_a_recruit() {
    let mut game = recruit(79);
    game.hears("Xelvar", &["join"], "too inexperienced");
    at_level(&game, 80);
    game.ask(
        "Xelvar",
        &["job", "recruiting", "partners", "gnomes", "help", "join"],
    );
    game.gnomes("told('QuestLine', 1) has(16167, 4)");
    game.hears("Xelvar", &["join"], "You already talked with me.");

    game.gets_to("Gnomerik", &["test"], 1);
    game.gets_to("Gnomerik", &["recruitment"], 3);
    game.gets_to("Gnomerik", &["recruitment", "yes"], 5);
    game.hears("Gnomerik", &["results"], "There are no results yet");
    let said = takes_the_test(&mut game, 3);
    assert!(said.contains("You have failed the test"), "{said}");
    game.gnomes("told('QuestLine', 5) told('NeedsBeer', 1)");
    game.hears("Gnomerik", &["test"], "fresh mushroom beer");
    game.gold(9);
    game.hears("Gnominus", &["beer", "yes"], "not have enough money");
    game.gold(10);
    game.hears("Gnominus", &["beer", "yes"], "Drink it quick");
    game.gnomes("has(15794, 1) told('QuestLine', 5) q('NeedsBeer', 0)");
    let said = takes_the_test(&mut game, 16);
    assert!(said.contains("You have passed the test"), "{said}");
    game.gnomes("told('QuestLine', 6)");

    game.gets_to("Doctor Gnomedix", &["hi"], 6);
    game.gets_to("Gnomespector", &["recruit"], 8);
    game.gnomes("q('QuestLine', 11)");
    game.gets_to("Gnomaticus", &["shooting"], 13);
    game.hears("Gnomaticus", &["report"], "not done yet");
    game.gnomes("q('QuestLine', 14) q('Shooting', 5)");
    game.hears("Gnomewart", &["endurance"], "when the time comes");
    game.gets_to("Gnomaticus", &["report"], 15);
    game.gets_to("Gnomewart", &["endurance"], 17);
    game.gnomes("q('QuestLine', 18)");
    game.gets_to("Gnomewart", &["endurance"], 19);
    game.gets_to("Gnomelvis", &["musical"], 21);
    game.gnomes("told('MelodyStatus', 1) for tone = 1, 7 do assert(q('MelodyTone' .. tone) >= 1 and q('MelodyTone' .. tone) <= 4) end");
    game.gets_to("Gnomelvis", &["musical"], 21);
    game.hears("Commander Stone", &["keeper"], "required rank");
    game.gnomes("q('QuestLine', 22)");
    game.gets_to("Gnomelvis", &["musical"], 25);
    game.gnomes("told('QuestLineComplete', 2) told('Rank', 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn gnomes_give_tasks_once_a_day() {
    let mut game = recruit(80);
    game.gnomes("q('QuestLine', 25) q('QuestLineComplete', 2) q('Rank', 0)");
    let stone = "Commander Stone";
    game.hears(stone, &["mission"], "If you lose a mission item");
    game.hears(stone, &["digging"], "required rank");
    game.hears(stone, &["report"], "Which mission do you want to report");
    game.hears(stone, &["report", "keeper"], "");
    game.hears(stone, &["keeper"], "");
    game.gnomes("told('MissionCrystalKeeper', 1) told('RepairedCrystalCount', 0) assert(me:carries(15703) >= 1)");
    game.hears(stone, &["keeper"], "already have accepted");
    game.hears(stone, &["report", "keeper"], "not done yet");
    game.gnomes("q('RepairedCrystalCount', 5) me:take(15703, me:carries(15703)) me:give(15703, 1)");
    game.hears(stone, &["report", "keeper"], "You did well");
    game.gnomes(
        "told('MissionCrystalKeeper', 0) told('Rank', 5) has(15703, 0) has(16128, 1) has(15698, 1)",
    );
    game.hears(stone, &["keeper"], "have to wait");
    game.hears(stone, &["report", "keeper"], "have to wait");
    game.gnomes("told('Rank', 5) has(16128, 1) q('CrystalKeeperTimout', 1)");
    game.hears(stone, &["keeper"], "repair some damaged crystals");

    // Each rank comes with its name and what it opens.
    game.gnomes("q('Rank', 25) q('MissionRaidersOfTheLostSpark', 1) q('ExtractedCount', 7)");
    game.hears(stone, &["report", "spark"], "You did well");
    game.gnomes("told('Rank', 30) told('QuestLine', 26) has(16128, 2)");
    game.hears(stone, &["extermination"], "The wigglers");
    let gnomeral = "Gnomeral";
    game.hears(gnomeral, &["matchmaker"], "required rank");
    game.gnomes("q('Rank', 120)");
    game.hears(gnomeral, &["mission"], "two missions");
    game.hears(gnomeral, &["matchmaker"], "a perfect match");
    game.hears(gnomeral, &["spore"], "required rank");
    game.gnomes("q('MatchmakerStatus', 1)");
    game.hears(gnomeral, &["report", "matchmaker"], "You did well");
    game.gnomes("told('Rank', 130) has(16128, 4) q('Rank', 480)");
    // The kit has to be there, and full.
    game.hears(gnomeral, &["spore"], "red, green, blue and yellow");
    game.gnomes("has(15817, 1) q('SporeCount', 4)");
    game.hears(gnomeral, &["report", "spore"], "not done yet");
    game.gnomes("me:take(15817, 1) me:give(15821, 1)");
    game.hears(gnomeral, &["report", "spore"], "You did well");
    game.gnomes("told('Rank', 490) told('QuestLine', 28) has(15821, 0) has(16128, 6)");
    game.hears(gnomeral, &["grindstone"], "special grindstones");
    game.gnomes("q('GrindstoneStatus', 1)");
    game.hears(gnomeral, &["report", "grindstone"], "not done yet");
    game.bring(15_826, 1);
    game.hears(gnomeral, &["report", "grindstone"], "You did well");
    game.gnomes("told('Rank', 500) has(15826, 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn gnomes_trade_tokens_and_open_warzones() {
    let mut game = recruit(80);
    let gnomally = "Gnomally";
    game.hears(gnomally, &["relations"], "not even a recruit");
    game.gnomes("q('QuestLine', 28) q('QuestLineComplete', 2) q('Rank', 1430)");
    game.bring(16_128, 9);
    game.hears(
        gnomally,
        &["relations", "yes", "10", "yes"],
        "don't have these many",
    );
    game.gnomes("told('Rank', 1430) has(16128, 9)");
    game.hears(gnomally, &["relations", "yes", "2", "yes"], "{1440}");
    game.gnomes("told('Rank', 1440) told('QuestLine', 30) has(16128, 7)");
    game.hears(gnomally, &["minor", "supply", "yes"], "Here, have");
    game.gnomes("has(16128, 5) has(15698, 1)");
    game.hears(gnomally, &["minor", "muck", "yes"], "enough minor tokens");
    game.bring(16_129, 10);
    game.hears(gnomally, &["major", "gill legs", "yes"], "Here, have");
    game.gnomes("has(16129, 0) has(16106, 1)");
    game.bring(16_233, 1);
    game.bring(16_234, 1);
    game.hears(
        gnomally,
        &["statue", "deathstrike", "yes"],
        "all three pieces",
    );
    game.bring(16_235, 1);
    game.hears(gnomally, &["statue", "deathstrike", "yes"], "Done!");
    game.gnomes("has(16233, 0) has(16234, 0) has(16235, 0) has(16236, 1)");

    let gnomission = "Gnomission";
    game.gnomes("q('Rank', 1439)");
    game.hears(gnomission, &["mission"], "not yet earned enough");
    game.gnomes("q('Rank', 1440)");
    game.hears(gnomission, &["mission"], "I grant you the permission");
    game.hears(gnomission, &["mission"], "already accepted");
    game.gnomes("told('WarzoneStatus', 1)");
    game.hears(gnomission, &["heroes", "snippet"], "unless you hand me");
    game.bring(16_136, 1);
    game.hears(gnomission, &["heroes", "snippet"], "for free!");
    game.hears(gnomission, &["heroes", "snippet"], "already talked about");
    game.bring(16_205, 1);
    game.hears(gnomission, &["heroes", "hat"], "need to defeat the boss");
    game.gnomes("told('Warzone1Access', 2) has(16136, 0) has(16205, 1) told('Warzone2Access', 0) q('WarzoneStatus', 2)");
    game.hears(gnomission, &["mission", "hero", "hat"], "for free!");
    game.hears(gnomission, &["trade"], "killed 20 of our major enemies");
}
