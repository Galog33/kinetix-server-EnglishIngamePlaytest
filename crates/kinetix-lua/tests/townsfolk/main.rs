// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The NPCs of Canary in their places. Needs its folder:
//!
//! `cargo test --release -p kinetix-lua --test townsfolk -- --ignored`
#![allow(clippy::unwrap_used, clippy::panic)]

mod bigfoots_burden;
mod classics;
#[path = "../common/mod.rs"]
mod common;
mod deeds;
mod exchanges;
mod fairies;
mod farmine;
mod feyrist;
mod grimvale;
mod hunting;
mod rathleton;
mod spoken_trades;
mod svargrond;
mod wrath;

use std::{collections::BTreeMap, fs, fs::File};

use common::{Game, own_scripts};
use kinetix_core::{GuildBook, GuildRank, GuildRecord, Position};
use kinetix_data::{items::ItemTypes, map::BaseMap, spawns};
use kinetix_game::{Creature, CreatureId, CreatureKind, Deal, GameEvent, Player, World};
use kinetix_lua::Folders;

const COIN: u16 = 3031;
const CRYSTAL: u16 = 3043;
const ROPE: u16 = 3003;
const SHOVEL: u16 = 3457;

fn start() -> Game {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let map = content.join("world/otservbr.otbm");
    let map = BaseMap::load(File::open(map).unwrap(), &types).unwrap();
    let mut world = World::new(map, types);
    world.number_items_from(1_000);
    for looks in ["mounts", "outfits"] {
        let list = fs::read_to_string(content.join(format!("items/{looks}.toml")));
        world.wardrobe.read(&list.unwrap()).unwrap();
    }
    let game = Game::new(world, Position::new(32_369, 32_241, 7));
    let folders = Folders {
        own: own_scripts(),
        ported: Some(content.clone()),
    };
    let report = game.engine.load(&folders).unwrap();
    println!("broken: {:#?}", report.broken);
    println!(
        "{} files, {} ready, {} waiting, {:?}, {} MB",
        report.files,
        report.ready,
        report.waiting.len(),
        report.waiting.first(),
        game.engine.memory() / 1_048_576
    );
    let mut needs = BTreeMap::new();
    let mut without = 0;
    for reason in &report.waiting {
        if let Some((file, names)) = reason.split_once(" needs ")
            && file.contains("/npc/")
        {
            without += 1;
            for name in names.split(", ") {
                *needs.entry(name.to_owned()).or_insert(0) += 1;
            }
        }
    }
    let mut needs: Vec<_> = needs.into_iter().collect();
    needs.sort_by_key(|(_, count)| -count);
    println!("{without} functions of NPCs wait for {needs:?}");
    let places = fs::read_to_string(content.join("world/otservbr-npc.xml"));
    let places = spawns::read(&places.unwrap()).unwrap();
    let (settled, unknown) = game.world.borrow_mut().settle_npcs(&places);
    println!("{settled} NPCs settled; without a kind: {unknown:?}");
    assert!(settled > 900);
    game.engine.startup(game.now);
    game
}

impl Game {
    fn npc(&self, name: &str) -> CreatureId {
        let world = self.world.borrow();
        let found = world.npcs().find(|(_, npc)| *npc.name == *name);
        found.unwrap_or_else(|| panic!("no {name}")).0
    }

    fn npc_on(&self, name: &str, floor: u8) -> CreatureId {
        let world = self.world.borrow();
        let found = world.npcs().find(|(id, npc)| {
            *npc.name == *name && world.creature(*id).unwrap().position().z == floor
        });
        found.unwrap_or_else(|| panic!("no {name}")).0
    }

    /// Goes to a free tile beside someone.
    fn visit(&mut self, npc: CreatureId) {
        let there = self.world.borrow().creature(npc).unwrap().position();
        let sides = [
            (0, 1),
            (1, 0),
            (0, -1),
            (-1, 0),
            (1, 1),
            (-1, -1),
            (0, 2),
            (2, 0),
            (0, -2),
        ];
        let went = sides.into_iter().any(|(dx, dy)| {
            let place = there.offset(dx, dy, 0).unwrap();
            let mut world = self.world.borrow_mut();
            world.things_at(place) > 0 && world.teleport(self.player, place).is_ok()
        });
        assert!(went, "nobody gets near {there:?}");
        self.engine.settle(self.now);
        self.live(1_000);
        self.events();
    }

