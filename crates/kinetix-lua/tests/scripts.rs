// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What scripts can do, in the API of this server and in the one of Canary.
#![allow(clippy::unwrap_used)]

mod common;

use std::{fs, path::PathBuf};

use common::Game;
use kinetix_core::{Data, Position, Spot};
use kinetix_data::{
    houses::HousePlan,
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawDetails, RawItem, RawTile},
};
use kinetix_game::{Creature, GameEvent, PouchMode, Silence, UseOn, World};
use kinetix_lua::Folders;

const GRASS: u16 = 100;
const LEVER: u16 = 101;
const COIN: u16 = 3_031;
const BACKPACK: u16 = 103;
/// This one turns into the next when worn.
const RING: u16 = 104;
const HOUSE: u32 = 7;
const ITSELF: UseOn = UseOn::Itself { window: 0 };

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

fn game() -> Game {
    let mut types = ItemTypes::default();
    types.insert(
        GRASS,
        ItemType {
            layer: Layer::Ground,
            ground_speed: 150,
            ..ItemType::default()
        },
    );
    for id in [LEVER, LEVER + 1] {
        let fixed = ItemType {
            fixed: true,
            ..ItemType::default()
        };
        types.insert(id, fixed);
    }
    let coin = ItemType {
        takeable: true,
        extra: kinetix_data::items::Extra::Count,
        ..ItemType::default()
    };
    types.insert(COIN, coin);
    types.insert(
        BACKPACK,
        ItemType {
            takeable: true,
            extra: kinetix_data::items::Extra::Container,
            capacity: 8,
            wear: Some(kinetix_data::items::Wear::Slot(3)),
            ..ItemType::default()
        },
    );
    // What a reward chest puts the things of each gift in.
    let bag = ItemType {
        extra: kinetix_data::items::Extra::Container,
        capacity: 24,
        ..ItemType::default()
    };
    types.insert(19_202, bag);
    for id in [RING, RING + 1] {
        let ring = ItemType {
            takeable: true,
            wear: Some(kinetix_data::items::Wear::Slot(9)),
            ..ItemType::default()
        };
        types.insert(id, ring);
    }
    let forms =
        r#"<items><item id="104"><attribute key="transformequipto" value="105"/></item></items>"#;
    types.apply_xml(forms.as_bytes()).unwrap();
    let tiles: Vec<_> = (0..25)
        .map(|n| {
            let mut items = vec![RawItem {
                type_id: GRASS,
                details: None,
            }];
            if n == 6 {
                items.push(RawItem {
                    type_id: LEVER,
                    details: Some(Box::new(RawDetails {
                        action_id: 500,
                        unique_id: 600,
                        ..RawDetails::default()
                    })),
                });
            }
            RawTile {
                position: at(n % 5, n / 5),
                items,
                house_id: if n == 24 { HOUSE } else { 0 },
                ..RawTile::default()
            }
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    let game = Game::new(world, at(1, 0));
    game.run("assert(world.players()[1]:give(103))");
    game
}

/// Writes scripts to a folder of their own.
fn folder(name: &str, files: &[(&str, &str)]) -> PathBuf {
    let root = PathBuf::from(env!("CARGO_TARGET_TMPDIR")).join(name);
    for (path, text) in files {
        let path = root.join(path);
        fs::create_dir_all(path.parent().unwrap()).unwrap();
        fs::write(path, text).unwrap();
    }
    root
}

fn own(name: &str, script: &str) -> Folders {
    Folders {
        own: folder(name, &[("scripts/test.lua", script)]),
        ported: None,
    }
}

/// A small folder with scripts written for Canary.
fn canary(name: &str, script: &str) -> Folders {
    let files = [
        ("settings.toml", "houseBuyLevel = 100"),
        ("npcs/lib/none.lua", ""),
        ("npcs/test.lua", script),
    ];
    let canary = folder(&format!("{name}/canary"), &files);
    // There are always both.
    fs::create_dir_all(canary.join("monsters")).unwrap();
    Folders {
        own: folder(&format!("{name}/kinetix"), &[("scripts/none.lua", "")]),
        ported: Some(canary),
    }
}

#[test]
fn a_setting_that_cannot_be_is_told() {
    let load = |name: &str, settings: &str| {
        let folders = canary(name, "");
        let own = folders.ported.as_ref().unwrap();
        fs::write(own.join("settings.toml"), settings).unwrap();
        game().engine.load(&folders)
    };
    assert!(load("settings_right", "houseBuyLevel = 8").is_ok());
    for (name, settings, told) in [
        (
            "settings_name",
            "houseBuyLevl = 8",
            "no setting 'houseBuyLevl'",
        ),
        (
            "settings_kind",
            "houseBuyLevel = 'a'",
            "is a number, not a string",
        ),
        ("settings_text", "houseBuyLevel = ", "settings.toml"),
        (
            "settings_pouch",
            "goldPouchMode = 'both'",
            "'goldPouchMode' is",
        ),
        (
            "settings_most",
            "goldPouchMode = 'loot'\nlootPouchMaxLimit = 0",
            "'lootPouchMaxLimit' goes from 1",
        ),
    ] {
        let wrong = load(name, settings).unwrap_err().to_string();
        assert!(wrong.contains(told), "{wrong}");
    }
}

#[test]
fn a_setting_of_before_does_not_stop_the_server() {
    let folders = canary("settings_before", "");
    let own = folders.ported.as_ref().unwrap();
    let before = "vipBonusExp = 10\nrateBossHealth = 2.0\nhouseBuyLevel = 8";
    fs::write(own.join("settings.toml"), before).unwrap();
    let game = game();
    game.engine.load(&folders).unwrap();
    // It does nothing, and what replaced it stays as it comes.
    let source = "assert(setting('premiumBonusExp') == 0 and setting('houseBuyLevel') == 8)
        assert(setting('protectionLevel') == 8)";
    game.engine.run("before", source).unwrap();
}

#[test]
fn the_owner_chooses_what_the_pouch_takes() {
    for (name, settings, mode) in [
        ("pouch_unsaid", "houseBuyLevel = 8", PouchMode::Gold),
        ("pouch_gold", "goldPouchMode = 'gold'", PouchMode::Gold),
        (
            "pouch_loot",
            "goldPouchMode = 'loot'",
            PouchMode::Loot { most: 2000 },
        ),
        (
            "pouch_less",
            "goldPouchMode = 'loot'\nlootPouchMaxLimit = 50",
            PouchMode::Loot { most: 50 },
        ),
    ] {
        let folders = canary(name, "");
        let own = folders.ported.as_ref().unwrap();
        fs::write(own.join("settings.toml"), settings).unwrap();
        let game = game();
        game.engine.load(&folders).unwrap();
        assert_eq!(game.world.borrow().pouch_mode(), mode, "{name}");
    }
}

#[test]
fn a_script_of_its_own_answers_and_counts() {
    let mut game = game();
    game.load(&own(
        "own",
        "on.use{ unique_id = 600, run = function(use)
            local count = (use.player:data('pulls') or 0) + 1
            use.player:set_data('pulls', count)
            use.player:message('pull ' .. count)
            use.item:become(use.item:type() == 101 and 102 or 101)
            after(500, function() use.player:message('later') end)
        end }",
    ));
    game.use_at(at(1, 1), LEVER, ITSELF);
    game.use_at(at(1, 1), LEVER + 1, ITSELF);
    assert_eq!(game.told(), ["pull 1", "pull 2"]);
    game.wait(499);
    assert_eq!(game.told(), ["later"], "only the first is due");
    game.wait(1);
    assert_eq!(game.told(), ["later"]);
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!(player.data.get("pulls"), Some(&Data::Whole(2)));
}

#[test]
fn an_error_in_a_script_stops_nothing_else() {
    let mut game = game();
    game.load(&own(
        "error",
        "on.use{ action_id = 500, run = function(use) use.player:message('before') error('oops') end }
         on.login(function() error('first') end)
         on.login(function(player) player:message('welcome') end)",
    ));
    game.use_at(at(1, 1), LEVER, ITSELF);
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(game.told(), ["before", "welcome"]);
    common::forgive_scripts();
}

#[test]
fn values_are_checked() {
    let game = game();
    game.run(
        "local player = world.players()[1]
         local function fails(run, ...) assert(not pcall(run, ...)) end
         fails(on.use, { type = 1, runs = 1, run = function() end })
         fails(on.use, { run = function() end })
         fails(on.use, { type = 70000, run = function() end })
         fails(on.use, { type = -1, run = function() end })
         fails(player.give, player, 3031, -5)
         fails(player.teleport, player, { x = -1, y = 0, z = 7 })
         fails(player.set_data, player, 'x', function() end)
         fails(player.set_data, player, 'x', 0/0)
         fails(player.set_data, player, '', 1)
         fails(after, -1, function() end)
         fails(function() return player.nothing end)
         assert(io == nil and os == nil and require == nil and dofile == nil)
         local loop = {} loop.loop = loop
         fails(player.set_data, player, 'x', loop)
         assert(player:data('x') == nil)",
    );
}

#[test]
fn whoever_left_is_no_error() {
    let game = game();
    game.run("on.shutdown(function() assert(1) end) kept = 1");
    game.load(&own(
        "left",
        "on.login(function(player) after(100, function()
            assert(player:name() == nil and not player:exists() and player:position() == nil)
            assert(not player:set_data('x', 1) and not player:take(3031, 1))
            assert(not player:give(3031, 1))
            world.set_data('done', true)
         end) end)",
    ));
    let _ = game.engine.login(game.player, 0);
    game.world.borrow_mut().remove_creature(game.player);
    game.engine.settle(0);
    game.engine.run_timers(100);
    assert_eq!(
        game.world.borrow().data.get("done"),
        Some(&Data::Flag(true))
    );
}

