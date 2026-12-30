// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Who asks for something in Upper Roshamuul, under Rathleton and among the fae.

use super::classics::strong;
use super::*;

fn say(game: &mut Game, words: &str, told: &str) {
    let said = game.talk(words).join(" ");
    assert!(said.contains(told), "{words}: {said}");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_dream_butterfly_and_morax_ask_for_help() {
    const DREAMS: &str = "local dreams = include('quests/upper_roshamuul')";
    let mut game = strong();
    let butterfly = game.npc("Dream Butterfly");
    game.visit(butterfly);
    say(&mut game, "hi", "stranger, stranger");
    say(&mut game, "help", "broken dreams to {mend}");
    say(&mut game, "horrors", "a hundred");
    say(&mut game, "yes", "one and all");
    say(&mut game, "horrors", "0 of 100");
    game.deed(&format!(
        "{DREAMS} for _ = 1, 100 do dreams.advance(me, 'Horrors') end"
    ));
    say(&mut game, "horrors", "Let's see");
    say(&mut game, "yes", "distilled quintessence");
    game.deed("carries(20138, 3) has('Ending the Horror')");
    say(&mut game, "horrors", "Come again later");
    say(&mut game, "soothe", "Will you {soothe} them");
    say(&mut game, "yes", "dream sand in their eyes");
    game.deed(&format!(
        "{DREAMS} carries(20048, 1) for _ = 1, 5 do dreams.advance(me, 'Soothe') end"
    ));
    say(&mut game, "soothe", "lake of tar");
    say(&mut game, "soothe", "lake of tar");
    game.deed(&format!("{DREAMS} assert(dreams.get(me, 'Soothe') == 2)"));
    say(&mut game, "mend", "Will you {mend} them");
    say(&mut game, "yes", "Seek, seek");
    game.talk("bye");

    let morax = game.npc("Morax");
    game.visit(morax);
    say(&mut game, "hi", "hm? Oh - hello");
    say(&mut game, "terrors", "must be... {killed}");
    say(&mut game, "yes", "Yes. Good. Go");
    game.deed(&format!(
        "{DREAMS} for _ = 1, 100 do dreams.advance(me, 'Terrors') end"
    ));
    say(&mut game, "terrors", "<mumble> terror?");
    say(&mut game, "yes", "sleep easier");
    game.deed("carries(20138, 5) me:hand(20047, 3)");
    say(&mut game, "ancient dreams", "for me?");
    say(&mut game, "yes", "old dreams");
    game.deed("carries(20138, 6) carries(20047, 0)");
    say(&mut game, "waters", "Will you... help?");
    say(&mut game, "yes", "pendulum");
    game.deed(&format!(
        "{DREAMS} carries(20141, 1) dreams.set(me, 'Waters', 2)"
    ));
    say(&mut game, "waters", "flow again");
    say(&mut game, "parched", "only in my dreams");
    game.deed(&format!(
        "{DREAMS} lacks('Sleepwalking') me:hand(20210) dreams.set(me, 'Tea', 1)"
    ));
    say(&mut game, "parched", "How did you");
    game.deed("carries(20062, 1) has('Sleepwalking')");
}

#[test]
#[ignore = "needs the content and the map"]
fn dr_merlay_writes_to_rathleton() {
    let mut game = strong();
    let roswitha = game.npc("Roswitha");
    game.visit(roswitha);
    game.talk("hi");
    say(&mut game, "pint", "on the house");
    say(&mut game, "pint", "already had one");
    game.deed("carries(21137, 1) me:take(3031, me:carries(3031)) me:take(3035, me:carries(3035)) me:hand(3031, 10)");
    say(&mut game, "drink", "10 gold");
    say(&mut game, "yes", "Here you are");
    game.deed("carries(21137, 2) carries(3031, 0)");
    game.talk("bye");
    let merlay = game.npc("Dr Merlay");
    game.visit(merlay);
    say(&mut game, "hi", "{hideous}");
    say(&mut game, "help", "Would you really help me");
    say(&mut game, "yes", "Here they are");
    game.deed("carries(21141, 1)");
    game.talk("bye");
    for (name, word) in [
        ("Maro", "message"),
        ("Alaistar", "letter"),
        ("Azalea", "letter"),
        ("Fyodor", "letter"),
        ("Emily", "letter"),
    ] {
        let who = game.npc(name);
        game.visit(who);
        game.talk("hi");
        assert!(!game.talk(word).is_empty(), "{name}");
        assert!(!game.talk("yes").is_empty(), "{name}");
        if name == "Alaistar" {
            game.deed("me:take(21154, 1)");
            say(&mut game, "lost", "another one");
        }
        game.talk("bye");
    }
    game.deed("carries(21141, 0) carries(21154, 1) carries(21213, 1) me:take(21154, 1) me:take(21213, 1) me:hand(21216)");
    game.visit(merlay);
    game.talk("hi");
    say(&mut game, "cool gloothy mixture", "particle accelerator");
    game.deed("me:take(21216, 1) me:hand(21142) me:set_quest('U10_50.OramondQuest.DrMerlay.Pill', 1) me:set_quest('U10_50.OramondQuest.VotingPoints', 0)");
    say(&mut game, "help", "pill ready");
    say(&mut game, "yes", "one more vote");
    game.deed("carries(21142, 0) assert(me:quest('U10_50.OramondQuest.VotingPoints') == 1)");
    say(&mut game, "help", "already done so much");
}

#[test]
#[ignore = "needs the content and the map"]
fn doubleday_pays_for_what_was_killed_in_order() {
    const ORAMOND: &str = "local oramond = include('quests/oramond') local wrong = { ['Glooth Golem'] = 'Devourer', Devourer = 'Glooth Golem', ['Glooth Anemone'] = 'Devourer' }";
    let mut game = strong();
    game.deed(&format!("{ORAMOND} for _ = 1, 38 do oramond.slay(me, oramond.next_of_chain(me)) end
        assert(oramond.chains(me) == 9, oramond.chains(me)) lacks('Combo Master')
        oramond.slay(me, oramond.next_of_chain(me)) has('Combo Master') assert(oramond.chains(me) == 10)"));
    let doubleday = game.npc("Doubleday");
    game.visit(doubleday);
    game.talk("hi");
    say(&mut game, "combinatorics", "10 consecutive chains");
    say(&mut game, "yes", "That's 10 chains");
    say(&mut game, "combinatorics", "0 consecutive chains");
    say(&mut game, "yes", "nothing to report");
    say(&mut game, "exchange", "helped me 10 times");
    game.talk("10");
    say(&mut game, "yes", "10 genuine votes");
    game.deed(&format!("{ORAMOND} for _ = 1, 12 do oramond.slay(me, oramond.next_of_chain(me)) end assert(oramond.chains(me) == 1)
        oramond.slay(me, wrong[oramond.next_of_chain(me)]) assert(oramond.chains(me) == 0)"));
}

#[test]
#[ignore = "needs the content and the map"]
fn the_fae_have_parts_of_a_map() {
    let mut game = strong();
    let fairy = game.npc("Tooth Fairy");
    game.visit(fairy);
    game.talk("hi");
    say(&mut game, "mission", "lost a milk tooth");
    say(&mut game, "yes", "How kind");
    game.deed("carries(25302, 3) me:take(25302, 1)");
    say(&mut game, "mission", "are waiting");
    game.deed("carries(25302, 3) local t = include('quests/fairy_treasure') for n = 1, 3 do t.add(me, 'MilkTeeth', n) t.add(me, 'Presents', n) end me:hand(25303, 3)");
    say(&mut game, "mission", "part of an old {map}");
    game.deed("carries(24943, 1) carries(25303, 0) lacks('Toothfairy Assistant')");
    say(&mut game, "teeth", "{orc tooth}");
    for (item, name) in [
        (10_196, "orc tooth"),
        (22_649, "shark teeth"),
        (9_685, "vampire teeth"),
        (5_893, "perfect behemoth fang"),
        (10_275, "carrion worm fang"),
        (22_052, "werewolf fangs"),
    ] {
        game.talk(name);
        say(&mut game, "yes", "you have none");
        game.deed(&format!("me:hand({item})"));
        game.talk(name);
        say(&mut game, "yes", "What a beauty");
        say(&mut game, name, "already have");
    }
    game.deed("carries(3026, 6) has('Toothfairy Assistant')");
    game.talk("bye");
    let tree = game.npc("Tired Tree");
    game.visit(tree);
    game.talk("hi");
    game.talk("map");
    say(&mut game, "yes", "about dryads");
    game.talk("map");
    game.talk("yes");
    say(&mut game, "a book", "not about dryads");
    game.talk("map");
    game.talk("yes");
    say(&mut game, "The Seeds of Life", "Now I can sleep");
    game.talk("bye");
    let stone = game.npc("Grumpy Stone");
    game.visit(stone);
    game.talk("hi");
    say(&mut game, "mission", "with a rake");
    say(&mut game, "yes", "five of us");
    say(&mut game, "mission", "still itches");
    game.deed(
        "local t = include('quests/fairy_treasure') for n = 1, 5 do t.add(me, 'Scratched', n) end",
    );
    say(&mut game, "mission", "big fly agaric");
    game.deed("carries(24943, 1) carries(24944, 1) carries(24945, 1)");
}
