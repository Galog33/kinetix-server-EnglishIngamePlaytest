// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Monsters and NPCs told by tables: `monster("Rat", { ... })` and
//! `npc("Maria", { ... })`.
#![allow(clippy::unwrap_used, clippy::panic)]

mod common;

use std::{fs, path::PathBuf, sync::Arc};

use common::{Game, own_scripts};
use kinetix_core::Position;
use kinetix_data::{
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{Ailment, Creature, CreatureId, GameEvent, MonsterKind, World};
use kinetix_lua::{Folders, Report};

const GRASS: u16 = 100;
const ROPE: u16 = 3003;
const GOLD: u16 = 3031;
const BACKPACK: u16 = 2854;

/// What conversations ask for and this folder goes without.
const NEEDED: &str = "\
    Storage = setmetatable({}, { __index = function(self) return self end })\n\
    Quest = {}\n";

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

/// A square of grass, a rope and money.
fn game() -> Game {
    let mut types = ItemTypes::default();
    let grass = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, grass);
    for (type_id, extra) in [(ROPE, Extra::Nothing), (GOLD, Extra::Count)] {
        let item = ItemType {
            extra,
            takeable: true,
            ..ItemType::default()
        };
        types.insert(type_id, item);
    }
    // Where the player keeps what it gets.
    let backpack = ItemType {
        takeable: true,
        extra: Extra::Container,
        capacity: 20,
        wear: Some(Wear::Slot(3)),
        ..ItemType::default()
    };
    types.insert(BACKPACK, backpack);
    let names =
        "<items><item id=\"3003\" name=\"rope\"/><item id=\"3031\" name=\"gold coin\"/></items>";
    types.apply_xml(names.as_bytes()).unwrap();
    let tiles: Vec<_> = (0..400)
        .map(|n| RawTile {
            position: at(n % 20, n / 20),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let mut game = Game::new(world, at(7, 5));
    // The clock of the world only moves as time goes by.
    game.live(1);
    game
}

/// A folder with one monster and one NPC, and the real library of
/// conversations.
fn folder(name: &str, monster: &str, npc: &str) -> Folders {
    let root = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(name);
    let write = |path: &str, text: &str| {
        let path = root.join(path);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    };
    for (path, text) in [
        ("scripts/none.lua", ""),
        ("old/settings.toml", "houseBuyLevel = 100"),
        ("old/monsters/test.lua", monster),
        ("old/npcs/lib/needed.lua", NEEDED),
        ("old/npcs/test.lua", npc),
    ] {
        write(path, text);
    }
    Folders {
        ported: Some(root.join("old")),
        own: root,
    }
}

fn read(name: &str, monster: &str, npc: &str) -> (Game, Report) {
    let game = game();
    let report = game.engine.load(&folder(name, monster, npc)).unwrap();
    (game, report)
}

fn beast(name: &str, table: &str) -> Arc<MonsterKind> {
    let (game, report) = read(name, &format!("monster('Beast', {table})"), "");
    assert_eq!(report.broken, Vec::<String>::new());
    let world = game.world.borrow();
    Arc::clone(world.monster_kind("beast").unwrap())
}

#[test]
fn a_monster_is_what_its_table_says() {
    let kind = beast(
        "kind_monster",
        "{ health = 500, born_with = 200, experience = 30, outfit = { look = 21, head = 5 }, race = 'undead',
        corpse = 5964, prefers = { nearest = 70, random = 30 }, distance = 4, flees_below = 50,
        bestiary = { number = 21, class = 'mammal', kills = { 10, 100, 250 }, points = 5, stars = 1, places = 'Everywhere.' },
        says = { 'Meep!' }, shouts = { 'MEEP!' }, speaks = { every = 5, chance = 10 },
        loot = { { 'gold coin', chance = 50, count = { 2, 8 } }, { 3003, chance = 0.5, unique = true } },
        resists = { fire = 20, ice = -10 }, immune = { 'paralysis' },
        attacks = { { 'melee', damage = 80 } }, armor = 7, defense = 9 }",
    );
    assert_eq!(&*kind.name, "Beast");
    assert_eq!((kind.max_health, kind.missing), (500, 300));
    assert_eq!((kind.experience, kind.corpse), (30, 5_964));
    assert_eq!(kind.outfit.look, 21);
    assert_eq!((kind.distance, kind.flees_below), (4, 50));
    assert_eq!((kind.armor, kind.defense), (7, 9));
    assert_eq!(kind.immunities, [Ailment::Paralyze]);
    let page = kind.beast.as_deref().unwrap();
    assert_eq!((page.race, page.group, &*page.class), (21, 14, "Mammal"));
    assert_eq!(page.steps, [10, 100, 250]);
    let dropped: Vec<_> = kind
        .loot
        .iter()
        .map(|it| (it.type_id, it.chance, it.count, it.unique))
        .collect();
    assert_eq!(
        dropped,
        [(GOLD, 50_000, (2, 8), false), (ROPE, 500, (1, 1), true)]
    );
    let voices = kind.voices.as_ref().unwrap();
    assert_eq!((voices.every_ms, voices.chance), (5_000, 10));
    assert_eq!(voices.lines.len(), 2);
    assert_eq!(kind.attacks.len(), 1);
}

#[test]
fn a_shield_helps_against_what_a_monster_throws() {
    let kind = beast(
        "kind_shots",
        "{ health = 20, outfit = { look = 21 }, attacks = {
            { element = 'physical', damage = 9, range = 7, missile = 'arrow' },
            { element = 'fire', damage = 9, range = 7, missile = 'fire' },
            { element = 'physical', damage = 9, range = 7, radius = 3, missile = 'large rock', aim = 'target' },
        } }",
    );
    let defended = kind.attacks.iter().map(|attack| match &attack.act {
        kinetix_game::Act::AtTarget(strike) => strike.blow.defended,
        other => panic!("{other:?}"),
    });
    assert_eq!(defended.collect::<Vec<_>>(), [true, false, false]);
}