#[test]
fn an_endless_chain_of_events_is_cut() {
    let game = game();
    game.load(&own(
        "endless",
        "local a, b = world.position(100, 100, 7), world.position(101, 100, 7)
         on.step_in{ position = { a, b }, run = function(step)
            step.creature:teleport(step.position == a and b or a)
         end }",
    ));
    game.place(at(0, 0));
}

/// Runs what hangs with little time to do so, and tells how long it took.
fn hang(game: &Game, run: impl FnOnce(&Game)) -> std::time::Duration {
    game.engine
        .limit_scripts(std::time::Duration::from_millis(50));
    let start = std::time::Instant::now();
    run(game);
    start.elapsed()
}

#[test]
fn a_script_that_never_ends_is_stopped() {
    let game = game();
    game.load(&own(
        "hangs",
        "on.login(function(player) player:message('before') while true do end end)
         on.login(function(player) while true do pcall(function() while true do end end) end end)
         on.login(function(player) while true do player:level() end end)
         on.login(function(player) player:message('welcome') end)
         on.step_in{ position = world.position(101, 100, 7), run = function() while true do end end }",
    ));
    let took = hang(&game, |game| {
        assert!(game.engine.login(game.player, game.now));
    });
    assert_eq!(game.told(), ["before", "welcome"]);
    assert!(took < std::time::Duration::from_secs(5), "{took:?}");
    // Even one that hides behind an answer to what it does itself.
    let took = hang(&game, |game| {
        let source = "local player = world.players()[1] while true do
            player:teleport(world.position(100, 100, 7))
            player:teleport(world.position(101, 100, 7)) end";
        assert!(game.engine.run("again", source).is_err());
    });
    assert!(took < std::time::Duration::from_secs(5), "{took:?}");
    // The next ones have all their time again.
    game.run("for _ = 1, 1000 do world.players() end");
    common::forgive_scripts();
}

#[test]
fn a_file_that_never_ends_only_leaves_itself_out() {
    let game = game();
    let folder = folder(
        "hanging_file",
        &[
            ("scripts/a.lua", "while true do end"),
            (
                "scripts/b.lua",
                "on.login(function(player) player:message('welcome') end)",
            ),
        ],
    );
    let folders = Folders {
        own: folder,
        ported: None,
    };
    game.engine
        .limit_scripts(std::time::Duration::from_millis(50));
    let report = game.engine.load(&folders).unwrap();
    assert_eq!(report.broken.len(), 1, "{:?}", report.broken);
    assert!(report.broken[0].contains("a.lua:1"), "{:?}", report.broken);
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(game.told(), ["welcome"]);
}

#[test]
fn commands_ask_for_the_rank() {
    let game = game();
    game.load(&own(
        "words",
        "on.say{ words = '!hello', run = function(player, given) player:message(given.word .. '|' .. given.text) end }
         on.say{ words = '/god', access = 'god', run = function(player) player:message('god') end }",
    ));
    assert!(game.engine.say(game.player, "!hello  there you ", 0));
    assert!(!game.engine.say(game.player, "!hellos", 0));
    assert!(!game.engine.say(game.player, "/god", 0));
    assert_eq!(game.told(), ["!hello|there you"]);
}

/// What a command takes comes read and checked, or the player is told why not.
#[test]
fn commands_get_what_they_ask_for() {
    let game = game();
    game.load(&own(
        "takes",
        "local function show(player, given)
             player:message(('%s|%s|%s|%s'):format(given.who:name(), given.how_many, given.mode, tostring(given.why)))
         end
         on.say{ words = '!take', run = show, takes = {
             { 'who', 'player', otherwise = 'oneself' }, { 'how_many', 'number', least = 1, most = 50, otherwise = 3 },
             { 'mode', 'choice', of = { 'One', 'Two' }, otherwise = 'One' }, { 'why', 'text', longest = 9, optional = true } } }
         on.say{ words = '!at', takes = { { 'place', 'position' } }, run = function(player, given)
             player:message(('%d %d %d'):format(given.place.x, given.place.y, given.place.z)) end }
         on.say{ words = '!none', takes = {}, run = function(player) player:message('none') end }",
    ));
    for (said, answer) in [
        ("!take", "Tester|3|One|nil"),
        ("!take tester , 50, TWO, a, b,c", "Tester|50|Two|a, b,c"),
        ("!take ,,two", "Tester|3|Two|nil"),
        ("!take nobody", "A player with this name is not online."),
        (
            "!take tester, 0",
            "The how many must be a whole number from 1 to 50.",
        ),
        (
            "!take tester, 0x10",
            "The how many must be a whole number from 1 to 50.",
        ),
        (
            "!take tester, 1e1",
            "The how many must be a whole number from 1 to 50.",
        ),
        (
            "!take tester, nan",
            "The how many must be a whole number from 1 to 50.",
        ),
        (
            "!take tester, 1, three",
            "The mode must be one of: One, Two.",
        ),
        (
            "!take tester, 1, one, much too long",
            "The why may have up to 9 letters.",
        ),
        ("!at 100, 200, 7", "100 200 7"),
        ("!at {x = 100, y = 200, z = 7}", "100 200 7"),
        (
            "!at 70000, 200, 7",
            "A position is written like this: 100, 200, 7.",
        ),
        ("!at", "Use: !at x, y, z"),
        ("!none", "none"),
        ("!none at all", "Use: !none"),
    ] {
        assert!(game.engine.say(game.player, said, 0));
        assert_eq!(game.told(), [answer], "{said}");
    }
}

