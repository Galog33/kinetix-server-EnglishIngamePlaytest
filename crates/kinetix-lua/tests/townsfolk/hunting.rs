// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Killing in the Name of... as those who ask for it tell it.

use super::classics::strong;
use super::*;

const NAMES: &str = "local hunting = include('quests/hunting_tasks')
    local function q(name, value) if value then hunting.set(me, name, value) else return hunting.get(me, name) end end
    local function told(name, value) assert(q(name) == value, name .. ' ' .. q(name)) end
    local function keep(name, value) me:set_data('test.' .. name, value) end
    local function kept(name) return me:data('test.' .. name) end
    local function has(kind, count) assert(me:carries(kind) == count, kind .. ' x' .. me:carries(kind)) end
    local function level(from, to) assert(me:level() >= from and me:level() <= to, 'level ' .. me:level()) end ";

impl Game {
    fn hunt(&self, source: &str) {
        self.check(&format!("{NAMES}{source}"));
    }
}

fn ready() -> Game {
    let mut game = strong();
    // The quests that everyone is given come little by little.
    game.live(45_000);
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn hunting_elite() {
    let mut game = ready();
    game.level(45);
    game.hears("Grizzly Adams", &["task"], "You'll have to {join}");
    game.hears("Grizzly Adams", &["join"], "warm welcome");
    game.hunt("assert(hunting.is_member(me)) told('Points', 0) told('Joined', 1)");
    game.hears("Grizzly Adams", &["task"], "{crocodile");
    // Someone else's level.
    assert_eq!(game.ask("Grizzly Adams", &["hydras"]), "");
    game.hunt("assert(not hunting.has_begun(me, 'Task.Hydras'))");
    game.hears("Grizzly Adams", &["crocodiles", "yes"], "unting");
    game.hunt("assert(hunting.has_begun(me, 'Task.Crocodiles')) told('Task.Crocodiles', 0)");
    game.hears("Grizzly Adams", &["crocodile"], "0/300 Crocodiles");
    game.ask("Grizzly Adams", &["badgers", "yes"]);
    game.ask("Grizzly Adams", &["mammoths", "yes"]);
    game.hears(
        "Grizzly Adams",
        &["started"],
        "{crocodiles} and {badgers} and {mammoths}",
    );
    game.hears("Grizzly Adams", &["apes"], "three unfinished tasks");
    game.hears(
        "Grizzly Adams",
        &["task", "yes", "badgers", "yes"],
        "canceled the task Badgers",
    );
    game.hunt(
        "assert(not hunting.has_begun(me, 'Task.Badgers')) assert(#hunting.started(me) == 2)",
    );
    game.hears("Grizzly Adams", &["badgers"], "surrounding of Svargrond");

    // One done, with a boss after it.
    game.hunt("keep('xp', me:experience()) q('MonsterKillCount.CrocodileCount', 299)");
    game.ask("Grizzly Adams", &["task"]);
    game.hunt("told('Points', 0) q('MonsterKillCount.CrocodileCount', 300)");
    game.hears("Grizzly Adams", &["task"], "'Snapper' task active");
    game.hunt("told('Points', 1) told('Times.Crocodiles', 1) told('Task.Crocodiles', 1) told('Boss.Snapper', 1) told('BossPoints', 0) assert(me:experience() >= kept('xp') + 800)");
    game.ask("Grizzly Adams", &["task"]);
    game.hunt("told('Points', 1) told('Times.Crocodiles', 1)");

    // While its lair is still open, the next time gives a point to choose one.
    for times in 2..=3 {
        game.hears("Grizzly Adams", &["crocodiles", "yes"], "unting");
        game.hunt("q('MonsterKillCount.CrocodileCount', 300)");
        game.ask("Grizzly Adams", &["task"]);
        game.hunt(&format!(
            "told('Times.Crocodiles', {times}) told('BossPoints', {})",
            times - 1
        ));
    }
    game.hunt("told('Task.Crocodiles', 2)");
    game.hears(
        "Grizzly Adams",
        &["crocodiles"],
        "completed this task 3 times",
    );
    game.hears(
        "Grizzly Adams",
        &["boss", "snapper"],
        "'Snapper' task active",
    );
    game.hears(
        "Grizzly Adams",
        &["boss", "deathbine"],
        "the old carniphila",
    );
    game.hunt("told('BossPoints', 1) told('Boss.Deathbine', 1)");
    game.hears("Grizzly Adams", &["boss", "bloodtusk"], "Go forth");
    game.hears("Grizzly Adams", &["boss"], "0 boss points");
    // Who was in a lair tells of it: only what fell counts.
    game.hunt("q('Boss.Snapper', 2) q('BossKillCount.SnapperCount', 1) q('Boss.Deathbine', 2)");
    game.hears("Grizzly Adams", &["report"], "You've killed Snapper!");
    game.hunt("told('Boss.Snapper', 3) told('Boss.Deathbine', 1)");
    game.hears("Grizzly Adams", &["report"], "nothing to report");

    // The ranks, one at a time.
    game.hears("Grizzly Adams", &["promotion"], "not enough points");
    game.hears("Grizzly Adams", &["rank"], "haven't been ranked yet");
    game.hunt("q('Points', 25) keep('xp', me:experience())");
    game.hears("Grizzly Adams", &["task"], "Ask me for a {promotion}");
    game.hears(
        "Grizzly Adams",
        &["promotion"],
        "feel free to ask me for a trade",
    );
    game.hunt("assert(hunting.rank(me) == 1) assert(me:experience() >= kept('xp') + 5000)");
    assert_eq!(game.ask("Lorek", &["banuta"]), "");
    game.hears("Grizzly Adams", &["promotion"], "deal with Lorek");
    game.hears("Grizzly Adams", &["promotion"], "not enough points");
    game.hears(
        "Grizzly Adams",
        &["points"],
        "25 Paw & Fur points. You are a Ranger.",
    );
    game.hears("Lorek", &["banuta"], "a passage to Banuta");
    game.hunt("told('PawAndFurRank', 2)");
    // Enough for this level: it gives no more points, but a boss to choose.
    game.hunt("q('Points', 40)");
    game.hears("Grizzly Adams", &["mammoths"], "You currently killed 0/300");
    game.hunt("q('MonsterKillCount.MammothCount', 300)");
    game.hears("Grizzly Adams", &["task"], "new tasks and thus points");
    game.hunt("told('Points', 40) told('BossPoints', 1)");
    game.hears("Grizzly Adams", &["apes"], "won't gain points");
    game.hears("Grizzly Adams", &["special"], "Only trophy hunters");
}

#[test]
#[ignore = "needs the content and the map"]
fn hunting_elite_hunter() {
    let mut game = ready();
    game.level(150);
    game.ask("Grizzly Adams", &["join"]);
    game.hears("Grizzly Adams", &["hydras", "yes"], "unting");
    game.hunt("q('MonsterKillCount.HydraCount', 650)");
    game.ask("Grizzly Adams", &["task"]);
    // Three more for who joined late.
    game.hunt("told('Points', 6) told('Boss.Many', 1) assert(not hunting.is_used_up(me, hunting.tasks[32]))");
    game.hunt("q('Points', 70) q('PawAndFurRank', 4)");
    game.hears("Grizzly Adams", &["promotion"], "special backpack");
    game.hunt("has(9601, 1)");
    game.hears("Grizzly Adams", &["special"], "Tiquanda's Revenge");
    game.hunt("told('MissionTiquandasRevenge', 1) q('MissionTiquandasRevenge', 2)");
    game.hears("Grizzly Adams", &["special"], "already started");
    game.hunt("told('MissionTiquandasRevenge', 1) q('MissionTiquandasRevenge', 2)");
    game.hears("Grizzly Adams", &["special"], "twice");
    game.hears("Grizzly Adams", &["special"], "Demodras");
    game.hunt("q('MissionDemodras', 2) q('BossKillCount.DemodrasCount', 1)");
    game.hears("Grizzly Adams", &["special"], "I bow to you");
    game.hears("Grizzly Adams", &["special"], "already finished");
    assert_eq!(game.ask("Grizzly Adams", &["demons"]), "");
    game.hunt("q('Points', 100)");
    game.hears("Grizzly Adams", &["promotion"], "highest rank");
    game.hears("Grizzly Adams", &["demons", "yes"], "unting");
    game.hunt("q('MonsterKillCount.DemonCount', 6666)");
    game.hears("Grizzly Adams", &["task"], "won't get the holy icon twice");
    game.hunt("has(9388, 1) assert(not hunting.may_start(me, hunting.tasks[42]))");
    // One of a lower tier costs nothing.
    game.hunt("q('BossPoints', 1)");
    game.hears("Grizzly Adams", &["boss", "hide"], "lucky one");
    game.hunt("told('BossPoints', 1) told('Boss.Hide', 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn hunting_for_others() {
    let mut game = ready();
    // Sent to a lair and back from it, at the tower of either djinn.
    for (name, side, quest, count, answer) in [
        (
            "Gabel",
            "Marid",
            "GreenDjinn",
            "GreenDjinnCount",
            "Merikh the Slaughterer",
        ),
        (
            "Malor",
            "Efreet",
            "BlueDjinn",
            "BlueDjinnCount",
            "Fahim the Wise",
        ),
    ] {
        let other = if side == "Marid" { "Efreet" } else { "Marid" };
        let line = format!("'U7_4.DjinnWar.{side}Faction.");
        game.hunt(&format!("me:set_quest('U7_4.DjinnWar.Faction.Greeting', 1) me:forget_quest('U7_4.DjinnWar.{other}Faction.Start') me:set_quest({line}Mission02', 1) me:forget_quest({line}Mission03')"));
        assert_eq!(game.ask(name, &["task"]), "");
        game.ask(name, &["mission"]);
        game.hunt(&format!(
            "me:set_quest({line}Mission02', {})",
            if side == "Marid" { 2 } else { 3 }
        ));
        game.hears(name, &["mission", "yes"], "be over one night later");
        game.hunt(&format!(
            "assert(me:quest({line}Mission03') == 1) me:set_quest({line}Mission03', 2)"
        ));
        game.ask(name, &["mission", "yes"]);
        game.hunt(&format!("assert(me:quest({line}Mission03') == 3)"));
        game.hears(name, &["mission"], "I have a {task} for you");
        game.ask(name, &["task", "yes"]);
        game.hunt(&format!(
            "told('{quest}Task', 0) told('Joined', 1) q('MonsterKillCount.{count}', 499)"
        ));
        game.hears(name, &["task"], "Come back");
        game.hunt(&format!(
            "keep('gold', me:carries(3035)) q('MonsterKillCount.{count}', 500)"
        ));
        let said = game.ask(name, &["task"]);
        assert!(said.contains(answer), "{said}");
        game.hunt(&format!(
            "told('{quest}Task', 1) has(3035, kept('gold') + 50) q('{quest}Task', 2)"
        ));
        game.hears(name, &["task"], answer);
        game.hunt(&format!(
            "told('{quest}Task', 3) has(3035, kept('gold') + 50)"
        ));
        game.ask(name, &["task", "yes"]);
        game.hunt(&format!(
            "told('{quest}Task', 0) told('MonsterKillCount.{count}', 0)"
        ));
    }

    // Lugri pays nothing the first time, and then always.
    let level = 60;
    game.level(level);
    game.ask("Lugri", &["task", "yes"]);
    game.hunt("told('LugriNecromancers', 0) q('MonsterKillCount.NecromancerCount', 1000)");
    game.hears("Lugri", &["task"], "4000 necromancers");
    game.hunt("q('MonsterKillCount.NecromancerCount', 4000)");
    game.hears("Lugri", &["task"], "dare enter those halls");
    game.hunt("told('LugriNecromancers', 1) q('LugriNecromancers', 2)");
    game.hears("Lugri", &["task"], "Get out of my sight");
    game.hears("Lugri", &["task", "yes"], "Then go");
    game.hunt("told('LugriNecromancers', 3) q('MonsterKillCount.NecromancerCount', 1000) keep('xp', me:experience())");
    game.hears("Lugri", &["task"], "Good job!");
    game.hunt("told('LugriNecromancers', 4) assert(me:experience() >= kept('xp') + 40000)");
    // His skull, for four sacrifices.
    game.hunt("me:forget_quest('U7_8.WizardOutfits')");
    game.hears("Lugri", &["outfit", "yes", "yes"], "a medusa shield");
    game.hears("Lugri", &["shield", "yes"], "You don't have it");
    for (kind, word) in [
        (3_436, "shield"),
        (3_386, "mail"),
        (3_382, "legs"),
        (3_006, "ring"),
    ] {
        game.bring(kind, 1);
        game.hears("Lugri", &[word, "yes"], "I accept your sacrifice");
        game.hunt(&format!("has({kind}, 0)"));
    }
    game.hunt("assert(me:quest('U7_8.WizardOutfits') == 5)");

    // Three times the hideout of the pirates, then only the reward.
    game.hunt("me:set_quest('U7_8.TheShatteredIsles.RaysMission4', 5) me:set_quest('U7_8.TheShatteredIsles.APoemForTheMermaid', 3)");
    for (time, state) in [(1, 1), (2, 1), (3, 1), (4, 3), (5, 3)] {
        game.ask("Raymond Striker", &["task", "yes"]);
        game.hunt("told('PirateTask', 0)");
        game.hears("Raymond Striker", &["task"], "Go kill more");
        game.hunt("q('MonsterKillCount.PirateCount', 3000)");
        game.ask("Raymond Striker", &["task"]);
        game.hunt(&format!(
            "told('PirateTask', {state}) told('Times.Pirates', {time}) q('PirateTask', {})",
            state.max(2)
        ));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn hunting_for_beginners() {
    let mut game = ready();
    game.level(20);
    game.hears("Daniel Steelsoul", &["task", "yes"], "rotworms");
    game.hunt("told('RotwormTask', 0) q('MonsterKillCount.RotwormCount', 299)");
    game.hears("Daniel Steelsoul", &["task"], "already killed 299");
    game.hunt("q('MonsterKillCount.RotwormCount', 300) keep('gold', me:carries(3035))");
    game.hears("Daniel Steelsoul", &["task"], "a bit safer");
    game.hunt("told('RotwormTask', 1) has(3035, kept('gold') + 4)");
    game.hears("Daniel Steelsoul", &["task"], "300 rotworms");
    game.hears("Daniel Steelsoul", &["mission", "yes"], "spider eggs");
    game.hunt("assert(me:quest('U8_1.TibiaTales.AgainstTheSpiderCult') == 1) me:set_quest('U8_1.TibiaTales.AgainstTheSpiderCult', 5)");
    game.hears("Daniel Steelsoul", &["mission"], "Here is your reward");
    game.hunt("has(814, 1)");

    game.hunt("me:forget_quest('U8_1.ToOutfoxAFoxQuest.Questline') me:forget_quest(hunting.QUEST .. 'BudrikMinos')");
    game.hears("Budrik", &["mission", "yes"], "Good luck!");
    game.hears("Budrik", &["mission"], "good luck finding my mining helmet");
    game.bring(139, 1);
    game.hears("Budrik", &["mission"], "Here take my spare helmet");
    game.hunt("has(139, 0) has(875, 1)");
    game.hears("Budrik", &["task", "yes"], "Hussah!");
    game.hunt("told('BudrikMinos', 0)");
    game.hears("Budrik", &["mission"], "5000 minotaurs");
    game.hunt("q('MonsterKillCount.MinotaurCount', 5000)");
    game.hears("Budrik", &["mission"], "only this ONE chance");
    game.hunt("told('BudrikMinos', 1) q('BudrikMinos', 2)");
    game.hears("Budrik", &["mission"], "duties as a foreman");
}

#[test]
#[ignore = "needs the content and the map"]
fn hunting_trolls_and_goblins() {
    let mut game = start();
    game.live(45_000);
    game.level(8);
    game.hears("Daniel Steelsoul", &["task", "no"], "150 goblins");
    game.hears("Daniel Steelsoul", &["task", "yes"], "trolls' den");
    game.hunt("told('TrollTask', 0) q('MonsterKillCount.TrollCount', 100)");
    game.hears("Daniel Steelsoul", &["task"], "trolls' forces back");
    game.hears("Daniel Steelsoul", &["task", "yes"], "Goblin den");
    game.hunt("told('GoblinTask', 0) q('MonsterKillCount.GoblinCount', 150)");
    game.hears("Daniel Steelsoul", &["task"], "goblin plague");
    game.hears(
        "Daniel Steelsoul",
        &["task", "goblins"],
        "Have a good hunt!",
    );
    game.hunt("told('GoblinTask', 0) told('TrollTask', 1)");
}