#[test]
fn a_monster_says_only_what_is_unusual() {
    let kind = beast("kind_usual", "{ health = 20, outfit = { look = 21 } }");
    assert!(kind.hostile && kind.attackable);
    assert_eq!((kind.missing, kind.experience), (0, 0));
    assert!(!kind.summonable && !kind.reward_boss);
    assert!(kind.loot.is_empty() && kind.beast.is_none() && kind.voices.is_none());
}

#[test]
fn one_born_wounded_has_less_health() {
    let (game, report) = read(
        "kind_wounded",
        "monster('Beast', { health = 500, born_with = 200, outfit = { look = 21 } })",
        "",
    );
    assert_eq!(report.broken, Vec::<String>::new());
    let mut world = game.world.borrow_mut();
    let id = world
        .create_monster("beast", at(9, 9), None, false)
        .unwrap();
    let born = world.creature(id).unwrap();
    assert_eq!((born.health(), born.max_health()), (200, 500));
}

#[test]
fn files_written_for_canary_are_still_read() {
    let (game, report) = read(
        "kind_old",
        "local mType = Game.createMonsterType('Beast')\n\
        local it = { description = 'a beast', experience = 5, outfit = { lookType = 21 }, health = 30, maxHealth = 30, race = 'blood', flags = {}, attacks = {}, defenses = {} }\n\
        mType:register(it)",
        "local kind = Game.createNpcType('Maria')\n\
        local handler, words = kind:converse()\n\
        words:addKeyword({ 'job' }, StdModule.say, { npcHandler = handler, text = 'I sell ropes.' })\n\
        kind:register({ name = 'Maria', description = 'Maria', health = 100, maxHealth = 100, walkInterval = 0, walkRadius = 0, outfit = { lookType = 136 }, flags = {} })",
    );
    assert_eq!(report.broken, Vec::<String>::new());
    assert_eq!(
        game.world
            .borrow()
            .monster_kind("beast")
            .unwrap()
            .max_health,
        30
    );
    let mut talk = Talk::with(game);
    talk.say("hi");
    assert_eq!(talk.say("job"), ["I sell ropes."]);
}

/// The player in front of Maria.
struct Talk {
    game: Game,
    maria: CreatureId,
}

impl Talk {
    fn new(name: &str, table: &str) -> Self {
        let (game, report) = read(name, "", &format!("npc('Maria', {table})"));
        assert_eq!(report.broken, Vec::<String>::new());
        Self::with(game)
    }

    fn with(mut game: Game) -> Self {
        let maria = game
            .world
            .borrow_mut()
            .create_npc("maria", at(7, 7))
            .unwrap();
        game.engine.settle(game.now);
        game.live(1_000);
        game.events();
        Self { game, maria }
    }

