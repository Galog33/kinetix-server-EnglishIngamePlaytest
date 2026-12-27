// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What players and the staff say to have something done. Each command of the
//! server is said on the real map:
//!
//! `cargo test --release -p kinetix-lua --test commands -- --ignored`
#![allow(
    clippy::unwrap_used,
    clippy::indexing_slicing,
    clippy::field_reassign_with_default
)]

mod common;

use std::{
    io,
    sync::{Mutex, Once},
};

use common::Game;
use kinetix_core::Position;
use kinetix_game::{Creature, CreatureId, CreatureKind, Player, STAFF, Verdict};

const GOD: u8 = 6;
const TEMPLE: Position = Position::new(32_369, 32_241, 7);

static LOG: Mutex<Vec<u8>> = Mutex::new(Vec::new());

struct Log;

impl io::Write for Log {
    fn write(&mut self, bytes: &[u8]) -> io::Result<usize> {
        LOG.lock().unwrap().extend_from_slice(bytes);
        Ok(bytes.len())
    }

    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

/// What went wrong in scripts since the last time.
fn faults() -> Vec<String> {
    let log = String::from_utf8(std::mem::take(&mut *LOG.lock().unwrap())).unwrap();
    let wrong = log.lines().filter(|line| line.contains("ERROR"));
    wrong.map(str::to_owned).collect()
}

fn start() -> Game {
    static ONCE: Once = Once::new();
    ONCE.call_once(|| {
        tracing_subscriber::fmt()
            .with_ansi(false)
            .with_writer(|| Log)
            .init();
    });
    let (game, _) = Game::on_the_real_map();
    for list in ["outfits", "mounts"] {
        let path = common::content().join(format!("items/{list}.xml"));
        let text = std::fs::read_to_string(path).unwrap();
        game.world.borrow_mut().wardrobe.read(&text).unwrap();
    }
    set_rank(&game, game.player, GOD);
    game.world.borrow_mut().equip(game.player, Vec::new());
    game.run("world.players()[1]:give(2854)");
    game.told();
    faults();
    game
}

fn set_rank(game: &Game, id: CreatureId, rank: u8) {
    let mut world = game.world.borrow_mut();
    let player = world.creature_mut(id).and_then(Creature::player_mut);
    player.unwrap().rank = rank;
}

fn other(game: &Game, name: &str, character: u32, rank: u8) -> CreatureId {
    let mut player = Player::default();
    player.character = character;
    player.rank = rank;
    player.level = 50;
    player.vocation = 4;
    player.town = 8;
    player.capacity = 1_000_000;
    player.address = Some([10, 0, 0, 9].into());
    let at = Position::new(TEMPLE.x + 1, TEMPLE.y, TEMPLE.z);
    let mut creature = Creature::new(name, at, 500);
    creature.kind = CreatureKind::Player(Box::new(player));
    let mut world = game.world.borrow_mut();
    let id = world.add_creature(creature);
    world.equip(id, Vec::new());
    drop(world);
    game.engine.settle(game.now);
    id
}

fn say(game: &mut Game, text: &str) -> Vec<String> {
    game.now += 2_000;
    game.events();
    assert!(game.engine.say(game.player, text, game.now), "{text}");
    game.engine.settle(game.now);
    game.told()
}

/// { what is said, what has to be in one of the answers }; an empty answer
/// asks for no answer at all.
const SAID: &[(&str, &str)] = &[
    // Players.
    ("!balance", "bank balance is 0."),
    ("!deposit 10", ""),
    ("!withdraw 10", ""),
    ("!transfer Bela, 10", ""),
    ("!aol", ""),
    ("!bless", ""),
    ("!refill", ""),
    ("!commands", ""),
    ("!online", "2 players online"),
    ("!serverinfo", ""),
    ("!time", "and the time is"),
    ("!vip", "premium time"),
    ("!position", "32369, 32241, 7"),
    ("!flask on", "will not receive flasks"),
    ("!reward", ""),
    // Who breaks rules.
    ("/ban Bela, 7, stealing", ""),
    ("/ipban Bela, 7, stealing", ""),
    ("/unban Bela", ""),
    ("/mute Bela, 5", "Bela is muted for 5 minutes."),
    ("/unmute Bela", "Bela may speak again."),
    // Watching.
    ("/info Bela", ""),
    ("/mc", "Nobody plays more than one"),
    ("/spy Bela", ""),
    ("/listplayers all", ""),
    ("/active", ""),
    // Travel.
    ("/goto Bela", "Bela, 1 of 1."),
    ("/goto nobody at all", "There is no nobody at all"),
    ("/fiendish", "fiendish"),
    ("/influenced", "influenced"),
    ("/pos 32369, 32241, 7", ""),
    ("/pos", "32369, 32241, 7"),
    ("/c Bela", ""),
    ("/t Bela", "teleported Bela"),
    ("/t", ""),
    ("/town Venore", ""),
    ("/town Nowhere", "no such town"),
    ("/pos 32369, 32241, 7", ""),
    ("/a 1", ""),
    ("/pos 32369, 32241, 7", ""),
    ("/up", ""),
    ("/pos 32369, 32241, 7", ""),
    ("/down", ""),
    ("/pos 32369, 32241, 7", ""),
    ("/gotohouse", "There is no house."),
    ("/teleport 32369, 32241, 7", "It leads to 32369"),
    ("/r", ""),
    // Presence and looks.
    ("/b hello", ""),
    ("/ghost", "invisible"),
    ("/ghost", "visible again"),
    ("/afk on", "now AFK"),
    ("/afk off", "no longer AFK"),
    ("/looktype 130", ""),
    ("/looktype 65000", "no such look"),
    ("/getlook Bela", "look ="),
    ("/setlight 215", ""),
    ("/effect 3", ""),
    ("/distanceeffect 3", ""),
    ("/areasound 1001", ""),
    ("/internalsound 1001", ""),
    ("/globalsound 1001, 1002", ""),
    ("/ambientsound 1001", ""),
    ("/musicsound 1001", ""),
    // The server.
    ("/closeserver", "closed"),
    ("/openserver", "open"),
    ("/save 5", "every 5 minutes"),
    ("/save 0", "ended"),
    ("/save", "saved"),
    ("/clean", "Cleaned"),
    ("/countmonsters", "monsters in the world"),
    ("/listraid", ""),
    ("/raid rats", ""),
    ("/zones list", ""),
    ("/zones size, nowhere", "no such zone"),
    // Out of nothing.
    ("/i gold coin, 250", ""),
    ("/i 3043", ""),
    ("/i magic sword, 1, 3", ""),
    ("/i vial, 1", ""),
    ("/i no such thing", "no such item"),
    ("/addreward gold coin, 10", "10 x"),
    ("/inbox Bela, add, 3043", "was added"),
    ("/inbox Bela, remove, 3043", "1 x"),
    ("/addmoney Bela, 500", "Added 500 gold coins to Bela."),
    ("/m rat, 3", ""),
    ("/m demon, 1, fiendish", ""),
    ("/fiendish", "1 of 1"),
    ("/m demon, 1, 3", ""),
    ("/influenced", "1 of 1"),
    ("/pos 32369, 32241, 7", ""),
    ("/s rat", ""),
    ("/n Sam", ""),
    ("/goto sam", "Sam, 1 of 1."),
    ("/pos 32369, 32241, 7", ""),
    ("/spawn rat, 10", "every 10 seconds"),
    ("/spawn", "will not come back"),
    ("/r all", ""),
    ("/rewardbag 0", "There are these bags"),
    // Characters.
    ("/addskill Bela, level, 5", "gained 5 of level"),
    ("/addskill Bela, magic, 2", "gained 2 of magic"),
    ("/addskill Bela, sword, 3", "gained 3 of sword"),
    ("/addmount Bela, all", "new mounts"),
    ("/addmount Bela, no such", "no such mount"),
    ("/addaddon Bela, all, 3", "every outfit"),
    ("/addtitle Bela, 23", "received the title"),
    ("/settitle Bela, 23", "Done."),
    ("/addbadge Bela, 1", ""),
    ("/addachievement Bela, 1", "given to Bela"),
    ("/checkachievements Bela", ""),
    ("/removeachievement Bela, 1", "taken from Bela"),
    ("/resetcd", ""),
    ("/clearcooldown Grand Master Oberon", "may fight"),
    ("/proficiency 100", "no weapon"),
    ("/hireling Rosa, female", ""),
    ("/clearhirelingstats", ""),
    ("/owner Bela", "not inside a house"),
    ("/attr tier, 2", "no item"),
    ("/attr health, 50", ""),
    // Hunting.
    ("/addcharms Bela, 100", "100 charm points"),
    ("/addminorcharms Bela, 100", "100 minor"),
    ("/charmrunes Bela", "every charm"),
    ("/resetcharms Bela", "no charms"),
    ("/charmexpansion Bela", "expansion"),
    ("/setbestiary Bela, rat, 10", "10 kills of rat"),
    ("/setbestiary Bela, all, 10", "every monster"),
    ("/addbosskill 3, Grand Master Oberon, Bela", "3 kills"),
    ("/setdusts Bela, 50", "50 of"),
    ("/adddusts Bela, 10", "60 of"),
    ("/removedusts Bela, 20", "40 of"),
    ("/getdusts Bela", "has 40 of"),
    ("/adddustlevel Bela, 5", "may keep"),
    ("/setfiendish", ""),
    ("/openforge", ""),
    // What only works for who has something.
    ("/addmoney Tester, 1000000", "Added 1000000"),
    ("!aol", "You have bought an amulet of loss"),
    ("!bless", ""),
    ("!balance", "bank balance is 9"),
    ("!withdraw 100", "withdrawn 100"),
    ("!deposit all", "deposited 100 gold"),
    ("!transfer Bela, 10", "transferred 10 gold coins to Bela"),
    ("/i 29429", ""),
    ("/i silver token, 5", ""),
    (
        "!refill",
        "Refilled pendulet for a total of 2 silver tokens.",
    ),
    ("/i magic sword, 1, 3", ""),
    ("/m demon", ""),
    ("/goto demon", "Demon, 1 of"),
    ("/a 1", ""),
    ("/c demon", ""),
    // Data.
    ("/setstorage 5000, 3, Bela", "is 3 now"),
    ("/getstorage Bela, 5000", "is 3."),
    ("/setkv test.name, 12, Bela", "is 12 now"),
    ("/getkv test.name, Bela", "is 12."),
    ("/getallkv Bela", ""),
];

#[test]
#[ignore = "needs the content and the map"]
fn every_command_does_what_it_says() {
    let mut game = start();
    let bela = other(&game, "Bela", 8, 1);
    let mut wrong = Vec::new();
    for (text, answer) in SAID {
        let told = say(&mut game, text);
        if !told.iter().any(|line| line.contains(answer)) && !answer.is_empty() {
            wrong.push(format!("{text}: {told:?}"));
        }
        // Where nothing is expected, what was said shows on a failed run.
        if answer.is_empty() && !told.is_empty() {
            println!("{text}: {told:?}");
        }
        wrong.extend(faults().into_iter().map(|fault| format!("{text}: {fault}")));
    }
    // None may be forgotten here, also as new ones come.
    game.events();
    game.run(
        "local names = {}
         for _, it in ipairs(world.commands(6)) do names[#names + 1] = it.usage end
         world.players()[1]:message(table.concat(names, ';'))",
    );
    let known = game.told().pop().unwrap();
    let later = ["/shutdown", "/closeserver", "/kick"];
    for usage in known.split(';') {
        let word = usage.split([' ', ',']).next().unwrap();
        let was_said = SAID
            .iter()
            .any(|(text, _)| text.split(' ').next() == Some(word));
        if !was_said && !later.contains(&word) {
            println!("never said: {usage}");
        }
    }
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
    assert_eq!(
        say(&mut game, "/kick Bela"),
        ["Bela was sent out of the game."]
    );
    // The server takes away who asked to leave or was told to.
    assert_eq!(game.world.borrow_mut().take_leavers(), [bela]);
    assert_eq!(faults(), Vec::<String>::new());
}

#[test]
#[ignore = "needs the content and the map"]
fn the_staff_decides_about_those_below_and_leaves_note() {
    let mut game = start();
    other(&game, "Bela", 8, 1);
    other(&game, "Boss", 9, GOD);
    set_rank(&game, game.player, 1);
    // To a player no command of the staff exists, not even its name.
    for (text, _) in SAID.iter().filter(|(text, _)| text.starts_with('/')) {
        assert!(!game.engine.say(game.player, text, game.now), "{text}");
    }
    assert!(game.world.borrow_mut().take_deeds().is_empty());
    set_rank(&game, game.player, STAFF);
    assert!(!game.engine.say(game.player, "/i gold coin", game.now));
    assert!(!game.engine.say(game.player, "/setkv a, 1", game.now));

    game.world.borrow_mut().take_verdicts();
    say(&mut game, "/ban Bela, 7, stealing, and lying");
    set_rank(&game, game.player, 5);
    say(&mut game, "/ipban Bela, 30, bots");
    let refused = "You cannot do this to someone of your rank or above.";
    for text in ["/ipban Boss, 30, x", "/kick Boss", "/spy Boss", "/c Boss"] {
        assert_eq!(say(&mut game, text), [refused], "{text}");
    }
    for text in [
        "/ban Bela, -1, x",
        "/ban Bela, 1e3, x",
        "/ban Bela, 9999, x",
    ] {
        assert!(say(&mut game, text)[0].contains("must be a whole number"));
    }
    for text in ["/ban Bela", "/ban Bela, 7", "/ban"] {
        assert_eq!(say(&mut game, text), ["Use: /ban name, days, reason"]);
    }
    let verdicts = game.world.borrow_mut().take_verdicts();
    let ban = |days, reason: &str, address| {
        let (name, reason) = ("Bela".into(), reason.into());
        let verdict = Verdict::Ban {
            name,
            days,
            reason,
            address,
        };
        (game.player, verdict)
    };
    assert_eq!(
        verdicts,
        [ban(7, "stealing, and lying", false), ban(30, "bots", true)]
    );
    let deeds = game.world.borrow_mut().take_deeds();
    assert_eq!(deeds[0].words, "/ban Bela, 7, stealing, and lying");
    assert_eq!(deeds.len(), 12, "also what was refused");
    assert_eq!(faults(), Vec::<String>::new());
}

/// Commands about what stands in front, and about the house one is in.
#[test]
#[ignore = "needs the content and the map"]
fn some_commands_need_something_in_front() {
    let mut game = start();
    let bela = other(&game, "Bela", 8, 1);
    let front = Position::new(TEMPLE.x, TEMPLE.y + 1, TEMPLE.z);
    game.run("world.players()[1]:turn(2)");
    let create = |game: &Game, name: &str| {
        let mut world = game.world.borrow_mut();
        world.create_monster(name, front, None, true).unwrap()
    };
    let demon = create(&game, "Demon");
    say(&mut game, "/setfiendish");
    assert_eq!(say(&mut game, "/fiendish"), ["Demon, 1 of 1."]);
    say(&mut game, "/pos 32369, 32241, 7");
    say(&mut game, "/attr health, 5000");
    let health = |game: &Game, id| game.world.borrow().creature(id).map(Creature::health);
    assert_eq!(health(&game, demon), Some(5_000));
    assert_eq!(say(&mut game, "/attr town, 5"), ["Only players have that."]);
    say(&mut game, "/r");
    assert_eq!(health(&game, demon), None);
    game.world.borrow_mut().teleport(bela, front).unwrap();
    let mana = |game: &Game| {
        let world = game.world.borrow();
        let player = world.creature(bela).and_then(Creature::player);
        player.map(|player| player.mana)
    };
    say(&mut game, "/attr max_mana, 900");
    for wanted in [800, 200] {
        say(&mut game, &format!("/attr mana, {wanted}"));
        assert_eq!(mana(&game), Some(wanted));
    }
    assert!(say(&mut game, "/r")[0].contains("Use /kick"));
    assert!(health(&game, bela).is_some());

    let file = std::fs::read_to_string(common::content().join("world/otservbr-house.xml"));
    let houses = kinetix_data::houses::read(&file.unwrap()).unwrap();
    let (house, entry) = (houses[0].id, houses[0].entry);
    game.world.borrow_mut().load_houses(houses);
    let inside = (0..400)
        .map(|n| Position::new(entry.x + n % 20 - 10, entry.y + n / 20 - 10, entry.z))
        .find(|&at| {
            let world = game.world.borrow();
            world
                .house_at(at)
                .is_some_and(|found| found.plan.id == house)
        });
    game.place(inside.unwrap());
    assert_eq!(say(&mut game, "/owner Bela"), ["The house is of Bela now."]);
    say(&mut game, "/gotohouse Bela");
    assert_eq!(game.position(), entry);
    game.place(inside.unwrap());
    assert_eq!(
        say(&mut game, "/owner none"),
        ["The house is of nobody now."]
    );
    assert_eq!(faults(), Vec::<String>::new());
}
