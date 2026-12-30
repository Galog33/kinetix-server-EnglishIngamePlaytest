// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What scripts of Canary kept in its database, now with the values of the
//! world. Needs the folder of Canary, as `datapack.rs` does.
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{fs, fs::File};

use common::Game;
use kinetix_core::Position;
use kinetix_data::{items::ItemTypes, map::BaseMap};
use kinetix_game::{Creature, CreatureId, CreatureKind, GameEvent, Player, World};
use kinetix_lua::{Folders, Report};

const FIRST: Position = Position::new(34_330, 32_360, 10);
const SECOND: Position = Position::new(34_329, 32_360, 10);

fn start() -> (Game, Report) {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let rooms = content.join("world/custom/make-believe.otbm");
    let map = BaseMap::load(File::open(rooms).unwrap(), &types).unwrap();
    let mut world = World::new(map, types);
    world.number_items_from(1_000);
    let mut game = Game::new(world, FIRST);
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    let report = game.engine.load(&folders).unwrap();
    game.engine.startup(game.now);
    let player = game.player;
    enter(&mut game, player);
    (game, report)
}

fn enter(game: &mut Game, id: CreatureId) {
    game.world.borrow_mut().equip(id, Vec::new());
    assert!(game.engine.login(id, game.now));
    game.wait(3_000);
}

/// Someone else, called Friend, whose character is number 8.
fn friend(game: &mut Game) -> CreatureId {
    let mut player = Player::default();
    player.character = 8;
    player.rank = 1;
    player.level = 300;
    let mut creature = Creature::new("Friend", SECOND, 100);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = game.world.borrow_mut().add_creature(creature);
    enter(game, id);
    id
}

/// Runs a script that has `me` and `friend`, and checks what it asserts.
fn check(game: &Game, source: &str) {
    let source = format!("local me, friend = Player('Tester'), Player('Friend')\n{source}");
    game.engine.run_old("test", &source).unwrap();
    game.engine.settle(game.now);
}