#[test]
fn scripts_of_canary_run_through_the_bridge() {
    let mut game = game();
    game.world.borrow_mut().name = "Test".into();
    let report = game.load(&canary(
        "bridge",
        "local lever = Action()
         function lever.onUse(player, item, fromPosition, target, toPosition)
            assert(target.itemid == 0 and fromPosition == toPosition)
            assert(item.itemid == 101 and item.uid == 600)
            assert(player:getStorageValue(10) == -1)
            player:setStorageValue(10, 5)
            player:kv():scoped('quest'):set('done', true)
            assert(player:getStorageValue(10) == 5)
            local given = player:addItem(3031, 150)
            assert(#given == 2, 'two piles')
            assert(player:getItemCount(3031) == 150)
            assert(player:removeItem(3031, 151) == false)
            assert(player:removeItem(3031, 120))
            player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'left ' .. player:getItemCount(3031))
            item:transform(102)
            addEvent(function(id, position)
                Tile(position):getItemById(102):transform(101)
                Player(id):sendTextMessage(MESSAGE_LOOK, configManager.getString(configKeys.SERVER_NAME))
            end, 1000, player:getId(), item:getPosition())
            return true
         end
         lever:aid(500)
         lever:register()

         local step = MoveEvent()
         function step.onStepIn(creature, item, position, fromPosition)
            Player(creature:getId()):sendCancelMessage('no way')
            creature:teleportTo(fromPosition, true)
            return true
         end
         step:position(Position(102, 102, 7))
         step:register()

         local word = TalkAction('!pos', '/pos')
         function word.onSay(player, words, param) player:sendCancelMessage(words .. param) return true end
         word:separator(' ')
         word:groupType('normal')
         word:register()",
    ));
    assert_eq!((report.ready, report.waiting), (3, vec![]));
    game.use_at(at(1, 1), LEVER, ITSELF);
    assert_eq!(game.told(), ["left 30"]);
    assert_eq!(game.types_at(at(1, 1))[1], LEVER + 1);
    game.wait(1_000);
    assert_eq!(game.types_at(at(1, 1))[1], LEVER);
    assert_eq!(game.told(), ["Test"]);
    game.place(at(2, 2));
    assert_eq!(game.position(), at(1, 0));
    assert!(game.engine.say(game.player, "/pos 1", 0));
    assert_eq!(game.told(), ["no way", "/pos1"]);
}