    /// Says something and gives the answers.
    fn say(&mut self, text: &str) -> Vec<String> {
        let game = &mut self.game;
        game.world.borrow_mut().address(game.player, text, true);
        game.engine.settle(game.now);
        game.live(4_000);
        game.events()
            .into_iter()
            .filter_map(|event| match event {
                GameEvent::Answered { text, .. } | GameEvent::Said { text, .. } => {
                    Some(text.to_string())
                }
                _ => None,
            })
            .collect()
    }

    fn listens(&self) -> bool {
        let world = self.game.world.borrow();
        world.topic(self.maria, self.game.player).is_some()
    }

    fn place(&self) -> Position {
        let world = self.game.world.borrow();
        world
            .creature(self.game.player)
            .map(Creature::position)
            .unwrap()
    }
}

#[test]
fn an_npc_answers_from_its_table() {
    let mut talk = Talk::new(
        "kind_answers",
        "{ outfit = { look = 136 }, still = true,
        messages = { greet = 'Hello, |PLAYERNAME|!', farewell = 'Bye.' },
        answers = {
            { 'job', also = { 'work', { 'what', 'do' } }, text = 'I sell ropes.' },
            { 'four-leaf Clover', text = 'Luck.' },
            { 'tale', text = { 'It is long.', 'It ends.' } },
            { 'secret', text = 'Not for you.', when = function(player) return player:getLevel() > 500 end },
            { 'secret', text = 'Shall I tell?', yes = 'Fine.', no = 'As you wish.', otherwise = 'Yes or no?' },
            { 'leave', text = 'Go!', goodbye = true },
            { 'psst', text = 'Who is there?', before_hello = true },
        } }",
    );
    assert_eq!(talk.say("job"), Vec::<String>::new());
    assert_eq!(talk.say("psst"), ["Who is there?"]);
    assert_eq!(talk.say("hi"), ["Hello, Tester!"]);
    assert_eq!(talk.say("your job"), ["I sell ropes."]);
    assert_eq!(talk.say("work"), ["I sell ropes."]);
    assert_eq!(talk.say("what will you do"), ["I sell ropes."]);
    assert_eq!(talk.say("FOUR-LEAF CLOVER"), ["Luck."]);
    assert_eq!(talk.say("tale"), ["It is long.", "It ends."]);
    assert_eq!(talk.say("secret"), ["Shall I tell?"]);
    assert_eq!(talk.say("yes"), ["Fine."]);
    talk.say("secret");
    assert_eq!(talk.say("no"), ["As you wish."]);
    talk.say("secret");
    assert_eq!(talk.say("maybe"), ["Yes or no?"]);
    assert!(talk.listens());
    assert_eq!(talk.say("leave"), ["Go!"]);
    assert!(!talk.listens());
}

#[test]
fn a_trip_costs_what_was_asked() {
    let mut talk = Talk::new(
        "kind_trip",
        "{ job = 'sailor', outfit = { look = 136 }, still = true, answers = {
            { 'north', text = 'To the north for |TRAVELCOST|?', cost = 30,
              yes = { travel = Position(115, 115, 7), text = 'Off we go.' }, no = 'Stay, then.' },
        } }",
    );
    talk.game
        .run("local it = world.players()[1]; assert(it:give(2854)); assert(it:give(3031, 40))");
    let me = talk.game.player;
    let start = talk.place();
    let before = talk.game.world.borrow().purse(me);
    talk.say("hi");
    assert_eq!(talk.say("north"), ["To the north for 30 gold?"]);
    assert_eq!(talk.say("no"), ["Stay, then."]);
    assert_eq!(talk.place(), start);
    talk.say("north");
    assert_eq!(talk.say("yes"), ["Off we go."]);
    assert_eq!(talk.place(), at(15, 15));
    assert_eq!(talk.game.world.borrow().purse(me), before - 30);
}

#[test]
fn a_shop_may_be_in_parts() {
    let mut talk = Talk::new(
        "kind_shop",
        "{ outfit = { look = 136 }, still = true, shop = {
            tools = { { 'rope', buy = 50, sell = 8 } },
            [\"old things\"] = { { id = 3031, sell = 1 } },
        } }",
    );
    talk.say("hi");
    let told = talk.say("trade").join(" ");
    assert!(told.contains("{old things} or {tools}"), "{told}");
    let me = talk.game.player;
    let offered = |talk: &Talk| {
        let world = talk.game.world.borrow();
        world.shop_of(me).map(|shop| shop.goods.len())
    };
    assert_eq!(offered(&talk), Some(2));
    let told = talk.say("Tools").join(" ");
    assert!(told.contains("{old things}"), "{told}");
    assert_eq!(offered(&talk), Some(1));
}