    /// Says something and gives what was answered.
    fn talk(&mut self, text: &str) -> Vec<String> {
        self.world.borrow_mut().address(self.player, text, true);
        self.engine.settle(self.now);
        self.live(4_000);
        let events = self.events();
        let answers = events.into_iter().filter_map(|event| match event {
            GameEvent::Answered { text, .. } => Some(text.to_string()),
            GameEvent::Told { text, .. } => Some(format!("[{text}]")),
            _ => None,
        });
        answers.collect()
    }

    fn deal(&mut self, type_id: u16, count: u16, buys: bool) -> Vec<String> {
        self.now += 1_000;
        let deal = Deal {
            type_id,
            amount: 0,
            count,
            option: false,
            in_bags: false,
        };
        let mut world = self.world.borrow_mut();
        world.set_time(self.now);
        let done = if buys {
            world.buy(self.player, deal)
        } else {
            world.sell(self.player, deal)
        };
        drop(world);
        done.unwrap();
        self.engine.settle(self.now);
        self.told()
    }

    fn carries(&self, type_id: u16) -> u32 {
        self.world
            .borrow()
            .count_carried(self.player, type_id, None)
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn captain_dreadnought_sails_to_the_chosen_town() {
    let mut game = start();
    game.world.borrow_mut().set_vocation(game.player, 2);
    let captain = game.npc("Captain Dreadnought");
    for (name, town, destination) in [
        ("thais", 8, Position::new(32_310, 32_210, 6)),
        ("carlin", 6, Position::new(32_387, 31_820, 6)),
    ] {
        game.visit(captain);
        game.talk("hi");
        game.talk("sail");
        let question = game.talk(name).join(" ");
        assert!(question.to_lowercase().contains(name), "{question}");
        game.talk("yes");
        assert_eq!(game.position(), destination, "{name}");
        let world = game.world.borrow();
        assert_eq!(
            world.creature(game.player).unwrap().player().unwrap().town,
            town
        );
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn npcs_of_canary_talk_trade_and_keep_money() {
    let mut game = start();
    game.run("local it = world.players()[1]; assert(it:give(2854)); assert(it:give(3043, 3))");
    let me = game.player;

    let shopkeeper = game.npc("Al Dee");
    game.visit(shopkeeper);
    let hello = game.talk("hi");
    println!("{hello:?}");
    assert!(
        hello.iter().any(|text| text.contains("Tester")),
        "{hello:?}"
    );
    assert_eq!(game.world.borrow().topic(shopkeeper, me), Some(0));
    let trade = game.talk("trade");
    println!("{trade:?}");
    assert!(game.world.borrow().shop_of(me).is_some());
    println!("{:?}", game.deal(ROPE, 2, true));
    assert_eq!(game.carries(ROPE), 2);
    let paid = 30_000 - game.world.borrow().purse(me);
    assert_eq!(paid, 100);
    let sold = game.deal(ROPE, 1, false);
    assert!(
        sold.contains(&"Sold 1x rope for 8 gold.".to_owned()),
        "{sold:?}"
    );
    assert_eq!(game.carries(ROPE), 1);
    assert_eq!(game.world.borrow().purse(me), 29_908);
    println!("{:?}", game.deal(SHOVEL, 1, true));
    // Going away ends it.
    let home = Position::new(32_369, 32_241, 7);
    game.place(home);
    assert!(game.world.borrow().shop_of(me).is_none());
    assert_eq!(game.world.borrow().topic(shopkeeper, me), None);

    // The day may have drawn the bank robbery.
    game.run("include('bank_robbery').give_back('Thais')");
    let banker = game.npc("Naji");
    game.visit(banker);
    println!("{:?}", game.talk("hi"));
    let before = game.world.borrow().purse(me);
    println!("{:?}", game.talk("deposit all"));
    println!("{:?}", game.talk("yes"));
    assert_eq!(game.world.borrow().bank(me), before);
    assert_eq!(game.carries(COIN) + game.carries(CRYSTAL), 0);
    println!("{:?}", game.talk("withdraw 1234"));
    println!("{:?}", game.talk("yes"));
    assert_eq!(game.world.borrow().purse(me), 1_234);
    assert_eq!(game.world.borrow().bank(me), before - 1_234);
    println!("{:?}", game.talk("balance"));
    gold_for_who_is_away(&mut game);
    gold_of_the_guild(&mut game);
    println!("{:?}", game.talk("bye"));
    assert_eq!(game.world.borrow().topic(banker, me), None);
}

/// The bank asks who has the name before it says anything.
fn gold_for_who_is_away(game: &mut Game) {
    let me = game.player;
    let before = game.world.borrow().bank(me);
    let ask = |game: &mut Game, found: Option<(u32, &str, u8)>| {
        let said = game.talk("transfer 100 to bia the brave");
        assert_eq!(said, Vec::<String>::new());
        let sought = game.world.borrow_mut().take_sought();
        assert_eq!(sought, [(me, "bia the brave".to_owned())]);
        game.engine.named(me, "bia the brave", found, game.now);
        game.live(4_000);
        let events = game.events().into_iter();
        let said = events.filter_map(|event| match event {
            GameEvent::Answered { text, .. } => Some(text.to_string()),
            _ => None,
        });
        said.collect::<Vec<_>>().join(" ")
    };
    assert!(ask(game, None).contains("does not exist"));
    // The answer is good for a while.
    let said = game.talk("transfer 100 to Bia the Brave").join(" ");
    assert!(said.contains("does not exist"), "{said}");
    game.engine
        .named(me, "bia the brave", Some((9, "Bia the Brave", 4)), game.now);
    let said = game.talk("transfer 100 to bia the brave").join(" ");
    assert!(
        said.contains("transfer 100 gold to Bia the Brave"),
        "{said}"
    );
    println!("{:?}", game.talk("yes"));
    assert_eq!(game.world.borrow().bank(me), before - 100);
    let paid = game.world.borrow_mut().take_payments();
    let [paid] = &*paid else {
        panic!("one payment is expected: {paid:?}");
    };
    assert_eq!((paid.character, paid.gold), (9, 100));
}

/// Says something to the banker and gives the whole answer.
fn hear(game: &mut Game, words: &str) -> String {
    game.talk(words).join(" ")
}

fn gold_of_the_guild(game: &mut Game) {
    let me = game.player;
    let guild = |id, name: &str, level| GuildRecord {
        id,
        name: name.into(),
        ranks: vec![GuildRank {
            id: id * 10,
            name: "Rank".into(),
            level,
            goal: None,
        }],
        ..GuildRecord::default()
    };
    let sit = |game: &Game, level| {
        let mut world = game.world.borrow_mut();
        world.load_guilds(GuildBook {
            guilds: vec![guild(1, "Knights", level), guild(2, "Mages", 3)],
            ..GuildBook::default()
        });
        world.join_guild(me, 1, 10).unwrap();
    };
    let bank = |game: &Game, id| game.world.borrow().guild(id).unwrap().bank;
    assert!(hear(game, "guild balance").contains("not a member"));
    sit(game, 3);
    let before = game.world.borrow().bank(me);
    assert!(hear(game, "guild deposit 900000000").contains("not have enough"));
    assert!(hear(game, "guild deposit 500").contains("deposit 500 gold"));
    assert!(hear(game, "yes").contains("500 gold"));
    // Step by step.
    assert!(hear(game, "guild deposit").contains("how much gold"));
    assert!(hear(game, "200").contains("deposit 200 gold"));
    assert!(hear(game, "yes").contains("200 gold"));
    assert_eq!(
        (game.world.borrow().bank(me), bank(game, 1)),
        (before - 700, 700)
    );
    assert!(hear(game, "guild balance").contains("700 gold"));
    assert!(hear(game, "guild withdraw 701").contains("not enough"));
    assert!(hear(game, "guild withdraw 100").contains("withdraw 100 gold"));
    assert!(hear(game, "no").contains("As you wish"));
    // It was given up: this answers nothing.
    hear(game, "yes");
    assert_eq!(bank(game, 1), 700);
    hear(game, "guild withdraw 100");
    hear(game, "yes");
    assert_eq!(
        (game.world.borrow().bank(me), bank(game, 1)),
        (before - 600, 600)
    );
    assert!(hear(game, "guild transfer 50 to knights").contains("account the gold is on"));
    assert!(hear(game, "guild transfer 50 to nobody").contains("Which guild"));
    assert!(hear(game, "mages").contains("50 gold from your guild account to guild Mages"));
    hear(game, "yes");
    assert_eq!((bank(game, 1), bank(game, 2)), (550, 50));
    // Members put gold there and do not take it.
    sit(game, 1);
    assert!(hear(game, "guild withdraw 1").contains("Only guild leaders"));
    assert!(hear(game, "guild transfer 1 to mages").contains("Only guild leaders"));
    game.world.borrow_mut().load_guilds(GuildBook::default());
}

/// The words that all NPCs know are the same for all of them. Who is talking
/// to one must not get answers of another that was greeted meanwhile.
#[test]
#[ignore = "needs the content and the map"]
fn two_talks_at_once_do_not_mix() {
    let mut game = start();
    game.run("include('bank_robbery').give_back('Thais')");
    let (shopkeeper, banker) = (game.npc("Al Dee"), game.npc("Naji"));
    let first = game.player;
    let mut creature = Creature::new("Other", Position::new(32_369, 32_241, 7), 100);
    let mut other = Player::default();
    other.character = 8;
    other.level = 20;
    creature.kind = CreatureKind::Player(Box::new(other));
    let second = game.world.borrow_mut().add_creature(creature);
    game.engine.settle(game.now);

    game.visit(shopkeeper);
    assert!(!game.talk("hi").is_empty());
    game.player = second;
    game.visit(banker);
    assert!(!game.talk("hi").is_empty());
    game.player = first;
    let job = game.talk("job").join(" ");
    assert!(job.contains("merchant"), "{job}");
    game.player = second;
    let balance = game.talk("balance").join(" ");
    assert!(balance.contains("account"), "{balance}");
    // One goes away and the other stays in talk.
    game.talk("bye");
    let world = game.world.borrow();
    assert_eq!(world.topic(banker, second), None);
    assert!(world.topic(shopkeeper, first).is_some());
}

/// Greets every kind of NPC, one of each.
#[test]
#[ignore = "needs the content and the map"]
fn every_npc_of_canary_answers() {
    let mut game = start();
    let everyone: BTreeMap<String, CreatureId> = {
        let world = game.world.borrow();
        world
            .npcs()
            .map(|(id, npc)| (npc.name.to_string(), id))
            .collect()
    };
    let mut silent = Vec::new();
    for (name, npc) in &everyone {
        // Some go home when the night falls, or the day breaks.
        let there = game.world.borrow().creature(*npc).map(Creature::position);
        let Some(there) = there else { continue };
        let near = (-3_i8..=3).flat_map(|dy| (-3_i8..=3).map(move |dx| (dx, dy)));
        let near = near.filter_map(|(dx, dy)| there.offset(dx, dy, 0));
        let went = near.into_iter().any(|place| {
            let mut world = game.world.borrow_mut();
            world.things_at(place) > 0 && world.teleport(game.player, place).is_ok()
        });
        if !went {
            silent.push(format!("{name} (out of reach)"));
            continue;
        }
        game.engine.settle(game.now);
        game.events();
        game.world.borrow_mut().address(game.player, "hi", true);
        game.engine.settle(game.now);
        game.live(1_500);
        let answered = game
            .events()
            .iter()
            .any(|event| matches!(event, GameEvent::Answered { .. }));
        if !answered && game.world.borrow().topic(*npc, game.player).is_none() {
            silent.push(name.clone());
        }
        game.world.borrow_mut().part_from_all(game.player);
        game.engine.settle(game.now);
    }
    println!(
        "{} of {} did not answer: {silent:?}",
        silent.len(),
        everyone.len()
    );
    assert!(silent.len() * 5 < everyone.len());
}

#[test]
#[ignore = "needs the content and the map"]
fn stolen_presents_become_tokens_and_tokens_become_prizes() {
    const TOKEN: u16 = 6526;
    const BAG: u16 = 6496;
    const HAT: u16 = 6531;
    let mut game = start();
    // Tokens only come from the presents, never from any monster.
    game.engine
        .run_old(
            "test",
            "for _, name in ipairs({ 'Rat', 'Dragon', 'Grynch Clan Goblin' }) do
                local bags = 0
                for _, it in ipairs(MonsterType(name):getLoot()) do
                    assert(it.itemId ~= 6526, name)
                    bags = bags + (it.itemId == 6496 and 1 or 0)
                end
                assert(bags == (name == 'Grynch Clan Goblin' and 1 or 0), name)
            end",
        )
        .unwrap();
    let ruprecht = game.npc("Ruprecht");
    game.visit(ruprecht);
    game.run("local it = world.players()[1]; assert(it:give(2854)); assert(it:give(6496))");
    game.talk("hi");
    assert!(hear(&mut game, "Present Bag").contains("1 christmas token?"));
    assert!(hear(&mut game, "no").contains("Come back"));
    assert_eq!((game.carries(BAG), game.carries(TOKEN)), (1, 0));
    hear(&mut game, "present bag");
    assert!(hear(&mut game, "yes").contains("here is your 1"));
    assert_eq!((game.carries(BAG), game.carries(TOKEN)), (0, 1));
    hear(&mut game, "Santa Hat");
    assert!(hear(&mut game, "yes").contains("enough of tokens"));
    game.engine
        .run_old("test", "Player('Tester'):addItem(6526, 50)")
        .unwrap();
    hear(&mut game, "santa hat");
    assert!(hear(&mut game, "yes").contains("here is your santa hat"));
    assert_eq!((game.carries(HAT), game.carries(TOKEN)), (1, 1));
}

/// The second half of the quest of Kilmaresh, as its people tell it.
#[test]
#[ignore = "needs the content and the map"]
fn the_people_of_kilmaresh_keep_their_word() {
    let mut game = start();
    game.live(60_000);
    let lua = |game: &Game, source: &str| {
        let whole = format!(
            "local me = world.players()[1]
            local Q = 'U12_20.KilmareshQuest.'
            local function is(name, value) assert(me:quest(Q .. name) == value, name .. ' is ' .. me:quest(Q .. name)) end
            {source}"
        );
        if let Err(error) = game.engine.run("kilmaresh", &whole) {
            panic!("{source}\n{error}");
        }
        game.engine.settle(game.now);
    };
    let ask = |game: &mut Game, name: &str, words: &[&str]| {
        let npc = game.npc(name);
        game.visit(npc);
        let mut said = game.talk("hi").join(" ");
        for word in words {
            said = game.talk(word).join(" ");
        }
        println!("{name}: {said}");
        game.talk("bye");
        said
    };
    lua(
        &game,
        "assert(me:give(2854)) me:set_quest(Q .. 'Sixth.Favor', 11)
        for _, name in ipairs({ 'Set.Ritual', 'Eighth.Yonan', 'Nine.Owl', 'Twelve.Boss', 'Fourteen.Remains' }) do me:set_quest(Q .. name, 0) end",
    );
    game.engine
        .run_old("strength", "Player('Tester'):setCapacity(100000000)")
        .unwrap();
    ask(&mut game, "Kallimae", &["mission", "yes"]);
    lua(
        &game,
        "is('Eighth.Yonan', 1) is('Eighth.Tefrit', 1) is('Sixth.Favor', 12)",
    );
    // Whoever has one thing too few pays nothing.
    for (name, list, wants) in [
        ("Yonan", 31_715, "{ 9651, 3 }, { 31325, 12 }, { 31333, 10 }"),
        (
            "Narsai",
            31_717,
            "{ 31335, 10 }, { 10279, 2 }, { 31332, 5 }",
        ),
        (
            "Tefrit",
            31_716,
            "{ 10272, 5 }, { 31329, 20 }, { 31339, 25 }, { 31330, 15 }",
        ),
    ] {
        ask(&mut game, name, &["mission", "yes"]);
        lua(
            &game,
            &format!(
                "is('Eighth.{name}', 2) assert(me:carries({list}) == 1)
                for index, want in ipairs({{ {wants} }}) do me:hand(want[1], index == 1 and want[2] - 1 or want[2]) end"
            ),
        );
        ask(&mut game, name, &["mission", "yes"]);
        lua(
            &game,
            &format!(
                "is('Eighth.{name}', 2)
                for index, want in ipairs({{ {wants} }}) do
                    assert(me:carries(want[1]) == (index == 1 and want[2] - 1 or want[2]))
                    if index == 1 then me:hand(want[1], 1) end
                end"
            ),
        );
        ask(&mut game, name, &["mission", "yes"]);
        lua(
            &game,
            &format!(
                "is('Eighth.{name}', 3)
                for _, want in ipairs({{ {wants} }}) do assert(me:carries(want[1]) == 0) end"
            ),
        );
    }
    // Ink, and not whatever else is in a vial.
    ask(&mut game, "Shimun", &["mission", "yes"]);
    let vials = |game: &Game, of: u8| {
        game.engine
            .run_old(
                "vials",
                &format!("local me = Player('Tester') for _ = 1, 5 do me:addItem(2874, {of}) end"),
            )
            .unwrap();
        game.engine.settle(game.now);
    };
    lua(&game, "me:hand(31340, 1) me:hand(31336, 12)");
    vials(&game, 1);
    ask(&mut game, "Shimun", &["mission", "yes"]);
    lua(&game, "is('Eighth.Shimun', 2)");
    vials(&game, 18);
    ask(&mut game, "Shimun", &["mission", "yes"]);
    lua(
        &game,
        "is('Eighth.Shimun', 3) assert(me:carries(2874) == 5)",
    );

    ask(&mut game, "Kallimae", &["mission"]);
    lua(
        &game,
        "is('Nine.Owl', 1) me:set_quest(Q .. 'Nine.Owl', 2) me:set_quest(Q .. 'Eleven.Basin', 1)",
    );
    ask(&mut game, "Kallimae", &["mission"]);
    lua(
        &game,
        "is('Eleven.Basin', 1) me:set_quest(Q .. 'Tem.Bleeds', 1) me:set_quest(Q .. 'Omens.Goanna', 1)",
    );
    ask(&mut game, "Kallimae", &["mission"]);
    lua(
        &game,
        "is('Eleven.Basin', 2) is('Twelve.Boss', 1) assert(me:carries(31572) == 1)",
    );

    ask(&mut game, "Alyxo", &["mission", "yes"]);
    lua(
        &game,
        "is('Twelve.Boss', 2) for _, name in ipairs({ 'Bragrumol', 'Mozradek', 'Xogixath' }) do is('Twelve.' .. name, 1) me:set_quest(Q .. 'Twelve.' .. name, 2) end",
    );
    ask(&mut game, "Alyxo", &["mission", "yes"]);
    lua(
        &game,
        "is('Twelve.Boss', 4) is('Thirteen.Lyre', 1) me:set_quest(Q .. 'Thirteen.Fafnar', 301)",
    );
    ask(&mut game, "Alyxo", &["fafnar cultists", "mission"]);
    ask(&mut game, "Moe", &["lyre"]);
    lua(
        &game,
        "is('Thirteen.Fafnar', 302) is('Thirteen.Lyre', 2) is('Twelve.Boss', 4) assert(me:carries(31574) == 0)
        me:set_quest(Q .. 'Thirteen.Lyre', 3) me:hand(31447) me:hand(31445, 2)",
    );
    ask(&mut game, "Alyxo", &["lyre", "small tortoise", "mission"]);
    lua(
        &game,
        "is('Twelve.Boss', 5) is('Fourteen.Remains', 1) assert(me:carries(31574) == 1 and me:carries(31447) == 0 and me:carries(31445) == 1)",
    );
    ask(&mut game, "Alyxo", &["mission", "small tortoise", "yes"]);
    lua(
        &game,
        "assert(me:carries(31574) == 1 and me:carries(31445) == 0 and me:carries(31446) == 1)",
    );
    ask(&mut game, "Saideh", &["mission", "yes"]);
    lua(
        &game,
        "is('Fourteen.Remains', 2) me:set_quest(Q .. 'Fourteen.Remains', 5)",
    );
    ask(&mut game, "Saideh", &["mission"]);
    lua(
        &game,
        "is('Fourteen.Remains', 6) assert(me:carries(31575) == 1)",
    );
    ask(&mut game, "Yonan", &["regalia of suon", "yes"]);
    lua(&game, "assert(me:carries(31576) == 0) me:hand(31573)");
    ask(&mut game, "Yonan", &["regalia of suon", "yes"]);
    lua(
        &game,
        "assert(me:carries(31576) == 1) for part = 31572, 31575 do assert(me:carries(part) == 0) end",
    );

    lua(
        &game,
        "me:set_quest(Q .. 'Fourth.Moe', 1) me:hand(31437, 9)",
    );
    ask(&mut game, "Moe", &["help", "feathers"]);
    lua(
        &game,
        "is('Fourth.Moe', 2) assert(me:carries(31437) == 9) me:hand(31437, 1)",
    );
    ask(&mut game, "Moe", &["feathers", "ring"]);
    lua(
        &game,
        "is('Fourth.Moe', 3) assert(me:carries(31437) == 0 and me:carries(31306) == 0) me:set_quest(Q .. 'Fourth.MoeTimer', 1)",
    );
    ask(&mut game, "Moe", &["ring"]);
    lua(
        &game,
        "is('Fourth.Moe', 4) assert(me:carries(31306) == 1) me:set_quest(Q .. 'Fifth.Memories', 1) me:hand(3035, 10)",
    );
    ask(&mut game, "Faloriel", &["ring", "yes"]);
    lua(
        &game,
        "assert(me:carries(31350) == 1 and me:carries(3035) == 0)",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn the_flickering_soul_opens_the_way_and_cleans() {
    let mut game = start();
    game.live(60_000);
    let lua = |game: &Game, source: &str| {
        let whole = format!("local me = world.players()[1] {source}");
        if let Err(error) = game.engine.run("soul war", &whole) {
            panic!("{source}\n{error}");
        }
        game.engine.settle(game.now);
    };
    let ask = |game: &mut Game, words: &[&str]| {
        let npc = game.npc("Flickering Soul");
        game.visit(npc);
        game.talk("hi");
        let mut said = String::new();
        for word in words {
            said = game.talk(word).join(" ");
        }
        game.talk("bye");
        said
    };
    lua(&game, "assert(not me:data('soul_war.access'))");
    ask(&mut game, &["task", "no"]);
    lua(&game, "assert(not me:data('soul_war.access'))");
    assert!(ask(&mut game, &["task", "yes"]).contains("accepting this burden"));
    lua(&game, "assert(me:data('soul_war.access') == true)");
    assert!(ask(&mut game, &["taints"]).contains("not tainted"));
    let taint = |game: &Game, days: u32| {
        lua(
            game,
            &format!(
                "me:set_data('soul_war.taints', {{ bosses = {{ \"Goshnar's Malice\" }}, changed = time() - {days} * 86400 }})"
            ),
        );
    };
    taint(&game, 13);
    let shards = ask(&mut game, &["shards"]);
    assert!(
        !shards.contains("Malice") && shards.contains("Greed"),
        "{shards}"
    );
    assert!(ask(&mut game, &["taints"]).contains("too fresh"));
    taint(&game, 15);
    assert!(ask(&mut game, &["taints"]).contains("I have cleansed you"));
    assert!(ask(&mut game, &["taints"]).contains("not tainted"));
    lua(&game, "me:set_data('soul_war.won', true)");
    assert!(!ask(&mut game, &["task"]).is_empty());
}

#[test]
#[ignore = "needs the content and the map"]
fn the_people_of_the_rotten_blood_take_their_price() {
    let mut game = start();
    game.live(60_000);
    let lua = |game: &Game, source: &str| {
        let whole = format!("local me = world.players()[1] {source}");
        if let Err(error) = game.engine.run("rotten blood", &whole) {
            panic!("{source}\n{error}");
        }
        game.engine.settle(game.now);
    };
    let old = |game: &Game, source: &str| {
        game.engine
            .run_old(
                "rotten blood",
                &format!("local me = Player('Tester') {source}"),
            )
            .unwrap();
    };
    let ask = |game: &mut Game, name: &str, words: &[&str]| {
        // Two share the name that is shown: one beside the pool, one below.
        let floor = match name {
            "Bloodshade Sacrifice" => Some(9),
            "Bloodshade Rotten" => Some(14),
            _ => None,
        };
        let npc = floor.map_or_else(|| game.npc(name), |z| game.npc_on("A Bloodshade", z));
        game.visit(npc);
        game.talk("hi");
        let mut said = String::new();
        for word in words {
            said = game.talk(word).join(" ");
        }
        game.talk("bye");
        said
    };
    assert!(ask(&mut game, "Torkada", &["mission"]).contains("at least level 250"));
    old(&game, "me:addExperience(300000000)");
    lua(&game, "assert(me:level() >= 250, me:level())");
    ask(&mut game, "Torkada", &["mission", "no"]);
    lua(&game, "assert(not me:data('rotten_blood.access'))");
    ask(&mut game, "Torkada", &["mission", "yes"]);
    lua(
        &game,
        "assert(me:data('rotten_blood.access') == 1 and me:quest('U13_20.RottenBlood.AccessDoor') == 1)",
    );
    assert!(ask(&mut game, "Torkada", &["mission"]).contains("already have accepted"));

    // The way around the tears costs five million, once.
    old(
        &game,
        "me:setBankBalance(0) me:removeMoneyBank(me:getMoney())",
    );
    let detour = ["quest", "detour", "yes", "yes"];
    assert!(ask(&mut game, "Bloodshade Sacrifice", &detour).contains("don't have enough gold"));
    old(&game, "me:setBankBalance(6000000)");
    assert!(ask(&mut game, "Bloodshade Sacrifice", &detour).contains("The bargain has been made"));
    lua(&game, "assert(me:data('rotten_blood.access') == 4)");
    old(&game, "assert(me:getBankBalance() == 1000000)");
    assert!(ask(&mut game, "Bloodshade Sacrifice", &["quest"]).contains("already have access"));

    ask(&mut game, "Bloodshade Rotten", &["quest"]);
    lua(&game, "assert(me:data('rotten_blood.access') == 5)");
    assert!(ask(&mut game, "Bloodshade Rotten", &["taint"]).contains("do not bear any taint"));
    let taint = |game: &Game, hours: u32, last: bool| {
        lua(
            game,
            &format!(
                "me:set_data('rotten_blood.taints', {{ bosses = {{ 'Murcion' }}, final = {last} or nil, changed = time() - {hours} * 3600 }})"
            ),
        );
    };
    taint(&game, 67, false);
    assert!(ask(&mut game, "Bloodshade Rotten", &["taint"]).contains("too fresh"));
    taint(&game, 69, false);
    assert!(ask(&mut game, "Bloodshade Rotten", &["taint", "yes"]).contains("The taints are gone"));
    taint(&game, 69, true);
    ask(&mut game, "Bloodshade Rotten", &["taint", "regular"]);
    lua(
        &game,
        "local has = me:data('rotten_blood.taints') assert(#has.bosses == 0 and has.final)",
    );
    taint(&game, 69, true);
    ask(&mut game, "Bloodshade Rotten", &["taint", "all"]);
    lua(
        &game,
        "local has = me:data('rotten_blood.taints') assert(#has.bosses == 0 and not has.final)",
    );

    // The altar takes nothing unless it can take all of it.
    let offer = ["kneel", "offer", "yes"];
    lua(
        &game,
        "assert(me:give(2854, 1)) assert(me:give(43854, 5)) assert(me:give(43855, 5))",
    );
    let refused = ask(&mut game, "Altar", &offer);
    assert!(refused.contains("don't have enough gold"), "{refused}");
    lua(
        &game,
        "assert(me:carries(43854) == 5 and me:carries(43855) == 5)",
    );
    lua(&game, "assert(me:carries(43895) == 0)");
    old(&game, "me:setBankBalance(50000000)");
    assert!(ask(&mut game, "Altar", &offer).contains("Embrace your reward"));
    lua(
        &game,
        "assert(me:carries(43854) == 0 and me:carries(43855) == 0 and me:carries(43895) == 1)",
    );
    old(&game, "assert(me:getBankBalance() == 0)");
    old(&game, "me:setBankBalance(50000000)");
    assert!(ask(&mut game, "Altar", &offer).contains("don't have all items"));
    old(&game, "assert(me:getBankBalance() == 50000000)");
}
