// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What the NPCs of the great old quests want and give.

use super::*;

/// Who carries whatever it is given, with premium.
pub(super) fn strong() -> Game {
    let game = start();
    game.level(20);
    game.old("me:setCapacity(10000000)");
    game.bring(2_854, 1); // a backpack
    game
}

impl Game {
    /// Greets someone, says some words and gives the last answer.
    pub(super) fn ask(&mut self, name: &str, words: &[&str]) -> String {
        let npc = self.npc(name);
        self.visit(npc);
        self.talk("hi");
        let mut said = String::new();
        for word in words {
            said = self.talk(word).join(" ");
        }
        self.talk("bye");
        said
    }

    /// The same, and checks what was answered.
    pub(super) fn hears(&mut self, name: &str, words: &[&str], answer: &str) {
        let said = self.ask(name, words);
        assert!(said.contains(answer), "{name}, {words:?}: {said}");
    }

    pub(super) fn level(&self, level: u32) {
        let mut world = self.world.borrow_mut();
        let player = world.creature_mut(self.player).unwrap();
        let player = player.player_mut().unwrap();
        player.level = level;
        // As much as it takes, or the next experience would bring it down.
        let level = u64::from(level);
        player.experience = (level.pow(3) + 17 * level - 6 * level.pow(2) - 12) * 50 / 3;
        player.premium_until = u32::MAX;
    }

    /// The dead bureaucrats have one name. The first is the furthest south.
    fn bureaucrat(&self, number: u8) -> CreatureId {
        let world = self.world.borrow();
        let all = world
            .npcs()
            .filter(|(_, npc)| npc.name.starts_with("A Dead Bureaucrat"));
        let mut all: Vec<_> = all
            .map(|(id, _)| (world.creature(id).unwrap().position().y, id))
            .collect();
        all.sort_by_key(|(y, _)| std::cmp::Reverse(*y));
        all.get(usize::from(number) - 1).unwrap().1
    }

    /// Things for the player.
    pub(super) fn bring(&self, type_id: u16, count: u16) {
        self.check(&format!("assert(me:give({type_id}, {count}))"));
    }

    pub(super) fn check(&self, source: &str) {
        let source = format!("local me = world.player_named('Tester') {source}");
        if let Err(error) = self.engine.run("classics", &source) {
            panic!("{source}\n{error}");
        }
    }

    pub(super) fn old(&self, source: &str) {
        let source = format!("local me = Player('Tester') {source}");
        self.engine.run_old("classics", &source).unwrap();
    }

