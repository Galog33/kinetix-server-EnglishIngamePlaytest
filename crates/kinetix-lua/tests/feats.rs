// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The achievements that follow `systems/achievements/rules.toml`.
#![allow(clippy::unwrap_used)]

mod common;

use std::fs;

use common::Game;
use kinetix_core::Position;
use kinetix_data::{items::ItemTypes, map::BaseMap};
use kinetix_game::World;
use kinetix_lua::Folders;

fn start() -> Game {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let mut world = World::new(BaseMap::default(), types);
    let outfits = fs::read_to_string(content.join("items/outfits.toml")).unwrap();
    world.wardrobe.read(&outfits).unwrap();
    let game = Game::new(world, Position::new(32_369, 32_241, 7));
    game.load(&Folders {
        own: common::own_scripts(),
        ported: Some(content),
    });
    let me = game.player;
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(me).unwrap().player_mut().unwrap();
        // Most outfits are only for those with premium.
        player.premium_until = u32::MAX;
        world.equip(me, Vec::new());
    }
    assert!(game.engine.login(me, game.now));
    game
}

fn check(game: &Game, source: &str) {
    let source = format!("local me = Player('Tester')\n{source}");
    game.engine.run_old("test", &source).unwrap();
    game.engine.settle(game.now);
}

#[test]
#[ignore = "needs the content"]
fn an_outfit_with_its_addons_earns_one() {
    let game = start();
    check(&game, "me:addOutfitAddon(152, 1) me:addOutfitAddon(156, 1)");
    check(&game, "assert(not me:hasAchievement('Swift Death'))");
    check(&game, "me:addOutfitAddon(152, 2) me:addOutfitAddon(156, 2)");
    check(&game, "assert(me:hasAchievement('Swift Death'))");
}

#[test]
#[ignore = "needs the content"]
fn a_count_earns_one_at_its_end_and_only_once() {
    let game = start();
    check(
        &game,
        "local info = Game.getAchievementInfoByName('Bluebarian')
        for _ = 1, 4 do me:addAchievementProgress(info.id, 5) end
        assert(not me:hasAchievement(info.id))
        me:addAchievementProgress(info.id, 5)
        assert(me:hasAchievement(info.id))
        local other = Game.getAchievementInfoByName('Swift Death')
        for _ = 1, 9 do me:addAchievementPart(other.id, 'same', 2) end
        assert(not me:hasAchievement(other.id))
        me:addAchievementPart(other.id, 'another', 2)
        assert(me:hasAchievement(other.id))",
    );
}

#[test]
#[ignore = "needs the content"]
fn every_mission_of_the_quest_log_has_its_words() {
    let game = start();
    // Every number of the quests at its first step, and then further.
    game.engine
        .run_old(
            "test",
            "local me = Player('Tester')
            local function begin(numbers)
                for _, it in pairs(numbers) do
                    if type(it) == 'table' then begin(it) else me:setStorageValue(it, 1) end
                end
            end
            begin(Storage)",
        )
        .unwrap();
    game.engine.settle(game.now);
    let started: Vec<u16> = {
        let world = game.world.borrow();
        let log = world.quest_log(game.player);
        log.into_iter().map(|(number, ..)| number).collect()
    };
    assert!(started.len() >= 50, "only {} quests", started.len());
    let mut without = Vec::new();
    for quest in started {
        let missions = game.world.borrow().quest_line(game.player, quest);
        for it in missions {
            let text = game.world.borrow().mission_text(game.player, it.at);
            if text.is_empty() {
                without.push(it.name);
            }
        }
    }
    assert!(without.is_empty(), "{without:?}");
}