#[test]
#[ignore = "needs the content and the map"]
fn what_read_the_database_is_ready() {
    let (_, report) = start();
    for file in [
        "npc/inigo.lua",
        "npc/lynda.lua",
        "title_rules.lua",
        "tibia_anniversary.lua",
    ] {
        let waiting: Vec<_> = report
            .waiting
            .iter()
            .filter(|it| it.replace('\\', "/").contains(file))
            .collect();
        assert!(waiting.is_empty(), "{waiting:?}");
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn weddings_and_accounts_are_remembered() {
    let (mut game, _) = start();
    let other = friend(&mut game);
    check(
        &game,
        "assert(getPlayerMarriageStatus(7) == 0 and getPlayerSpouse(7) == -1)
        assert(getPlayerGUIDByName('Nobody Here') == 0)
        local candidate = getPlayerGUIDByName('friend')
        assert(candidate == 8)
        for one, two in pairs({ [7] = 8, [8] = 7 }) do
            setPlayerMarriageStatus(one, MARRIED_STATUS)
            setPlayerSpouse(one, two)
        end
        assert(not me:getAccountStorage(Storage.Dawnport.Mainland, true))
        me:setStorageValue(Storage.Dawnport.Mainland, 1)
        assert(me:getAccountStorage(Storage.Dawnport.Mainland, true) == 1)",
    );
    game.world.borrow_mut().remove_creature(other);
    check(
        &game,
        "assert(friend == nil)
        assert(getPlayerSpouse(7) == 8 and getPlayerNameById(8) == 'Friend')
        assert(getPlayerGUIDByName('Friend') == 8)
        setPlayerMarriageStatus(8, 0)
        setPlayerSpouse(8, -1)
        assert(getPlayerSpouse(8) == -1 and getPlayerNameById(8) == 'someone')",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn the_memorial_shows_who_has_each_part() {
    let (mut game, _) = start();
    game.events();
    check(
        &game,
        "me:setStorageValue(Storage.Quest.U12_15.GoldenOutfits, 2)
        local item = Game.createItem(31518, 1, me:getPosition())
        assert(item)",
    );
    game.use_at(FIRST, 31_518, kinetix_game::UseOn::Itself { window: 1 });
    let sent = game.events().into_iter().find_map(|event| match event {
        GameEvent::Sent { message, .. } if message[0] == 0xB0 => Some(message),
        _ => None,
    });
    let sent = sent.unwrap();
    // Three prices, then no armor, one helmet, no boots.
    let mut golden = vec![0, 0, 1, 0, 6, 0];
    golden.extend(b"Tester");
    golden.extend([0, 0]);
    assert_eq!(sent[13..13 + golden.len()], golden);
    assert_eq!(sent.len(), 13 + golden.len() + 12 + 6);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_concoction_works_and_wears_off() {
    let (mut game, _) = start();
    let other = friend(&mut game);
    // One against fire, one that amplifies it and one for the bestiary.
    for item in [36_729, 36_736, 36_728] {
        check(
            &game,
            &format!("assert(Game.createItem({item}, 1, me:getPosition()))"),
        );
        game.use_at(FIRST, item, kinetix_game::UseOn::Itself { window: 1 });
    }
    let active = |game: &Game| {
        let mut items = game.world.borrow().concoctions(game.player);
        items.sort_unstable();
        items
    };
    assert_eq!(
        active(&game).iter().map(|it| it.0).collect::<Vec<_>>(),
        [36_728, 36_729, 36_736]
    );
    // What each one loses to fifty of fire, from nobody and from the other.
    let strike_once = |game: &Game| {
        check(
            game,
            "me:addHealth(me:getMaxHealth())
            friend:addHealth(friend:getMaxHealth())
            doTargetCombatHealth(0, me, COMBAT_FIREDAMAGE, -50, -50, CONST_ME_NONE)
            doTargetCombatHealth(me, friend, COMBAT_FIREDAMAGE, -50, -50, CONST_ME_NONE)",
        );
        let world = game.world.borrow();
        [game.player, other].map(|id| {
            let creature = world.creature(id).unwrap();
            creature.max_health() - creature.health()
        })
    };
    // The least of some, as any of them may be a critical hit.
    let strike = |game: &Game| {
        let hits = [(); 4].map(|()| strike_once(game));
        [0, 1].map(|who| hits.iter().map(|hit| hit[who]).min().unwrap())
    };
    // Half between players, whom an amplification does not reach, and eight in a
    // hundred less.
    assert_eq!(strike(&game), [46, 25]);
    // The same again only after a day.
    check(&game, "assert(Game.createItem(36729, 1, me:getPosition()))");
    game.events();
    game.use_at(FIRST, 36_729, kinetix_game::UseOn::Itself { window: 1 });
    let told = game.told();
    let wait = "You must wait 24 hours before using fire resilience again.";
    assert!(told.iter().any(|it| it == wait), "{told:?}");
    game.live(1_800_000);
    let half = active(&game);
    assert!(
        half.iter().all(|it| (1_700..1_800).contains(&it.1)),
        "{half:?}"
    );
    game.live(1_800_000);
    assert!(active(&game).is_empty());
    assert_eq!(strike(&game), [50, 25]);
}

#[test]
#[ignore = "needs the content and the map"]
fn charms_cost_and_work_as_the_list_says() {
    let (game, _) = start();
    // The list is that of the official game, as the engine has it by itself.
    let (known, usual) = (
        &game.world.borrow().charm_rules,
        kinetix_game::CharmRules::default(),
    );
    for charm in kinetix_game::Charm::ALL {
        assert_eq!(known.of(charm), usual.of(charm), "{}", charm.name());
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn wealth_duplex_brings_the_loot_of_a_monster_twice() {
    let (mut game, _) = start();
    check(&game, "assert(Game.createItem(36727, 1, me:getPosition()))");
    game.use_at(FIRST, 36_727, kinetix_game::UseOn::Itself { window: 1 });
    game.events();
    check(
        &game,
        "me:setStamina(2400)
        local dragon = Game.createMonster('Dragon', me:getPosition(), true, true)
        doTargetCombatHealth(me, dragon, COMBAT_HOLYDAMAGE, -90000, -90000, CONST_ME_NONE)",
    );
    game.live(100);
    let told = game.told();
    let extra = "active wealth duplex";
    assert!(told.iter().any(|it| it.contains(extra)), "{told:?}");
}

#[test]
#[ignore = "needs the content and the map"]
fn what_the_world_did_teaches_more_while_it_lasts() {
    let (game, _) = start();
    let rate = |game: &Game| game.world.borrow().experience_rates(game.player).0;
    assert_eq!(rate(&game), 100);
    let own = |source: &str| game.engine.run("records", source).unwrap();
    own("world.give_experience('a party', { percent = 115 })");
    assert_eq!(rate(&game), 115);
    // The same party counts once, and some only teach players with premium, or
    // are only about some monsters.
    own("world.give_experience('a party', { percent = 120 })");
    assert_eq!(rate(&game), 120);
    own("world.give_experience('a dragon', { percent = 200, monsters = { 'Dragon' } })");
    assert_eq!(rate(&game), 120);
    let premium = |until: u32| {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        player.player_mut().unwrap().premium_until = until;
    };
    premium(0);
    own("world.give_experience('a cake', { percent = 150, premium = true })");
    assert_eq!(rate(&game), 120);
    premium(u32::MAX);
    assert_eq!(rate(&game), 170);
    own("assert(world.end_experience('a cake') and world.end_experience('a party'))
        assert(not world.end_experience('a party'))
        assert(not pcall(world.give_experience, 'half', { percent = 1.5 }))
        assert(not pcall(world.give_experience, 'nobody', { percent = 150, monsters = { 'Nobody' } }))");
    assert_eq!(rate(&game), 100);
}

#[test]
#[ignore = "needs the content and the map"]
fn scripts_ask_for_the_events_of_the_year() {
    let (game, _) = start();
    let year =
        std::fs::read_to_string(common::content().join("systems/events/events.toml")).unwrap();
    game.world.borrow_mut().festivals = kinetix_data::festivals::read(&year).unwrap().into();
    let at = |day: &str| {
        let day = kinetix_core::Day::read(day).unwrap();
        let mut world = game.world.borrow_mut();
        let now = world.now() / 1_000;
        world.set_epoch(day.at(12, 0, 0).unix() - now);
        world.renew_festivals();
        world.experience_rates(game.player).0
    };
    assert_eq!(at("2026-12-24"), 200);
    check(
        &game,
        "assert(Game.hasEvent('Christmas') and Game.hasEvent('Double XP and Skill'))
        assert(not Game.hasEvent('Halloween'))
        assert(Game.getEventBonus('skill') == 200 and Game.getEventBonus('loot') == 100)
        assert(not pcall(Game.getEventBonus, 'lot'))",
    );
    let own = |source: &str| game.engine.run("records", source).unwrap();
    own("world.give_experience('a party', { percent = 115 })");
    // It counts on top of the event, and only for as long as it lasts.
    assert_eq!(at("2026-12-24"), 215);
    assert_eq!(at("2026-12-29"), 115);
    own("world.end_experience('a party')");
    assert_eq!(at("2026-12-29"), 100);
    at("2027-01-09");
    check(&game, "assert(Game.getBossCooldownTime(100) == 50)");
    at("2027-01-30");
    check(
        &game,
        "assert(Game.getBossCooldownTime(100) == 100 and Game.getEventBonus('fast_exercise'))",
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn what_only_some_classes_had_is_in_all_of_them() {
    let (game, _) = start();
    check(
        &game,
        "assert(CreatureIconQuests_YellowShield == 7 and CreatureIconModifications_Fiendish == 5)
        me:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.NeedsBeer, 1)
        assert(me:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.NeedsBeer) == 1)
        assert(MonsterType('Izcandar the Banished'):bossRace() == 'Nemesis')
        assert(MonsterType('Rat'):bossRace() == nil)
        assert(me:getGroup():getMaxDepotItems() == 0)
        assert(not me:hasFlag(PlayerFlag_CanSummonAll) and not me:hasGroupFlag(CannotBeAttacked))
        assert(Group(6):hasFlag(PlayerFlag_CanSummonAll) and Group(4):hasFlag(PlayerFlag_NotGenerateLoot))
        assert(not Group(5):hasFlag(PlayerFlag_NotGenerateLoot) and Group(4):hasFlag(CannotBeAttacked))
        assert(me:sendSingleSoundEffect(1) and me:sendDoubleSoundEffect(1, 2))
        local near = me:getPosition()
        local beast = Game.createMonster('Rat', near, true, true)
        local before = beast:getDefense()
        beast:addDefense(4)
        assert(beast:getDefense() == before + 4)
        beast:remove()
        local apple = me:addItem(3585, 2)
        assert(apple:getPluralName() == ItemType(3585):getPluralName())",
    );
}