    pub(super) fn gold(&self, amount: u64) {
        self.old(&format!(
            "me:removeMoneyBank(me:getMoney() + me:getBankBalance()) me:setBankBalance({amount})"
        ));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn oldrak_blesses_axes_for_who_saw_the_oak() {
    let mut game = strong();
    let oak = "local done, progress = me:quest('U8_2.TheDemonOak.Done'), me:quest('U8_2.TheDemonOak.Progress') ";
    game.hears("Oldrak", &["axe"], "first talk about");
    game.hears("Oldrak", &["mission", "yes"], "How rude to lie");
    game.check("me:set_quest('U8_2.TheDemonOak.Progress', 1)");
    game.hears("Oldrak", &["demon oak", "no"], "What a pity");
    game.hears("Oldrak", &["demon oak", "yes"], "hallowed axe");
    game.check(&format!("{oak} assert(done == 0 and progress == 2)"));
    game.gold(1_500);
    game.hears("Oldrak", &["axe", "yes"], "There is no axe with you");
    game.bring(3274, 2);
    game.hears("Oldrak", &["axe", "yes"], "here we go");
    game.hears("Oldrak", &["axe", "yes"], "not enough of money");
    game.check("assert(me:carries(919) == 1 and me:carries(3274) == 1)");
    game.old("assert(me:getBankBalance() == 500)");
    game.hears("Oldrak", &["mission"], "until you've defeated");
    game.check(
        "me:set_quest('U8_2.TheDemonOak.Done', 1) me:set_quest('U8_2.TheDemonOak.Progress', 3)",
    );
    game.hears("Oldrak", &["mission"], "chopped down the demon oak");
    game.check(&format!("{oak} assert(done == 2)"));

    game.gold(1_000);
    game.hears("Oldrak", &["tible"], "complete the quest for the book");
    game.check("me:set_quest('U7_9.ThePitsOfInferno.ChestTible', 1)");
    game.hears("Oldrak", &["tible", "yes"], "Here is your");
    game.check("assert(me:carries(2836) == 1)");
    game.hears("Oldrak", &["myth"], "Yenny");
    game.check("assert(me:quest('U7_24.TheParadoxTower.TheFearedHugo') == 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_inquisition_from_the_guards_to_the_last_addon() {
    let mut game = strong();
    let at = |game: &Game, step: u32| {
        game.check(&format!(
            "assert(me:quest('U8_2.TheInquisitionQuest.Questline') == {step}, me:quest('U8_2.TheInquisitionQuest.Questline'))"
        ));
    };
    let quest = |game: &Game, step: u32| {
        game.check(&format!(
            "me:set_quest('U8_2.TheInquisitionQuest.Questline', {step})"
        ));
    };
    let henricus = "Henricus";
    game.hears(henricus, &["mission", "no"], "Then no");
    at(&game, 0);
    game.hears(henricus, &["join", "yes"], "member of the inquisition");
    game.hears(henricus, &["mission"], "field guide");
    game.hears(henricus, &["mission", "yes"], "haven't done");
    let short = ["trouble", "authorities"];
    let long = ["trouble", "authorities", "avoided", "gods would allow"];
    game.hears("Kulag, The Guard", &short, "honest watchman");
    game.hears("Kulag, The Guard", &short, "");
    game.hears("Grof, The Guard", &short, "laundry police");
    game.hears("Tim, The Guard", &long, "toothbrush");
    game.hears("Walter, The Guard", &long, "paradise");
    game.hears(henricus, &["mission", "yes"], "haven't done");
    let miles = [
        "trouble",
        "foresight of the authorities",
        "also for the gods",
        "trouble will arise in the near future",
    ];
    game.hears("Miles, The Guard", &miles, "keep away harm");
    game.check("assert(me:quest('U8_2.TheInquisitionQuest.Mission01') == 6)");
    game.hears(henricus, &["report", "yes"], "just a test");
    game.hears(henricus, &["mission"], "vial of holy water");
    game.check("assert(me:carries(133) == 1)");
    at(&game, 4);
    quest(&game, 5);
    game.hears(henricus, &["mission", "yes"], "grimoire");
    game.bring(7874, 1);
    game.hears(henricus, &["mission", "yes"], "work efficiently");
    game.hears(henricus, &["mission"], "Storkus");
    at(&game, 6);

    game.hears("Storkus", &["mission", "yes"], "20 ounces");
    game.hears("Storkus", &["mission", "yes"], "none with ye'");
    game.bring(5905, 15);
    game.hears("Storkus", &["mission", "yes"], "bring 5 more");
    game.bring(5905, 9);
    game.hears("Storkus", &["mission", "yes"], "Ask me for a {mission}");
    game.check("assert(me:carries(5905) == 4)");
    game.ask("Storkus", &["mission"]);
    game.hears("Storkus", &["mission"], "garlic necklaces");
    at(&game, 8);
    quest(&game, 9);
    game.hears("Storkus", &["mission"], "no his ring");
    game.bring(7924, 1);
    game.hears("Storkus", &["mission"], "Bring me these tokens");
    game.hears(henricus, &["mission", "yes"], "you've returned");
    game.bring(8192, 100);
    for left in [99, 95, 90, 80, 50, 0] {
        game.ask("Storkus", &["vampire lord token", "yes"]);
        game.check(&format!(
            "assert(me:carries(8192) == {left}, me:carries(8192))"
        ));
    }
    game.check("assert(me:carries(8191) == 1 and me:quest('U8_2.VampireHunterQuest.Door') == 1)");
    game.hears("Storkus", &["vampire lord token"], "");

    game.hears(henricus, &["flask"], "do not need");
    game.hears(henricus, &["mission"], "Liberty Bay");
    game.gold(1_000);
    game.hears(henricus, &["flask", "yes"], "new flask");
    game.hears(henricus, &["flask", "yes"], "enough money");
    quest(&game, 13);
    game.hears(henricus, &["mission", "yes"], "easy task");
    game.ask(henricus, &["mission"]);
    game.hears(henricus, &["mission"], "You need 20");
    game.bring(6499, 20);
    game.hears(henricus, &["mission"], "dedicated protector");
    game.hears(henricus, &["outfit"], "demon hunter outfit");
    game.check("assert(me:has_outfit('Demon Hunter') and not me:has_outfit('Demon Hunter', 1))");
    game.hears(henricus, &["mission"], "Ungreez");
    quest(&game, 19);
    game.hears(henricus, &["outfit"], "first addon");
    game.check("assert(me:has_outfit('Demon Hunter', 1) and not me:has_outfit('Demon Hunter', 2))");
    game.hears(henricus, &["mission"], "finally dead");
    game.hears(henricus, &["mission"], "shadow nexus");
    game.hears(henricus, &["mission", "yes"], "Come back when");
    quest(&game, 22);
    game.hears(henricus, &["mission", "yes"], "High Inquisitor");
    game.hears(henricus, &["blessing"], "cannot get this blessing");
    game.hears(henricus, &["outfit"], "final addon");
    game.check("assert(me:has_outfit('Demon Hunter', 3) and me:quest('U8_2.TheInquisitionQuest.RewardDoor') == 1)");
    quest(&game, 25);
    game.gold(0);
    game.hears(henricus, &["blessing"], "all five available");
    game.hears(henricus, &["blessing", "yes"], "enough money");
    game.gold(1_000_000);
    game.hears(henricus, &["blessing", "yes"], "all of five gods, Tester");
    game.hears(henricus, &["blessing", "yes"], "already have been blessed");
}

#[test]
#[ignore = "needs the content and the map"]
fn arkulius_revives_his_friend() {
    let mut game = strong();
    let arkulius = "Arkulius";
    game.level(79);
    for (vocation, soil, rare, reward) in [
        (1, 941, 946, 8_039),
        (6, 940, 947, 8_041),
        (3, 944, 942, 8_025),
        (4, 945, 948, 8_055),
    ] {
        game.check(&format!(
            "me:set_vocation({vocation}) me:set_quest('U8_2.ElementalSpheres.QuestLine', 0)
            me:set_quest('U8_2.ElementalSpheres.BossStorage', 0)"
        ));
        game.level(79);
        game.hears(arkulius, &["mission"], "I need experienced people");
        game.level(80);
        game.bring(soil, 1);
        game.hears(arkulius, &["mission"], "It must be fake");
        game.old(&format!("assert(me:removeItem({soil}, 1))"));
        game.hears(arkulius, &["mission"], "Are you in on it?");
        game.hears(arkulius, &["mission", "yes"], "don't waste time");
        game.hears(arkulius, &["mission"], "Come back when you've got it");
        game.bring(rare, 1);
        game.hears(arkulius, &["mission"], "It must be fake");
        game.check("me:set_quest('U8_2.ElementalSpheres.BossStorage', 1)");
        game.hears(arkulius, &["mission"], "LORD OF THE ELEMENTS");
        game.bring(954, 1);
        game.hears(arkulius, &["mission"], "AMAZING");
        game.check(&format!(
            "assert(me:carries({reward}) == 1 and me:carries(954) == 0)"
        ));
        game.old(&format!("assert(me:removeItem({rare}, 1))"));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn the_forms_of_the_dead_bureaucrats() {
    let mut game = strong();
    game.check("me:set_vocation(5)");
    let mut visit = |number: u8, words: &[&str], answer: &str| {
        let npc = game.bureaucrat(number);
        game.visit(npc);
        let hello = game.talk("hi").join(" ");
        assert!(!hello.is_empty());
        let mut said = String::new();
        for word in words {
            said = game.talk(word).join(" ");
        }
        game.talk("bye");
        assert!(said.contains(answer), "{number}, {words:?}: {said}");
        hello
    };
    let hello = visit(1, &["pumin", "somebody", "sorcerer", "pumin"], "");
    assert!(hello.contains("welcome to the atrium"), "{hello}");
    visit(4, &["pumin"], "");
    visit(1, &["pumin", "tester", "sorcerer"], "with your wand");
    visit(
        1,
        &["pumin", "tester", "sorcerer", "visit pumin"],
        "Form 356",
    );
    visit(
        4,
        &["pumin", "Tester", "sorcerer"],
        "S O R C E R E R, is that right?!",
    );
    visit(
        4,
        &["pumin", "Tester", "sorcerer", "356"],
        "you need Form 145",
    );
    visit(3, &["pumin", "Tester", "sorcerer"], "I was a sorcerer, too");
    visit(
        3,
        &["pumin", "Tester", "sorcerer", "145"],
        "I need Form 411 first",
    );
    let hello = visit(1, &["411", "no"], "permission to get Form 287");
    assert!(hello.contains("You again"), "{hello}");
    visit(3, &["145"], "");
    visit(2, &["287"], "Here you are");
    visit(1, &["411", "yes"], "Form 411. Come back anytime");
    visit(3, &["145"], "Here is Form 145");
    visit(4, &["356"], "here you are: Form 356");
    visit(1, &["356"], "INCREDIBLE");
    game.check(
        "me:teleport(world.position(32732, 32264, 15)) assert(me:position() == world.position(32786, 32308, 15))",
    );
}

/// Puts the hero at a step of the Gravedigger of Drefia.
fn drefia(game: &Game, step: u8) {
    game.check(&format!(
        "local G = 'U10_10.TheGravediggerOfDrefia.Mission'
        for i = 1, 76 do me:set_quest(G .. ('%02d'):format(i), i <= {step} and i ~= 18 and 1 or 0) end"
    ));
}

fn at_step(game: &Game, step: u8) {
    game.check(&format!(
        "local now = include('quests/drefia').step(me) assert(now == {step}, now)"
    ));
}

#[test]
#[ignore = "needs the content and the map"]
fn omrabas_and_the_five_pieces_of_his_scroll() {
    let mut game = strong();
    let name = "Omrabas";
    game.hears(name, &["mission", "yes"], "Two ghoul snacks");
    game.hears(name, &["yes"], "You don't have two ghoul snacks");
    at_step(&game, 1);
    // What he wants at each step, and the step it leads to.
    for (step, kind, count, words, answer, next) in [
        (1, 11_467, 2, &["yes"][..], "Splendid!", 2),
        (3, 9_647, 2, &["yes"], "Those will be adequate", 4),
        (6, 19_077, 1, &["give"], "Very good", 7),
        (9, 19_078, 1, &["yes"], "very nice specimen", 10),
        (12, 19_086, 1, &["yes"], "A snake?", 13),
        (42, 18_933, 1, &["scroll"], "This is it!", 43),
        (50, 18_933, 1, &["yes"], "second scroll piece", 51),
        (57, 18_933, 1, &["yes"], "It is my scroll piece", 58),
        (68, 18_933, 1, &["scroll"], "I'll take back my cape", 69),
        (72, 18_933, 1, &["restore"], "I knew I had made a copy", 73),
    ] {
        drefia(&game, step);
        game.bring(kind, count);
        game.hears(name, words, answer);
        at_step(&game, next);
        assert_eq!(game.carries(kind), 0, "{kind} stayed");
    }
    assert_eq!(game.carries(3_032), 2);
    assert_eq!(game.carries(3_030), 1);
    assert_eq!(game.carries(3_027), 3);
    // What he only says or hands out.
    for (step, words, answer, next) in [
        (4, &["mission"][..], "Crash the amphoras", 5),
        (7, &["mission"], "Brain Heater Machine", 8),
        (10, &["mission"], "used as intestines", 11),
        (13, &["undertake"], "Dragonsoul Altar", 14),
        (15, &["ready"], "Bonemarrow Altar", 17),
        (20, &["blood", "ready"], "anoint the Bloodgong Altar", 23),
        (26, &["yes"], "Fireglass Altar", 27),
        (29, &["proceed"], "Shadowthrone", 31),
        (34, &["mission", "yes"], "Go find a blood priest", 35),
        (43, &["mission"], "ask a shadow pupil", 44),
        (51, &["mission"], "copper key", 52),
        (58, &["mission"], "without a cape", 59),
        (69, &["mission"], "White Shade", 70),
    ] {
        drefia(&game, step);
        game.hears(name, words, answer);
        at_step(&game, next);
    }
    for kind in [19_085, 19_166, 19_132, 19_173, 19_148] {
        assert_eq!(game.carries(kind), 1, "{kind} is missing");
    }
    drefia(&game, 73);
    game.hears(name, &["mission", "yes"], "sacrificial stone");
    at_step(&game, 74);
    drefia(&game, 75);
    let npc = game.npc(name);
    game.visit(npc);
    let said = game.talk("hi").join(" ");
    assert!(said.contains("It failed!"), "{said}");
    at_step(&game, 76);
    assert_eq!(game.carries(19_136), 1, "no nail case");
}

#[test]
#[ignore = "needs the content and the map"]
fn who_keeps_the_pieces_in_drefia() {
    let mut game = strong();
    drefia(&game, 35);
    let name = "Tomruk The Ruddy";
    game.hears(name, &["scroll", "yes"], "two sterilised vials");
    assert_eq!(game.carries(19_100), 2);
    drefia(&game, 37);
    game.hears(name, &["blood", "yes"], "You haven't got any blood");
    game.bring(19_101, 1);
    game.bring(19_102, 1);
    game.hears(name, &["blood", "yes"], "Then pull the lightning lever");
    at_step(&game, 38);
    assert_eq!(game.carries(19_133), 1);
    drefia(&game, 40);
    game.hears(name, &["yes", "yes"], "Ask me for the");
    game.hears(name, &["scroll", "yes"], "HOLD STILL");
    at_step(&game, 42);
    assert_eq!(game.carries(18_933), 1);

    drefia(&game, 44);
    game.ask("Oblivion", &["mission", "yes"]);
    at_step(&game, 45);
    drefia(&game, 48);
    let words = ["mission", "yes", "bronze", "floating", "takesha antishu"];
    game.ask("Oblivion", &words);
    at_step(&game, 49);

    drefia(&game, 60);
    game.ask("Elyen Ravenlock", &["scroll", "artefact", "agreed"]);
    at_step(&game, 60);
    game.check("me:disguise_as(9, 600)");
    game.ask("Elyen Ravenlock", &["scroll", "artefact", "agreed"]);
    at_step(&game, 61);
    assert_eq!(game.carries(18_932), 1);
    drefia(&game, 66);
    game.ask("Elyen Ravenlock", &["mission", "yes"]);
    at_step(&game, 67);
    assert_eq!(game.carries(18_932), 0);

    drefia(&game, 70);
    game.ask("Zarifan", &["magic", "friendship", "lives", "forever"]);
    at_step(&game, 71);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_dwarfs_of_beregar() {
    let mut game = strong();
    let quest = |game: &Game, name: &str, step: i32| {
        game.check(&format!(
            "local now = me:quest('U8_4.TheHiddenCityOfBeregar.{name}') assert(now == {step}, '{name} ' .. now)"
        ));
    };
    let set = |game: &Game, name: &str, step: i32| {
        game.check(&format!(
            "me:set_quest('U8_4.TheHiddenCityOfBeregar.{name}', {step})"
        ));
    };
    // The elevator.
    game.hears("Xorlosh", &["mission", "yes"], "a blacksmith");
    game.bring(8_775, 2);
    game.ask("Xorlosh", &["mission"]);
    quest(&game, "GoingDown", 1);
    game.bring(8_775, 1);
    game.hears("Xorlosh", &["mission"], "HOLY MOTHER");
    quest(&game, "GoingDown", 2);
    assert_eq!(game.carries(8_775), 0);
    // The stolen ring.
    let words = ["mission", "ring", "grombur", "rerun", "rehal"];
    game.hears("Nokmir", &words, "wise enough");
    quest(&game, "JusticeForAll", 1);
    game.hears("Emperor Rehal", &["nokmir", "grombur"], "long shifts");
    game.hears("Grombur", &["nokmir", "rerun"], "lucky guy");
    quest(&game, "JusticeForAll", 3);
    set(&game, "JusticeForAll", 4);
    game.ask("Emperor Rehal", &["nokmir"]);
    quest(&game, "JusticeForAll", 4);
    game.bring(8_777, 1);
    game.hears("Emperor Rehal", &["nokmir"], "justice for all");
    game.hears("Nokmir", &["mission"], "You saved my life");
    quest(&game, "JusticeForAll", 6);
    quest(&game, "DoorNorthMine", 1);
    // The ale and the cake.
    game.hears("Grombur", &["mission", "yes"], "get me the ale");
    game.bring(8_774, 1);
    game.hears("Grombur", &["mission"], "SLUUUUUURP");
    quest(&game, "DoorSouthMine", 1);
    game.hears("Frafnar", &["mission", "yes"], "chocolate cake");
    game.ask("Bolfona", &["chocolate cake", "yes"]);
    quest(&game, "SweetAsChocolateCake", 1);
    game.bring(8_019, 1);
    let words = ["chocolate cake", "yes", "nobody"];
    game.hears("Bolfona", &words, "Never heard that name");
    game.hears("Frafnar", &["mission", "yes"], "my breakthrough");
    quest(&game, "DoorWestMine", 1);
    // The prince.
    game.hears("Emperor Rehal", &["mission", "yes"], "Find my son");
    game.hears("Xorlosh", &["tunnel"], "find that book");
    set(&game, "RoyalRescue", 5);
    game.hears("Tehlim", &["mission", "yes"], "Good luck");
    game.ask("Rehon", &["mission"]);
    quest(&game, "RoyalRescue", 6);
    game.bring(9_172, 1);
    game.hears("Rehon", &["mission"], "By the Gods");
    game.hears("Emperor Rehal", &["mission", "yes"], "dwarven legs");
    quest(&game, "RoyalRescue", 8);
    assert_eq!(game.carries(3_398), 1);
    // The greedy one, and the snake that wants poison.
    let words = ["offer", "yes", "golden mug"];
    game.hears("Pythius The Rotten", &["offer"], "YOU LITTLE MAGGOT");
    game.level(100);
    game.hears("Pythius The Rotten", &words, "NOT WORTH");
    game.bring(2_903, 1);
    game.hears("Pythius The Rotten", &words, "GRANT YOU ACCESS");
    game.check("me:teleport(world.position(32598, 31402, 15)) assert(me:position() == world.position(32601, 31397, 14))");
    let cobra = game.npc("Cobra");
    game.visit(cobra);
    assert!(game.talk("hi").join(" ").contains("Begone"));
    game.check("me:afflict('poison', 60, { 1 })");
    game.talk("hi");
    game.check("assert(me:position() == world.position(33396, 32836, 14), tostring(me:position())) assert(me:quest('U7_4.TheAncientTombs.ThalasTreasure') == 2)");
}

#[test]
#[ignore = "needs the content and the map"]
fn two_orders_and_only_one_of_them() {
    let mut game = strong();
    let rank = |game: &Game, order: &str, rank: u8| {
        game.check(&format!(
            "local rank = me:quest('U7_9.{order}Outfits.Outfits') assert(rank == {rank}, rank)"
        ));
    };
    game.hears("The Dream Master", &["join", "no"], "As you wish");
    game.hears("The Dream Master", &["join", "yes", "no"], "As you wish");
    rank(&game, "Nightmare", 0);
    game.hears(
        "The Bone Master",
        &["join", "yes", "yes"],
        "Welcome to the Brotherhood",
    );
    rank(&game, "Brotherhood", 1);
    game.ask("The Dream Master", &["join", "yes", "yes"]);
    rank(&game, "Nightmare", 0);
    game.hears(
        "The Bone Master",
        &["advancement", "yes"],
        "gather all essences",
    );
    game.bring(6499, 499);
    game.hears(
        "The Bone Master",
        &["demonic essence", "yes"],
        "gather all essences",
    );
    game.bring(6499, 1);
    game.hears("The Bone Master", &["advancement", "yes"], "Hyaena");
    game.bring(6499, 1_000);
    game.hears("The Bone Master", &["advancement", "yes"], "Death Dealer");
    game.bring(6499, 1_501);
    game.hears("The Bone Master", &["advancement", "yes"], "Dread Lord");
    rank(&game, "Brotherhood", 4);
    game.check(
        "assert(me:carries(6499) == 1 and me:carries(768) == 1 and me:carries(769) == 1 and me:carries(770) == 1 and me:carries(6432) == 1)",
    );
}

/// Asks for a mission, answers what comes next and tells where that leads.
fn serves(game: &mut Game, name: &str, words: &[&str], step: u32) {
    game.ask(name, words);
    game.check(&format!(
        "local at = me:quest('U8_4.InServiceOfYalahar.Questline') assert(at == {step}, '{name}: ' .. at)"
    ));
}

const YALAHAR: &str = "local function q(name, value) name = 'U8_4.InServiceOfYalahar.' .. name if value then me:set_quest(name, value) else return me:quest(name) end end ";

#[test]
#[ignore = "needs the content and the map"]
fn ten_missions_of_yalahar_and_two_sides() {
    let mut game = strong();
    let mission: &[&str] = &["mission"];
    let yes: &[&str] = &["mission", "yes"];
    let (good, bad) = ("Palimuth", "Yalahari");
    serves(&mut game, good, &["hi"], 0);
    serves(&mut game, good, yes, 4);
    serves(&mut game, good, mission, 5);
    serves(&mut game, good, yes, 5);
    game.check(&format!("{YALAHAR} q('Mission01', 5)"));
    serves(&mut game, good, yes, 6);
    serves(&mut game, good, yes, 7);
    // In any order, and each one once.
    for (index, guard) in ["Reed", "Tony", "Peter", "Hal", "Bruce", "Barry"]
        .iter()
        .enumerate()
    {
        let step = 8 + u32::try_from(index).unwrap();
        serves(&mut game, guard, &["report"], step);
        serves(&mut game, guard, &["report"], step);
    }
    serves(&mut game, good, yes, 13);
    serves(&mut game, "Oliver", &["report"], 14);
    serves(&mut game, good, yes, 15);
    serves(&mut game, good, mission, 16);
    serves(&mut game, good, mission, 16);
    game.check(&format!("{YALAHAR} q('NotesPalimuth', 1)"));
    serves(&mut game, good, mission, 17);
    serves(&mut game, bad, mission, 18);
    game.check(&format!("{YALAHAR} q('NotesAzerus', 1)"));
    serves(&mut game, bad, mission, 19);
    serves(&mut game, bad, mission, 20);
    serves(&mut game, good, mission, 21);
    serves(&mut game, bad, &["mission", "no"], 21);
    game.check(&format!("{YALAHAR} q('AlchemistFormula', 2)"));
    serves(&mut game, bad, yes, 21);
    serves(&mut game, bad, &["mission", "no"], 22);
    game.check(&format!("{YALAHAR} assert(q('GoodSide') == 1)"));
    serves(&mut game, bad, mission, 23);
    serves(&mut game, good, mission, 24);
    serves(&mut game, "Mr. West", mission, 25);
    serves(&mut game, good, mission, 26);
    serves(&mut game, bad, mission, 27);
    serves(&mut game, bad, mission, 28);
    serves(&mut game, good, mission, 29);
    serves(&mut game, "Tamerin", yes, 30);
    serves(&mut game, "Tamerin", &["animal cure"], 30);
    game.bring(8_819, 1);
    serves(&mut game, "Tamerin", &["animal cure"], 31);
    game.bring(8_820, 1);
    serves(&mut game, "Tamerin", &["morik"], 32);
    serves(&mut game, "Tamerin", &["mission", "cattle"], 32);
    serves(&mut game, bad, mission, 32);
    serves(&mut game, good, mission, 33);
    serves(&mut game, bad, mission, 34);
    serves(&mut game, bad, mission, 35);
    game.check("assert(me:carries(8822) == 1 and me:carries(8820) == 0)");
    serves(&mut game, good, mission, 36);
    game.check(&format!(
        "{YALAHAR} q('Questline', 37) assert(q('GoodSide') == 3 and q('BadSide') == 0)"
    ));
    serves(&mut game, good, mission, 37);
    game.bring(8_827, 1);
    // From here on with the other side.
    serves(&mut game, bad, mission, 39);
    serves(&mut game, bad, mission, 40);
    serves(&mut game, good, mission, 41);
    serves(&mut game, bad, mission, 41);
    game.check(&format!(
        "{YALAHAR} for _, name in ipairs({{ 'Inky', 'Splasher', 'Sharptooth' }}) do q('Quara' .. name, 1) end"
    ));
    serves(&mut game, "Maritima", &["quara"], 41);
    serves(&mut game, bad, mission, 43);
    serves(&mut game, bad, mission, 44);
    serves(&mut game, good, mission, 45);
    game.check(&format!("{YALAHAR} q('Questline', 46) q('MatrixState', 2)"));
    serves(&mut game, bad, mission, 47);
    serves(&mut game, bad, mission, 48);
    serves(&mut game, good, mission, 49);
    serves(&mut game, bad, yes, 50);
    game.check(&format!(
        "{YALAHAR} assert(q('GoodSide') == 3 and q('BadSide') == 3 and q('SideDecision') == 2)"
    ));
    serves(&mut game, good, mission, 50);
    serves(&mut game, bad, mission, 51);
    game.check(&format!(
        "{YALAHAR} assert(q('DoorToLastFight') == 1) q('Questline', 52)"
    ));
    serves(&mut game, good, mission, 53);
    game.check(&format!(
        "{YALAHAR} assert(me:has_outfit('Yalaharian', 0)) q('Questline', 54)"
    ));
    serves(&mut game, good, &["job", "yes"], 54);
    game.bring(9_041, 1);
    serves(&mut game, good, &["job", "yes"], 55);
    game.check("assert(me:has_outfit('Yalaharian', 2) and not me:has_outfit('Yalaharian', 1) and me:carries(9041) == 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn karith_wants_five_towns() {
    let mut game = strong();
    game.gold(1_000);
    game.hears("Karith", &["passage"], "let's make a deal");
    game.hears("Karith", &["thais", "yes"], "Don't waste my time");
    game.bring(8_762, 1);
    game.hears("Karith", &["thais", "yes"], "acceptable quality");
    game.hears(
        "Karith",
        &["thais"],
        "Do you want a passage to Thais for 200 gold?",
    );
    for (town, item) in [
        ("darashia", 8_760),
        ("venore", 8_759),
        ("carlin", 8_763),
        ("ankrahmun", 8_761),
    ] {
        game.bring(item, 1);
        game.ask("Karith", &[town, "yes"]);
        game.check(&format!("assert(me:carries({item}) == 0)"));
    }
    game.hears("Karith", &["sail"], "For the sake of profit");
    game.hears("Karith", &["port hope", "yes"], "Set the sails");
    game.check("assert(me:position() == world.position(32527, 32784, 6))");
    game.old("assert(me:getBankBalance() == 740)");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_guards_of_yalahar_let_pass() {
    let mut game = strong();
    game.hears("Peter", &["weather"], "I don't get paid enough");
    game.ask("Peter", &["pass", "trade"]);
    game.check("assert(me:position() == world.position(32854, 31302, 7), tostring(me:position()))");
}

#[test]
#[ignore = "needs the content and the map"]
fn a_guard_takes_you_to_the_foreigners() {
    let mut game = strong();
    game.ask("Tony", &["pass", "foreigner"]);
    game.check("assert(me:position() == world.position(32695, 31259, 7))");
}