#[test]
fn a_mute_npc_says_nothing_back() {
    let mut talk = Talk::new(
        "kind_mute",
        "{ outfit = { look = 136 }, still = true, talks = false }",
    );
    assert_eq!(talk.say("hi"), Vec::<String>::new());
    assert!(!talk.listens());
}

#[test]
fn a_table_written_wrong_says_what_is_wrong() {
    let monsters = [
        ("{ outfit = { look = 21 } }", "'health'"),
        (
            "{ health = 20, outfit = { look = 21 }, helth = 1 }",
            "there is no option 'helth'",
        ),
        (
            "{ health = 20, outfit = { look = 21 }, loot = { { chance = 1 } } }",
            "'loot' must be",
        ),
        (
            "{ health = 20, outfit = { look = 21 }, resists = { fire = 'much' } }",
            "'resists' must be",
        ),
        (
            "{ health = 20, born_with = 30, outfit = { look = 21 } }",
            "'born_with'",
        ),
    ];
    let npcs = [
        ("{ outfit = {} }", "'outfit' must be"),
        ("{ job = 'dentist' }", "'job' must be one of"),
        ("{ shop = { { 'rope' } } }", "it needs 'buy'"),
        (
            "{ still = true, walks = { every = 2 } }",
            "do not go together",
        ),
        (
            "{ answers = { { text = 'Hm.' } } }",
            "answer 1: it needs the words",
        ),
        (
            "{ answers = { { 'job', txt = 'Hm.' } } }",
            "answer 1 (\"job\"): there is no option 'txt'",
        ),
        (
            "{ answers = { { 'job', text = 'Hm.', yes = { travl = 1 } } } }",
            "answer 1 (\"yes\"): there is no option 'travl'",
        ),
        ("{ answers = { { teaches = 'light' } } }", "needs a 'cost'"),
    ];
    for (index, (table, told)) in monsters.iter().enumerate() {
        let (_, report) = read(
            &format!("kind_bad_monster_{index}"),
            &format!("monster('Beast', {table})"),
            "",
        );
        let broken = report.broken.join("\n");
        assert!(broken.contains(told), "{table}: {broken}");
        assert!(broken.contains("test.lua:1"), "{broken}");
    }
    for (index, (table, told)) in npcs.iter().enumerate() {
        let (_, report) = read(
            &format!("kind_bad_npc_{index}"),
            "",
            &format!("npc('Maria', {table})"),
        );
        let broken = report.broken.join("\n");
        assert!(broken.contains(told), "{table}: {broken}");
        assert!(broken.contains("test.lua:1"), "{broken}");
    }
}

/// Whoever writes the first one copies it from the guide.
#[test]
fn the_examples_of_the_guides_work() {
    let example = |guide: &str| {
        let text = fs::read_to_string(own_scripts().join(guide)).unwrap();
        let (_, after) = text.split_once("```lua").unwrap();
        after.split_once("```").unwrap().0.to_owned()
    };
    let (monster, npc) = (
        example("monsters/README.md").replace("cheese", "rope"),
        example("npcs/README.md"),
    );
    let (game, report) = read("kind_guides", &monster, &npc);
    assert_eq!(report.broken, Vec::<String>::new());
    let world = game.world.borrow();
    assert_eq!(world.monster_kind("rato de teste").unwrap().loot.len(), 2);
    assert_eq!(
        world.monster_kind("rato de teste").unwrap().attacks.len(),
        2
    );
}

#[test]
fn harbinger_and_schiach_leave_fresh_corpses() {
    let source = |file| fs::read_to_string(own_scripts().join(file)).unwrap();
    let monsters = format!(
        "{}\n{}",
        source("monsters/humanoids/soul-broken_harbinger.lua"),
        source("monsters/quests/the_percht_queens_island/schiach.lua")
    );
    let (game, report) = read("fresh_monster_corpses", &monsters, "");
    assert_eq!(report.broken, Vec::<String>::new());
    let world = game.world.borrow();
    for (name, corpse) in [("Soul-Broken Harbinger", 30134), ("Schiach", 30301)] {
        assert_eq!(world.monster_kind(name).unwrap().corpse, corpse, "{name}");
    }
}