#[test]
fn houses_answer_scripts_of_canary() {
    let game = game();
    let plan = HousePlan {
        id: HOUSE,
        name: "Small Hut".into(),
        entry: at(0, 0),
        rent: 500,
        ..HousePlan::default()
    };
    game.world.borrow_mut().load_houses(vec![plan]);
    // Only with premium are guests invited.
    if let Some(player) = game
        .world
        .borrow_mut()
        .creature_mut(game.player)
        .and_then(Creature::player_mut)
    {
        player.premium_until = u32::MAX;
    }
    let report = game.load(&canary(
        "houses",
        "local word = TalkAction('!house')
         function word.onSay(player, words, param)
            local house = Tile(Position(104, 104, 7)):getHouse()
            assert(house == House(7) and House(8) == nil and #Game.getHouses() == 1)
            assert(player:getTile():getHouse() == nil and player:getHouse() == nil)
            assert(house:getName() == 'Small Hut' and house:getRent() == 500)
            assert(house:getExitPosition() == Position(100, 100, 7))
            assert(house:getTileCount() == 1 and #house:getTiles() == 1)
            assert(house:getOwnerGuid() == 0 and not house:isInvited(player))
            assert(not house:canEditAccessList(GUEST_LIST, player))
            assert(house:setHouseOwner(player:getGuid()))
            assert(house:getOwnerGuid() == 7 and player:getHouse() == house)
            assert(house:canEditAccessList(SUBOWNER_LIST, player))
            house:setAccessList(GUEST_LIST, 'Ana')
            assert(house:getAccessList(GUEST_LIST) == 'Ana')
            assert(house:getDoorIdByPosition(player:getPosition()) == nil)
            player:setEditHouse(house, GUEST_LIST)
            assert(player:sendHouseWindow(house, GUEST_LIST))
            assert(not house:kickPlayer(player, player), 'it is not inside')
            assert(house:setHouseOwner(99) == false, 'nobody with this number')
            assert(house:setHouseOwner(0) and player:getHouse() == nil)
            player:sendCancelMessage('done')
            return true
         end
         word:groupType('normal')
         word:register()",
    ));
    assert_eq!((report.ready, report.waiting), (1, vec![]));
    game.events();
    assert!(game.engine.say(game.player, "!house", 0));
    let events = game.events();
    let shown = |event: &GameEvent| matches!(event, GameEvent::HouseListShown { house: HOUSE, .. });
    assert!(events.iter().any(shown));
    let done =
        |event: &GameEvent| matches!(event, GameEvent::Told { text, .. } if &**text == "done");
    assert!(events.iter().any(done));
}

#[test]
fn what_needs_a_missing_function_does_not_start() {
    let mut game = game();
    let report = game.load(&canary(
        "missing",
        "local function reward(player) player:addPremiumDays(1) end
         local lever = Action()
         function lever.onUse(player, item)
            player:setStorageValue(10, 1)
            reward(player)
            return true
         end
         lever:aid(500)
         lever:register()",
    ));
    assert_eq!(report.ready, 0);
    assert_eq!(report.missing, [("Player:addPremiumDays".to_owned(), 1)]);
    game.use_at(at(1, 1), LEVER, ITSELF);
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!(player.data.get("storage.10"), None);
}

#[test]
fn scripts_of_canary_cannot_reach_the_system() {
    let game = game();
    game.load(&canary(
        "closed",
        "assert(os.execute == nil and io.popen == nil and os.remove == nil and ffi == nil)
         assert(io.open('new.txt', 'w') == nil)
         assert(not pcall(require, 'ffi'))
         assert(require('os').execute == nil and require('io').popen == nil)
         assert(io.open('../settings.toml') == nil and io.open('npcs/../settings.toml') == nil)
         assert(io.open('C:/Windows/win.ini') == nil and io.open('/etc/hosts') == nil)
         assert(io.open('npcs/test.lua'))
         assert(loadstring(string.dump(function() end)) == nil)
         assert(loadstring('return 5')() == 5)
         assert(not pcall(configManager.getString, 'MYSQL_PASS'))",
    ));
}

#[test]
fn scripts_talk_to_the_client() {
    let game = game();
    let folders = canary(
        "modules",
        "local change = EventCallback('Change')
         function change.playerOnStorageUpdate(player, key, value, before)
            player:sendCancelMessage(key .. ':' .. before .. '>' .. value)
         end
         change:register()
         local window = CreatureEvent('Window')
         function window.onModalWindow(player, number, button, choice)
            player:sendCancelMessage(number .. ',' .. button .. ',' .. choice)
         end
         window:register()
         local word = TalkAction('!ask')
         function word.onSay(player)
            player:registerEvent('Window')
            local ask = ModalWindow(300, 'T', 'M')
            ask:addButton(1, 'Yes')
            ask:setDefaultEnterButton(1)
            ask:sendToPlayer(player)
            return true
         end
         word:groupType('normal')
         word:register()",
    );
    fs::write(
        folders.own.join("scripts/answers.lua"),
        "on.packet(208, function(player, message)
            assert(message:getU16() == 0x0201 and message:getString() == 'xy' and message:getByte() == 9)
            assert(message:getU32() == 0 and message:getUnreadBytes() == 0)
            player:set_storage(10, 5)
         end)",
    )
    .unwrap();
    game.load(&folders);

    let sent = |game: &Game| {
        let events = game.events().into_iter();
        let messages = events.filter_map(|event| match event {
            GameEvent::Sent { message, .. } => Some(message.into_vec()),
            _ => None,
        });
        messages.collect::<Vec<_>>()
    };
    let who = game.player;
    let track = [1, 2, 2, 0, b'x', b'y', 9];
    assert!(game.engine.receive(who, 208, &track, 1_000));
    assert_eq!(game.told(), ["10:-1>5"]);
    assert!(!game.engine.receive(who, 9, &[], 0));

    assert!(game.engine.say(who, "!ask", 0));
    let window = [
        &[0xFA, 44, 1, 0, 0, 1, 0, b'T', 1, 0, b'M', 1, 3, 0][..],
        b"Yes",
        &[1, 0, 255, 1, 0],
    ];
    assert_eq!(sent(&game), [window.concat()]);
    assert!(game.engine.receive(who, 0xF9, &[44, 1, 0, 0, 1, 2], 0));
    assert_eq!(game.told(), ["300,1,2"]);
}

#[test]
fn whoever_arrives_hears_the_news() {
    const KNIGHT: u8 = 4;
    const ELITE_KNIGHT: u8 = 8;
    let game = game();
    game.world.borrow_mut().name = "Test".into();
    let report = game.engine.load(&Folders {
        own: common::own_scripts(),
        ported: None,
    });
    assert_eq!(report.unwrap().broken, Vec::<String>::new());
    let vocation = |change: &dyn Fn(&mut kinetix_game::Player)| {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        let player = player.player_mut().unwrap();
        change(player);
        player.vocation
    };
    vocation(&|player| player.vocation = ELITE_KNIGHT);
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(game.told(), ["Please choose your outfit."]);
    // Without premium it is a common knight, until there is premium again.
    assert_eq!(vocation(&|_| ()), KNIGHT);
    vocation(&|player| {
        player.premium_until = u32::MAX;
        player.last_login = 86_400;
    });
    assert!(game.engine.login(game.player, game.now));
    assert_eq!(vocation(&|_| ()), ELITE_KNIGHT);
    let told = game.told();
    assert!(
        told[0].starts_with("Your last visit in Test: 0"),
        "{told:?}"
    );
    common::forgive_scripts();
}

#[test]
fn the_forge_and_titles_answer_scripts_of_canary() {
    let mut game = game();
    let report = game.load(&canary(
        "forge",
        "local lever = Action()
         function lever.onUse(player, item)
            assert(player:getForgeDusts() == 0 and player:getForgeDustLevel() == 100)
            player:addForgeDusts(150)
            assert(player:getForgeDusts() == 150)
            player:removeForgeDusts(1000)
            assert(player:getForgeDusts() == 0)
            player:setForgeDusts(-5)
            assert(player:getForgeDusts() == 0)
            assert(not pcall(player.setForgeDusts, player, 'many'))
            player:addForgeDustLevel(9000)
            assert(player:getForgeDustLevel() == 4600)
            assert(player:getForgeSlivers() == 0 and player:getForgeCores() == 0)
            assert(#Game.getFiendishMonsters() == 0 and Game.makeFiendishMonster(77) == 0)
            assert(Game.removeInfluencedMonster(player:getId()) == false)
            assert(player:openForge())
            assert(#player:getTitles() == 0)
            assert(player:getLoyaltyPoints() == 0 and player:getLoyaltyBonus() == 0)
            assert(player:getLoyaltyTitle() == '')
            assert(player:addBadge(17) and not player:addBadge(17) and not player:addBadge(99))
            assert(player:addTitle(1) == false and player:addTitle(250) == false, 'only while deserved')
            assert(player:addTitle(23) and #player:getTitles() == 1)
            assert(player:setCurrentTitle(23))
            player:sendTextMessage(MESSAGE_LOOK, 'done')
            return true
         end
         lever:aid(500)
         lever:register()",
    ));
    assert_eq!((report.ready, report.waiting), (1, vec![]));
    game.use_at(at(1, 1), LEVER, ITSELF);
    assert_eq!(game.told(), ["done"]);
}

#[test]
fn a_quest_is_announced_by_its_name() {
    let mut game = game();
    let report = game.load(&canary(
        "banner",
        "local lever = Action()
         function lever.onUse(player, item)
            player:sendGameEvent(GAME_EVENT_QUEST, 'Tomes', false)
            player:sendGameEvent(GAME_EVENT_QUEST, 'Tomes', true)
            player:sendGameEvent(GAME_EVENT_SIMPLE, 8)
            player:sendGameEvent(GAME_EVENT_LEADER_MONSTER_KILLED, 258, 5)
            assert(player:sendGameEvent(250, 1) == false)
            return true
         end
         lever:aid(500)
         lever:register()",
    ));
    assert_eq!((report.ready, report.waiting), (1, vec![]));
    game.use_at(at(1, 1), LEVER, ITSELF);
    let sent: Vec<_> = game
        .events()
        .into_iter()
        .filter_map(|event| match event {
            GameEvent::Sent { message, .. } => Some(message.to_vec()),
            _ => None,
        })
        .collect();
    let quest = |end: u8| [b"\x75\x08\x05\0Tomes".as_slice(), &[end]].concat();
    let simple = vec![0x75, 1, 8];
    assert_eq!(sent[..3], [quest(0), quest(1), simple]);
    assert_eq!(sent[3][2..], [2, 1, 5, 0, 0, 0]);
}

#[test]
fn scripts_teach_about_weapons_only_what_is_left_to_learn() {
    use kinetix_data::{
        gear::{Arm, FightSkill, Gear},
        proficiency::{Gain, Perk, Proficiencies},
    };
    const BLADE: u16 = 3_264;
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(GRASS, ground);
    let lever = ItemType {
        fixed: true,
        ..ItemType::default()
    };
    types.insert(LEVER, lever);
    types.insert(BLADE, ItemType::default());
    let sharp = Gear {
        arm: Arm::Melee(FightSkill::Sword),
        ..Gear::default()
    };
    types.set_gear(BLADE, sharp);
    types.set_proficiency(BLADE, 1);
    let raw = |type_id, action| RawItem {
        type_id,
        details: action,
    };
    let details = RawDetails {
        action_id: 500,
        ..RawDetails::default()
    };
    let tiles: Vec<_> = (0..9)
        .map(|n| RawTile {
            position: at(n % 3, n / 3),
            items: match n {
                4 => vec![raw(GRASS, None), raw(LEVER, Some(details.clone().into()))],
                _ => vec![raw(GRASS, None)],
            },
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    let mut proficiencies = Proficiencies::default();
    let perk = Perk {
        gain: Gain::Attack,
        amount: 1,
    };
    proficiencies.insert(1, vec![Box::from([perk])]);
    world.proficiencies = proficiencies;
    let mut game = Game::new(world, at(0, 0));
    game.load(&canary(
        "proficiency",
        "local lever = Action()
         function lever.onUse(player, item)
            assert(ItemType(3264):isWeapon())
            assert(player:addWeaponExperience(500, 3264))
            assert(not player:addWeaponExperience(500, 0), 'nothing held')
            assert(not player:addWeaponExperience(500, 100), 'not a weapon')
            assert(not player:addWeaponExperience(-5, 3264))
            assert(player:addWeaponExperience(1e12, 3264))
            assert(not player:addWeaponExperience(1, 3264), 'mastered')
            player:sendTextMessage(MESSAGE_LOOK, 'done')
            return true
         end
         lever:aid(500)
         lever:register()",
    ));
    game.use_at(at(1, 1), LEVER, ITSELF);
    assert_eq!(game.told(), ["done"]);
    let world = game.world.borrow();
    assert!(world.has_mastered(game.player, BLADE));
}

/// The player puts one of something on a tile.
fn throw(game: &mut Game, from: Spot, type_id: u16, to: Position) {
    game.now += 2_000;
    let order = kinetix_game::MoveOrder {
        from,
        stack: match from {
            Spot::Tile(position) => game.index_of(position, type_id),
            _ => 0,
        },
        type_id,
        count: 1,
        to: Spot::Tile(to),
    };
    game.world
        .borrow_mut()
        .move_item(game.player, order, game.now);
    game.engine.settle(game.now);
}

#[test]
fn what_is_put_down_or_worn_is_noticed() {
    let mut game = game();
    let report = game.load(&canary(
        "sensors",
        "local basin = MoveEvent()
         function basin.onAddItem(moved, tile, position)
            assert(tile.itemid == 101 and position == Position(101, 101, 7))
            Game.createItem(3031, 5, Position(100, 100, 7))
            moved:remove()
            return true
         end
         basin:aid(500)
         basin:register()
         local coin = MoveEvent()
         function coin.onRemoveItem(moved, position)
            Game.getPlayers()[1]:sendCancelMessage('taken from ' .. position.x)
            return true
         end
         coin:id(3031)
         coin:register()
         local bag = MoveEvent()
         function bag.onDeEquip(player, item, slot, isCheck)
            player:sendCancelMessage('off ' .. slot .. tostring(isCheck))
            return true
         end
         bag:id(103)
         bag:register()",
    ));
    assert_eq!(
        (report.ready, report.waiting, report.unheard),
        (3, vec![], vec![])
    );
    {
        let mut world = game.world.borrow_mut();
        let coins = world.create_item(COIN, 1).unwrap();
        world.lay_down(at(2, 1), coins).unwrap();
    }
    throw(&mut game, Spot::Tile(at(2, 1)), COIN, at(1, 1));
    assert_eq!(game.told(), ["taken from 102"]);
    assert_eq!(game.types_at(at(1, 1)), [GRASS, LEVER]);
    assert_eq!(game.types_at(at(0, 0)), [GRASS, COIN]);
    throw(&mut game, Spot::Body(3), BACKPACK, at(2, 1));
    assert_eq!(game.told(), ["off 3false"]);
}

#[test]
fn scripts_of_a_ring_answer_for_both_its_forms() {
    let mut game = game();
    let report = game.load(&canary(
        "rings",
        "local on, off = MoveEvent(), MoveEvent()
         function on.onEquip(player, item, slot, isCheck)
            if not isCheck then player:sendTextMessage(MESSAGE_LOOK, 'on ' .. item:getId()) end
            return true
         end
         on:id(104)
         on:register()
         function off.onDeEquip(player, item, slot, isCheck)
            player:sendTextMessage(MESSAGE_LOOK, 'off ' .. item:getId())
            return true
         end
         off:id(105)
         off:register()
         assert(ItemType(104):getTransformEquipId() == 105 and ItemType(105):getTransformEquipId() == 0)
         assert(ItemType(105):getTransformDeEquipId() == 104)",
    ));
    assert_eq!((report.ready, report.waiting), (2, vec![]));
    // What is given goes to its slot when that is free.
    game.run("assert(world.players()[1]:give(104))");
    game.engine.settle(game.now);
    assert_eq!(game.told(), ["on 105"]);
    for told in ["off 104", "on 105"] {
        game.now += 2_000;
        game.world.borrow_mut().set_time(game.now);
        game.world
            .borrow_mut()
            .equip_by_key(game.player, RING, None);
        game.engine.settle(game.now);
        assert_eq!(game.told(), [told]);
    }
}

#[test]
fn a_changed_wound_may_heal() {
    let game = game();
    let report = game.load(&canary(
        "wounds",
        "local answers = {
            function(one, kind) return one, COMBAT_HEALING, 0, kind end,
            function() return true end,
            function(one, kind, two, other, origin)
               assert(origin == ORIGIN_SPELL and one == 10)
               return one, kind, two, other
            end,
         }
         local change = CreatureEvent('Change')
         function change.onHealthChange(creature, by, one, kind, two, other, origin)
            return answers[creature:getStorageValue(1)](one, kind, two, other, origin)
         end
         change:register()
         local word = TalkAction('!wound')
         function word.onSay(player, words, param)
            player:registerEvent('Change')
            player:addHealth(-50)
            assert(player:getHealth() == 50, 'a script is not asked about itself')
            player:setStorageValue(1, tonumber(param))
            doTargetCombatHealth(0, player, COMBAT_FIREDAMAGE, -10, -10)
            local speed, base = player:getSpeed(), player:getBaseSpeed()
            player:changeSpeed(30)
            assert(player:getSpeed() == speed + 30 and player:getBaseSpeed() == base)
            player:changeSpeed(-30)
            assert(player:getSpeed() == speed)
            assert(player:addTaskHuntingPoints(5) == 5 and not player:removeTaskHuntingPoints(900))
            assert(player:removeTaskHuntingPoints(2) and not pcall(player.addTaskHuntingPoints, player, -3))
            assert(player:getTaskHuntingPoints() % 3 == 0 and player:getTaskHuntingPoints() > 0)
            assert(type(player.setSomethingNobodyKnows) == 'nil')
            assert(player:say('hi', TALKTYPE_MONSTER_YELL) and player:say('hi', TALKTYPE_SAY, false, 0))
            assert(#Game.getSpectators(player:getPosition(), false, true) == 1)
            local tile = player:getTile()
            assert(not tile:hasFlag(bit.bor(TILESTATE_IMMOVABLEBLOCKSOLID, TILESTATE_FLOORCHANGE)))
            player:sendCancelMessage('done')
            return true
         end
         word:separator(' ')
         word:groupType('normal')
         word:register()",
    ));
    assert_eq!((report.ready, report.waiting), (2, vec![]));
    for (answer, health) in [(1, 60), (2, 50), (3, 40)] {
        game.world.borrow_mut().set_health(game.player, 100);
        assert!(game.engine.say(game.player, &format!("!wound {answer}"), 0));
        assert_eq!(game.told().last().unwrap(), "done");
        let world = game.world.borrow();
        assert_eq!(world.creature(game.player).unwrap().health(), health);
    }
}

#[test]
fn the_staff_gives_rewards_charms_and_skulls() {
    let game = game();
    game.load(&canary(
        "gifts",
        r#"
        local command = TalkAction("!gifts")
        function command.onSay(player)
            local bag = player:getReward(os.time(), true)
            assert(player:addItemBatchToPaginedContainer(bag, 3031, 250) == 250)
            assert(player:addItemBatchToPaginedContainer(bag, 65000, 1) == 0)
            assert(not pcall(player.addItemBatchToPaginedContainer, player, nil, 103, 1))
            assert(player:setSkull(SKULL_RED) and player:getSkull() == SKULL_RED)
            assert(player:setSkullTime(60))
            assert(not player:setSkull(SKULL_ORANGE) and player:setSkull(SKULL_NONE))
            player:unlockAllCharmRunes()
            player:resetCharmsBestiary()
            player:sendTextMessage(MESSAGE_LOOK, "all done")
            return true
        end
        command:groupType("normal")
        command:register()
        "#,
    ));
    game.world.borrow_mut().equip(game.player, Vec::new());
    let _ = game.engine.say(game.player, "!gifts", game.now);
    assert_eq!(game.told().last().unwrap(), "all done");
    assert_eq!(game.world.borrow().rewards(game.player), 1);
}

#[test]
fn what_drains_mana_is_told_apart() {
    let game = game();
    game.load(&canary(
        "drains",
        r#"
        local mana, health = CreatureEvent("Mana"), CreatureEvent("Health")
        function mana.onManaChange(creature, by, one, kind, two, other)
            return one * 2, kind, two, other
        end
        function health.onHealthChange(creature, by, one, kind, two, other)
            return one * 3, kind, two, other
        end
        mana:register()
        health:register()
        local word = TalkAction("!drain")
        function word.onSay(player)
            player:registerEvent("Mana")
            player:registerEvent("Health")
            player:setMaxMana(100)
            player:addMana(100)
            doTargetCombatMana(0, player, -5, -5)
            return true
        end
        word:groupType("normal")
        word:register()
        "#,
    ));
    let health = game.world.borrow().creature(game.player).unwrap().health();
    assert!(game.engine.say(game.player, "!drain", 0));
    let world = game.world.borrow();
    let hurt = world.creature(game.player).unwrap();
    assert_eq!((hurt.player().unwrap().mana, hurt.health()), (90, health));
}

#[test]
fn the_staff_hides_silences_and_closes_the_world() {
    let game = game();
    let id = game.player;
    let mut folders = canary(
        "staff",
        r#"
        local command = TalkAction("!staff")
        function command.onSay(player)
            assert(player:setGhostMode(true) and player:isInGhostMode())
            player:setGhostMode(false)
            assert(not player:isInGhostMode())
            assert(player:getIp() == 0 and Game.convertIpToString(0) == "none")
            assert(Game.getGameState() == GAME_STATE_NORMAL)
            Game.setGameState(GAME_STATE_CLOSED)
            assert(Game.getGameState() == GAME_STATE_CLOSED)
            Game.setGameState(GAME_STATE_NORMAL)
            saveServer()
            assert(cleanMap() == 0)
            player:sendTextMessage(MESSAGE_LOOK, "all done")
            return true
        end
        command:groupType("gamemaster")
        command:register()
        "#,
    );
    folders.own = common::own_scripts();
    game.load(&folders);
    let set_rank = |rank| {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(id).and_then(Creature::player_mut);
        player.unwrap().rank = rank;
    };
    let silent = || game.world.borrow().silent_for(id, Silence::Everywhere);
    assert!(!game.engine.say(id, "/mute Tester, 5", game.now));
    set_rank(4);
    assert!(game.engine.say(id, "/mute Tester, 5", game.now));
    assert_eq!(game.told(), ["You cannot mute someone of the staff."]);
    assert_eq!(silent(), 0);
    let _ = game.engine.say(id, "!staff", game.now);
    assert_eq!(game.told(), ["all done"]);
}

/// What a spell needs, to be changed in one place by each case.
const SPARK: [(&str, &str); 9] = [
    ("id", "900"),
    ("words", "'exori test'"),
    ("group", "'attack'"),
    ("vocations", "{ 'druid' }"),
    ("level", "8"),
    ("mana", "20"),
    ("cooldown", "2"),
    ("aim", "'self'"),
    ("heal", "{ magic = { 1, 2 } }"),
];

fn spark(name: &str, changes: &[(&str, &str)]) -> String {
    let mut options = SPARK.to_vec();
    options.retain(|(option, _)| changes.iter().all(|(changed, _)| changed != option));
    options.extend(changes.iter().filter(|(_, value)| !value.is_empty()));
    let options: Vec<_> = options
        .iter()
        .map(|(option, value)| format!("{option} = {value}"))
        .collect();
    format!("spell('{name}', {{ {} }})\n", options.join(", "))
}

const SHARD: &str = "
rune('Shard Rune', { id = 900, item = 3155, group = 'attack', level = 8, magic_level = 0,
    cooldown = 2, aim = 'tile', element = 'ice', damage = { magic = { 1, 2 } } })";

#[test]
fn a_spell_written_wrong_says_what_is_wrong() {
    let area = |rows: &str| spark("Spark", &[("area", rows)]);
    let hurt = |amount: &str| {
        spark(
            "Spark",
            &[("heal", ""), ("damage", amount), ("element", "'fire'")],
        )
    };
    let lasting = |given: &str| {
        spark(
            "Spark",
            &[("heal", ""), ("over_time", given), ("element", "'fire'")],
        )
    };
    let making = |given: &str| {
        spark(
            "Spark",
            &[("heal", ""), ("group", ""), ("aim", ""), ("makes", given)],
        )
    };
    let good = [
        making("{ item = 103, count = 3 }, soul = 2"),
        making("{ item = 103, count = 3, from = 104 }"),
        spark("Spark", &[]),
        spark("Spark", &[("effect", "'fire area'"), ("cures", "'poison'")]),
        spark(
            "Spark",
            &[
                ("effect", "40"),
                ("cooldown", "0.5"),
                ("vocations", "{ 'elder druid' }"),
            ],
        ),
        area("{ '. x .', 'x + x' }"),
        hurt("{ magic = { 0, 1 }, plus = { 2, 2 } }"),
        hurt("function() return 1, 2 end"),
        hurt("{ skill = { 1 / 3, 1 }, attack = { 1, 2 }, plus = { 7, 13 }, times = 1.28 }"),
        hurt("{ power = 15, at_least = { 5, 10 } }") + SHARD,
        area("{ 'x o x', diagonal = { 'x .', '. o' } }"),
        lasting("{ condition = 'fire', every = 3, times = 25, each = 45 }"),
        lasting("{ condition = 'curse', every = 3, hits = { 45, 40, 5 } }"),
        spark("Spark", &[("aim", "'named'")]),
        spark("Spark", &[("id", "false"), ("text", "true")]),
        spark("Spark", &[("heal", ""), ("cast", "function() end")]),
        spark(
            "Spark",
            &[
                ("heal", ""),
                ("haste", "{ times = 1.3, plus = 24, lasts = 31 }"),
            ],
        ),
        hurt("{ magic_power = 90 }, chain = { targets = 6, reach = 4, effect = 40 }"),
        hurt("{ magic_power = 90 }, area = { 'x o' }, wider = { 'x x o' }"),
        hurt("{ magic_power = 90 }, area = { 'x o' }, reached = function() end"),
        hurt("{ magic_power = 90, spread = 0.3 }"),
        SHARD.replace(
            "cooldown",
            "needs_free_tile = true, leaves = 'magic wall', lasts = { 16, 24 }, cooldown",
        ),
    ];
    for (index, script) in good.iter().enumerate() {
        game().load(&own(&format!("spell_good_{index}"), script));
    }
    let bad = [
        (spark("Spark", &[("mana", "")]), "it needs 'mana'"),
        (
            spark("Spark", &[("mana", "-1")]),
            "'mana' must be a whole number",
        ),
        (
            spark("Spark", &[("manna", "1")]),
            "there is no option 'manna'",
        ),
        (
            spark("Spark", &[("aim", "'back'")]),
            "'aim' must be one of: ahead",
        ),
        (
            spark("Spark", &[("vocations", "{ 'wizard' }")]),
            "'vocations' must be",
        ),
        (
            spark("Spark", &[("effect", "'fireworks'")]),
            "'effect' must be",
        ),
        (
            spark("Spark", &[("cooldown", "0 / 0")]),
            "'cooldown' must be",
        ),
        (spark("Spark", &[("heal", "")]), "it needs something to do"),
        (making("{ item = 103 }"), "'makes' must be a table with"),
        (
            making("{ item = 103, count = 0 }"),
            "'count' is a whole number",
        ),
        (
            making("{ item = 103, count = 1 }, heal = { magic = { 1, 2 } }"),
            "does nothing else",
        ),
        (
            making("{ item = 103, count = 1 }, area = { 'x o' }"),
            "does nothing else",
        ),
        (
            making("{ item = 103, count = 1 }, soul = 201"),
            "'soul' must be a whole number",
        ),
        (hurt("{ power = -1 }"), "'damage' must be"),
        (hurt("{ power = 9, spread = 2 }"), "'damage' must be"),
        (
            hurt("{ magic = { 1, 2 }, spread = 0.1 }"),
            "'damage' must be",
        ),
        (hurt("{ plus = { 1, 2 } }"), "'damage' must be"),
        (hurt("{ magic = { 1, 2 }, times = 0 }"), "'damage' must be"),
        (
            spark("Spark", &[("element", "'fire'")]),
            "only what hurts has an 'element'",
        ),
        (
            spark("Spark", &[("leaves", "'fire field'")]),
            "cannot both hurt and help",
        ),
        (
            area("{ 'x o x', diagonal = { 'x x' } }"),
            "'area' must be a drawing",
        ),
        (
            spark("Spark", &[("light", "{ level = 8, lasts = 60 }")]),
            "'light' must be a table with: color, lasts, level",
        ),
        (
            lasting("{ condition = 'fire', every = 3, times = 25 }"),
            "either 'hits' or 'times'",
        ),
        (
            lasting("{ condition = 'fire', every = 0.1, hits = { 1 } }"),
            "1 second or more",
        ),
        (
            lasting("{ condition = 'fire', every = 3, hits = { 0 } }"),
            "whole numbers above 0",
        ),
        (
            hurt("{ power = 9 }, chain = { targets = 3, reach = 4 }, area = { 'x o' }"),
            "either a 'chain' or an 'area'",
        ),
        (
            hurt("{ power = 9 }, chain = { targets = 0, reach = 4 }"),
            "'chain' must be",
        ),
        (
            hurt("{ power = 9 }, wider = { 'x x o' }"),
            "'wider' takes the place",
        ),
        (
            hurt("{ power = 9 }, reached = function() end"),
            "'reached' needs",
        ),
        (
            spark("Spark", &[("lasts", "10")]),
            "'lasts' is of what it 'leaves'",
        ),
        (
            spark("Spark", &[("also_heals", "{ 'Rat' }")]),
            "'also_heals' is for",
        ),
        (
            spark("Spark", &[("haste", "{ times = 9, plus = 0, lasts = 1 }")]),
            "a number from 1 to 5",
        ),
        (spark("Spark", &[("cast", "'heal'")]), "'cast' must be"),
        (
            SHARD.replace("'tile'", "'self'"),
            "'aim' must be one of: target, tile",
        ),
        (
            SHARD.replace("item = 3155,", ""),
            "rune 'Shard Rune': it needs 'item'",
        ),
        (
            SHARD.to_owned() + &SHARD.replace("Shard", "Other"),
            "'Shard Rune' already has this",
        ),
        (
            spark("Spark", &[("heal", "{ magic = { 2, 1 } }")]),
            "'heal' must be",
        ),
        (
            spark("Spark", &[("heal", "{ magic = { 1, 2 }, extra = 1 }")]),
            "'heal' must be",
        ),
        (
            spark("Spark", &[("heal", ""), ("damage", "{ magic = { 1, 2 } }")]),
            "needs an 'element'",
        ),
        (
            spark("Spark", &[("second_group", "'focus'")]),
            "go together",
        ),
        (area("{ '. x .', 'x x x' }"), "'area' must be a drawing"),
        (area("{ 'x o x', 'x x' }"), "'area' must be a drawing"),
        (area("{ 'o o' }"), "'area' must be a drawing"),
        (
            spark("Spark", &[]) + &spark("spark", &[("id", "901"), ("words", "'a'")]),
            "already has this name",
        ),
        (
            spark("Spark", &[]) + &spark("Other", &[("id", "901"), ("words", "'EXORI test'")]),
            "already has this words",
        ),
        (
            spark("Spark", &[]) + &spark("Other", &[("words", "'a'")]),
            "already has this id",
        ),
    ];
    for (index, (script, reason)) in bad.iter().enumerate() {
        let folders = own(&format!("spell_bad_{index}"), script);
        let broken = game().engine.load(&folders).unwrap().broken;
        assert_eq!(broken.len(), 1, "{script}");
        assert!(
            broken[0].contains("test.lua:") && broken[0].contains(reason),
            "{broken:?}"
        );
    }
}

#[test]
fn each_spell_has_the_sound_of_the_client() {
    let script = "
        for id, words in pairs({ [88] = 'exori loud', [301] = 'exori quiet' }) do
            spell(words, { id = id, words = words, vocations = { 'druid' }, group = 'healing', level = 8,
                mana = 20, cooldown = 0, group_cooldown = 0, aim = 'self', heal = { magic = { 1, 1 }, plus = { 1, 1 } } })
        end";
    let game = game();
    let mut folders = canary("spell_sounds_none", "");
    folders.own = folder("spell_sounds", &[("scripts/test.lua", script)]);
    game.load(&folders);
    {
        let mut world = game.world.borrow_mut();
        let druid = world.creature_mut(game.player).unwrap();
        let druid = druid.player_mut().unwrap();
        (druid.vocation, druid.mana) = (2, 100);
    }
    let heard = |words: &str, now| {
        game.events();
        let _ = game.engine.say(game.player, words, now);
        let sounds = game.events().into_iter().filter_map(|event| match event {
            kinetix_game::GameEvent::Sound { sound, by, .. } => {
                Some((sound, by == Some(game.player)))
            }
            _ => None,
        });
        sounds.collect::<Vec<_>>()
    };
    assert_eq!(heard("exori loud", 10_000), [(1088, true)]);
    assert_eq!(heard("exori quiet", 20_000), []);
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!(player.mana, 60, "both were cast");
}

#[test]
fn a_spell_makes_items_out_of_others() {
    let script = "
        local function making(id, words, item)
            spell(words, { id = id, words = words, vocations = { 'druid' }, level = 8, mana = 20,
                soul = 2, cooldown = 0, group_cooldown = 0, makes = { item = item, count = 1, from = 3_031 } })
        end
        making(900, 'adori ring', 104) making(901, 'adori none', 60000)";
    let game = game();
    let mut folders = canary("spell_makes_none", "");
    folders.own = folder("spell_makes", &[("scripts/test.lua", script)]);
    game.load(&folders);
    game.run(
        "local p = world.players()[1] p:take(3_031, p:carries(3_031)) assert(p:give(3_031, 2))",
    );
    // The ring made goes to the finger, where it is another.
    let state = || {
        let world = game.world.borrow();
        let player = world.creature(game.player).unwrap().player().unwrap();
        let has = |item| world.count_carried(game.player, item, None);
        (has(3_031), has(RING + 1), player.mana, player.soul)
    };
    {
        let mut world = game.world.borrow_mut();
        let druid = world.creature_mut(game.player).unwrap();
        let druid = druid.player_mut().unwrap();
        (druid.vocation, druid.mana, druid.soul) = (2, 100, 10);
    }
    // What does not exist cannot be made: nothing is spent.
    game.events();
    let _ = game.engine.say(game.player, "adori none", 10_000);
    let took = |event: &_| matches!(event, kinetix_game::GameEvent::LoadChanged { .. });
    assert!(game.events().iter().any(took), "it was not cast");
    assert_eq!(state(), (2, 0, 100, 10));
    let _ = game.engine.say(game.player, "adori ring", 20_000);
    assert_eq!(state(), (1, 1, 80, 8));
    game.run("assert(world.players()[1]:take(3_031))");
    let _ = game.engine.say(game.player, "adori ring", 30_000);
    assert_eq!(state(), (0, 1, 80, 8));
    common::forgive_scripts();
}

#[test]
fn a_spell_of_this_server_replaces_that_of_canary() {
    let old = "local spell = Spell('instant')
        spell:name('Spark') spell:id(900) spell:words('exori test') spell:vocation('druid;true')
        function spell.onCastSpell(player) player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'old') return true end
        spell:register()";
    let new = "spell('Spark', { id = 900, words = 'exori test', group = 'healing', vocations = { 'druid' },
        level = 8, mana = 20, cooldown = 1, aim = 'self',
        heal = function(caster)
            caster.player:message(caster.level .. ' ' .. caster.magic)
            return 30, 30
        end })";
    for (index, script, told) in [(0, "", "old"), (1, new, "20 0")] {
        let mut folders = canary(&format!("spell_both_{index}"), old);
        folders.own = folder(
            &format!("spell_ours_{index}"),
            &[("scripts/test.lua", script)],
        );
        let game = game();
        {
            let mut world = game.world.borrow_mut();
            let druid = world
                .creature_mut(game.player)
                .unwrap()
                .player_mut()
                .unwrap();
            druid.vocation = 2;
            druid.mana = 100;
            world.set_health(game.player, 50);
        }
        game.load(&folders);
        assert!(game.engine.say(game.player, "exori test", game.now));
        assert_eq!(game.told()[0], told);
        if index == 1 {
            let world = game.world.borrow();
            let druid = world.creature(game.player).unwrap();
            assert!(druid.health() >= 80, "{}", druid.health());
            assert_eq!(druid.player().unwrap().mana, 80);
        }
    }
}

/// As when the server opens: many come at once, and what is done about one
/// must not be done from inside what is done about the one before.
#[test]
fn a_crowd_that_comes_at_once_is_answered_one_by_one() {
    let game = game();
    // Regions come with the old scripts.
    let mut folders = canary("old_crowd", "");
    folders.own = own(
        "crowd",
        "local seen, inside, deepest = 0, 0, 0
        world.region({ areas = { { 100, 100, 107, 107, 7 } } }):on_enter(function(creature)
            inside = inside + 1
            deepest = math.max(deepest, inside)
            creature:set_health(50)
            seen, inside = seen + 1, inside - 1
        end)
        on.step_in{ position = world.position(103, 104, 7), run = function(step)
            step.creature:message(seen .. ' seen, ' .. deepest .. ' deep')
        end }",
    )
    .own;
    let report = game.load(&folders);
    assert!(report.broken.is_empty(), "{:?}", report.broken);
    for number in 0..200 {
        let guest = Creature::new(format!("Guest {number}"), at(3, 3), 100);
        game.world.borrow_mut().add_creature(guest);
    }
    game.engine.settle(game.now);
    game.told();
    game.place(at(3, 4));
    let told = game.told();
    assert!(
        told.iter()
            .any(|it| it.contains("20") && it.ends_with("seen, 1 deep")),
        "{told:?}"
    );
}

#[test]
fn keyword_node_exposes_the_parameters_of_its_parent() {
    let game = game();
    game.load(&canary(
        "keyword_node_parameters",
        r#"
        local parent = KeywordNode:new({ "thais" }, nil, { destination = "Thais" })
        local child = KeywordNode:new({ "yes" }, nil, {})
        parent:addChildKeywordNode(child)
        assert(child:getParent():getParameters().destination == "Thais")
        "#,
    ));
}

#[test]
fn staff_skill_raise_grants_whole_levels_without_training_rates() {
    let game = game();
    game.load(&canary("staff_skill_raise", ""));
    {
        let mut world = game.world.borrow_mut();
        world.set_vocation(game.player, 2);
        world.set_skill(game.player, 7, 10, 1);
        world.set_skill(game.player, 2, 20, 3);
        world.rates.magic = 3.0;
        world.rates.skill = 0.25;
    }
    game.run("assert(world.players()[1]:raise('magic', 2) == 2)");
    game.run("assert(world.players()[1]:raise('sword', 3) == 3)");
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!((player.magic.level, player.magic.tries), (12, 0));
    assert_eq!((player.skills[2].level, player.skills[2].tries), (23, 0));
}

#[test]
fn staff_skill_raise_stops_at_numeric_and_training_limits() {
    let game = game();
    game.load(&canary("staff_skill_limits", ""));
    {
        let mut world = game.world.borrow_mut();
        world.set_vocation(game.player, 2);
        world.set_skill(game.player, 7, 10, 0);
        world.limit_magic(game.player, Some(12));
        world.set_skill(game.player, 2, u16::MAX, 42);
    }
    game.run("assert(world.players()[1]:raise('magic', 5) == 2)");
    game.run("assert(world.players()[1]:raise('magic', 1) == 0)");
    game.run("assert(world.players()[1]:raise('sword', 1) == 0)");
    {
        let mut world = game.world.borrow_mut();
        world.limit_magic(game.player, None);
        world.set_skill(game.player, 7, 389, u64::MAX);
    }
    game.run("assert(world.players()[1]:raise('magic', 1) == 0)");
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!((player.magic.level, player.magic.tries), (389, u64::MAX));
    assert_eq!(
        (player.skills[2].level, player.skills[2].tries),
        (u16::MAX, 42)
    );
}

#[test]
fn staff_level_raise_keeps_exact_experience() {
    let game = game();
    game.load(&canary("staff_character_levels", ""));
    let before = 100_000;
    let experience = kinetix_game::experience_for_level(before);
    game.world
        .borrow_mut()
        .add_experience(game.player, experience);
    game.run("assert(world.players()[1]:raise('level', 2) == 2)");
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature(game.player).unwrap().player().unwrap();
        assert_eq!(player.level, before + 2);
        assert_eq!(
            player.experience,
            kinetix_game::experience_for_level(before + 2)
        );
        let highest = kinetix_game::level_for_experience(u64::MAX - 1);
        let player = world
            .creature_mut(game.player)
            .unwrap()
            .player_mut()
            .unwrap();
        player.level = highest - 1;
        player.experience = kinetix_game::experience_for_level(highest - 1);
    }
    game.run("assert(world.players()[1]:raise('level', 3) == 1)");
    game.run("assert(world.players()[1]:raise('level', 1) == 0)");
    let world = game.world.borrow();
    let player = world.creature(game.player).unwrap().player().unwrap();
    assert_eq!(
        player.experience,
        kinetix_game::experience_for_level(player.level)
    );
}

#[test]
fn addskill_reports_the_actual_gain_and_refuses_a_zero_gain() {
    let game = game();
    let script =
        fs::read_to_string(common::own_scripts().join("scripts/staff/characters.lua")).unwrap();
    let mut folders = canary("staff_skill_command", "");
    folders.own = own("staff_skill_command_own", &script).own;
    game.load(&folders);
    {
        let mut world = game.world.borrow_mut();
        world
            .creature_mut(game.player)
            .unwrap()
            .player_mut()
            .unwrap()
            .rank = 6;
        world.set_vocation(game.player, 2);
        world.set_skill(game.player, 7, 10, 0);
        world.limit_magic(game.player, Some(12));
    }
    game.told();
    assert!(
        game.engine
            .say(game.player, "/addskill Tester, magic, 5", game.now)
    );
    let told = game.told();
    assert!(
        told.iter().any(|text| text == "Tester gained 2 of magic."),
        "{told:?}"
    );
    assert!(
        game.engine
            .say(game.player, "/addskill Tester, magic, 1", game.now)
    );
    let told = game.told();
    assert!(
        told.iter()
            .any(|text| text.contains("Tester gained no magic levels")),
        "{told:?}"
    );
}
