// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Items to use and objects of the map, by the scripts the server runs, on a
//! small field with the real types:
//!
//! `cargo test --release -p kinetix-lua --test belongings -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{
    collections::BTreeSet,
    fs, io,
    sync::{Mutex, Once},
};

use common::Game;
use kinetix_core::{ItemPlace, Position, Spot, StoredItem, Tenant};
use kinetix_data::{
    houses::HousePlan,
    items::ItemTypes,
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{HouseList, UseOn, World};
use kinetix_lua::Folders;

const ITSELF: UseOn = UseOn::Itself { window: 0 };
const GRASS: u16 = 106;
const HOUSE: u32 = 5;
const BACKPACK: u16 = 2854;
const GOLD: u16 = 3031;
const PLATINUM: u16 = 3035;
const CRYSTAL: u16 = 3043;

fn at(x: u16, y: u16) -> Position {
    Position::new(1_000 + x, 1_000 + y, 7)
}

/// Grass from 0 to 11 each way; from x = 8 on it is a house. The player stands
/// at (2, 2), with a backpack, premium and level 300.
fn start() -> Game {
    listen();
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let tiles: Vec<_> = (0..144)
        .map(|n| (n % 12, n / 12))
        .map(|(x, y)| RawTile {
            position: at(x, y),
            house_id: if x >= 8 { HOUSE } else { 0 },
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    world.load_houses(vec![HousePlan {
        id: HOUSE,
        name: "Small Hut".into(),
        entry: at(7, 5),
        ..HousePlan::default()
    }]);
    let owner = Tenant {
        character: 99,
        account: 99,
        name: "Owner".into(),
    };
    world.set_house_owner(HOUSE, Some(owner));
    for list in ["outfits", "mounts", "familiars"] {
        let text = String::from_utf8(read(&format!("items/{list}.toml"))).unwrap();
        world.wardrobe.read(&text).unwrap();
    }
    let mut game = Game::new(world, at(2, 2));
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap().player_mut();
        let player = player.unwrap();
        player.premium_until = u32::MAX;
        player.level = 300;
        player.capacity = 100_000_000;
    }
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    let report = game.engine.load(&folders).unwrap();
    assert_eq!(report.broken, Vec::<String>::new());
    game.engine.startup(game.now);
    let player = game.player;
    game.world.borrow_mut().equip(player, Vec::new());
    assert!(game.engine.login(player, game.now));
    game.live(3_000);
    give(&game, &[(BACKPACK, 1)]);
    game.events();
    game
}

/// Runs a script with the player as `me`.
fn act(game: &Game, source: &str) {
    game.run(&format!("local me = world.players()[1]\n{source}"));
    game.engine.settle(game.now);
}

fn give(game: &Game, items: &[(u16, u16)]) {
    for (type_id, count) in items {
        act(game, &format!("assert(me:give({type_id}, {count}))"));
    }
}

/// Uses what lies under the player, laying it down first if it is not there.
fn using(game: &mut Game, type_id: u16) -> Vec<String> {
    using_on(game, type_id, ITSELF)
}

fn using_on(game: &mut Game, type_id: u16, on: UseOn) -> Vec<String> {
    let here = game.position();
    if !game.types_at(here).contains(&type_id) {
        game.lay(type_id, 1, here);
    }
    game.events();
    // Some are not themselves for long.
    if game.types_at(here).contains(&type_id) {
        game.use_at(here, type_id, on);
    }
    game.told()
}

/// Uses an item of the ground on another, laying both down first.
fn mixing(game: &mut Game, type_id: u16, with: u16) -> Vec<String> {
    let there = at(3, 2);
    game.lay(with, 1, there);
    let on = UseOn::Thing {
        spot: Spot::Tile(there),
        stack: game.index_of(there, with),
        type_id: with,
    };
    using_on(game, type_id, on)
}

fn clear(game: &Game) {
    act(
        game,
        "for x = 1000, 1011 do for y = 1000, 1011 do
            for _, item in ipairs(world.tile(world.position(x, y, 7)):items()) do
                if item:type() ~= 106 then item:remove() end
            end
        end end",
    );
}

fn total(game: &Game, types: &[u16]) -> Vec<u32> {
    types.iter().map(|&type_id| game.carried(type_id)).collect()
}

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

/// What goes wrong in a script is only written in the log.
fn listen() {
    static ONCE: Once = Once::new();
    ONCE.call_once(|| {
        tracing_subscriber::fmt()
            .with_ansi(false)
            .with_writer(|| Log)
            .init();
    });
}

/// Every number written in the scripts that is a type of item.
fn types_of_scripts(game: &Game) -> BTreeSet<u16> {
    let mut numbers = BTreeSet::new();
    for folder in ["items", "objects"] {
        let folder = common::own_scripts().join("scripts").join(folder);
        for file in fs::read_dir(folder).unwrap() {
            let path = file.unwrap().path();
            if path.extension().is_none_or(|kind| kind != "lua") {
                continue;
            }
            let source = fs::read_to_string(path).unwrap();
            let words = source.split(|letter: char| !letter.is_ascii_alphanumeric());
            numbers.extend(words.filter_map(|word| word.parse::<u16>().ok()));
        }
    }
    let world = game.world.borrow();
    numbers.retain(|&number| number >= 100 && world.item_types().get(number).is_some());
    numbers
}

#[test]
#[ignore = "needs the content of the server"]
fn nothing_fails_whatever_is_used_on_whatever() {
    let mut game = start();
    let types = types_of_scripts(&game);
    assert!(types.len() > 1_000, "only {} types", types.len());
    LOG.lock().unwrap().clear();
    for draw in [1, 40, 1_000_000] {
        game.draw(draw);
        let monster = game
            .world
            .borrow_mut()
            .create_monster("orc", at(2, 3), None, true)
            .unwrap();
        for &type_id in &types {
            for on in [
                ITSELF,
                UseOn::Creature(game.player),
                UseOn::Creature(monster),
            ] {
                if game.world.borrow().creature(monster).is_none() && on == UseOn::Creature(monster)
                {
                    continue;
                }
                game.place(at(2, 2));
                using_on(&mut game, type_id, on);
            }
            mixing(&mut game, type_id, 3614);
            clear(&game);
        }
        game.live(5_000);
        act(
            &game,
            "for _, it in ipairs(world.around(me:position(), 5)) do if not it:is_player() then it:vanish() end end",
        );
    }
    let log = String::from_utf8(LOG.lock().unwrap().clone()).unwrap();
    // Scripts of quests, which also answer to some of these, are not tried here.
    let ours = |line: &&str| line.contains("ERROR") && line.contains(" scripts/");
    let wrong: Vec<_> = log.lines().filter(ours).take(15).collect();
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}

#[test]
#[ignore = "needs the content of the server"]
fn coins_change_and_nothing_is_lost() {
    let mut game = start();
    let here = game.position();
    game.lay(GOLD, 100, here);
    using(&mut game, GOLD);
    assert_eq!(total(&game, &[GOLD, PLATINUM, CRYSTAL]), [0, 1, 0]);
    // A single one goes down.
    game.lay(CRYSTAL, 1, here);
    using(&mut game, CRYSTAL);
    assert_eq!(total(&game, &[GOLD, PLATINUM, CRYSTAL]), [0, 101, 0]);
    // Gold that is no pile stays as it is.
    game.lay(GOLD, 99, here);
    using(&mut game, GOLD);
    assert_eq!(game.types_at(here), [GRASS, GOLD]);
    assert_eq!(total(&game, &[GOLD, PLATINUM]), [0, 101]);
}

#[test]
#[ignore = "needs the content of the server"]
fn the_last_charge_breaks_the_gold_converter() {
    const CONVERTER: u16 = 23_722;
    let mut game = start();
    let here = game.position();
    game.lay(CONVERTER, 2, here);
    for left in [1, 0] {
        clear_beside(&game);
        game.lay(GOLD, 100, at(3, 2));
        let on = UseOn::Thing {
            spot: Spot::Tile(at(3, 2)),
            stack: 1,
            type_id: GOLD,
        };
        game.use_at(here, CONVERTER, on);
        assert_eq!(game.carried(PLATINUM), 2 - left);
        assert_eq!(game.types_at(here).contains(&CONVERTER), left > 0);
    }
}

/// Where in the backpack a type is.
fn in_bag(game: &Game, type_id: u16) -> Spot {
    game.events();
    act(
        game,
        &format!(
            "for index, item in ipairs(me:worn(3):contents()) do
                if item:type() == {type_id} then return me:message(tostring(index - 1)) end
            end"
        ),
    );
    let index = game.told()[0].parse().unwrap();
    Spot::Window { window: 0, index }
}

fn clear_beside(game: &Game) {
    act(
        game,
        "for _, item in ipairs(world.tile(world.position(1003, 1002, 7)):items()) do if item:type() ~= 106 then item:remove() end end",
    );
}

#[test]
#[ignore = "needs the content of the server"]
fn the_magic_converter_works_while_it_is_carried() {
    const OFF: u16 = 28_525;
    const ON: u16 = 28_526;
    let mut game = start();
    give(&game, &[(GOLD, 100), (GOLD, 100), (GOLD, 50), (OFF, 1)]);
    let bag = UseOn::Itself { window: 0 };
    game.use_from(Spot::Body(3), 0, BACKPACK, bag);
    game.live(2_000);
    let place = in_bag(&game, OFF);
    game.now += 2_000;
    game.use_from(place, 0, OFF, ITSELF);
    game.live(100);
    assert_eq!(total(&game, &[GOLD, PLATINUM]), [50, 2]);
    // What comes later goes up too.
    give(&game, &[(GOLD, 50), (PLATINUM, 97)]);
    game.live(1_100);
    game.live(1_100);
    assert_eq!(total(&game, &[GOLD, PLATINUM, CRYSTAL]), [0, 0, 1]);
    act(
        &game,
        &format!("assert(me:find({ON}):count() == 496, me:find({ON}):count())"),
    );
    // Off, it leaves the coins alone.
    let place = in_bag(&game, ON);
    game.now += 2_000;
    game.use_from(place, 0, ON, ITSELF);
    give(&game, &[(GOLD, 100)]);
    game.live(3_000);
    assert_eq!(total(&game, &[GOLD, PLATINUM]), [100, 0]);
}

#[test]
#[ignore = "needs the content of the server"]
fn a_cask_fills_as_many_flasks_as_it_has_charges() {
    const CASK: u16 = 25_879;
    const POTION: u16 = 266;
    let mut game = start();
    assert_eq!(
        using(&mut game, CASK),
        ["You need flasks to carry all that."]
    );
    clear(&game);
    let here = game.position();
    game.lay(CASK, 5, here);
    give(&game, &[(283, 2), (284, 1)]);
    assert_eq!(using(&mut game, CASK), ["Charges remaining: 2"]);
    assert_eq!(total(&game, &[283, 284, POTION]), [0, 0, 0]);
    // The potions are in the inbox of the store, in one pile, and stay there.
    act(&game, "assert(me:find(266):count() == 3)");
    give(&game, &[(285, 10)]);
    assert_eq!(using(&mut game, CASK), ["Charges remaining: 0"]);
    assert_eq!(total(&game, &[285, POTION]), [8, 0]);
    act(&game, "assert(me:find(266):count() == 5)");
    assert_eq!(game.types_at(here), [GRASS]);
}

#[test]
#[ignore = "needs the content of the server"]
fn dishes_do_what_they_say_and_share_a_wait() {
    const POT: u16 = 11_586;
    const CAKE: u16 = 9_087;
    const MANGONAISE: u16 = 11_588;
    let mut game = start();
    let here = game.position();
    for left in [3, 2, 1, 0] {
        let told = using(&mut game, POT);
        assert_eq!(told[0].contains("last gulp"), left == 0, "{told:?}");
        assert_eq!(game.types_at(here).contains(&POT), left > 0);
        assert_eq!(
            using(&mut game, CAKE),
            ["You need to wait before using it again."]
        );
        act(
            &game,
            "me:set_data('exhaustion.special-foods-cooldown', nil)",
        );
        act(
            &game,
            "for _, item in ipairs(world.tile(me:position()):items()) do if item:type() == 9087 then item:remove() end end",
        );
    }
    // With no ring there is nothing to copy.
    assert!(using(&mut game, MANGONAISE)[0].contains("wearing a time-based ring"));
    assert!(game.types_at(here).contains(&MANGONAISE));
    let ring = StoredItem {
        id: 77,
        place: ItemPlace::Body(9),
        type_id: 3_089,
        count: 1,
        attributes: None,
    };
    let player = game.player;
    game.world.borrow_mut().equip(player, vec![ring]);
    assert_eq!(using(&mut game, MANGONAISE), ["Your life ring multiplied!"]);
    assert_eq!(game.carried(3052), 10);
    assert_eq!(game.types_at(here), [GRASS]);
}

#[test]
#[ignore = "needs the content of the server"]
fn bags_give_once_and_what_they_say() {
    const RED: u16 = 6_571;
    const SUSPICIOUS: u16 = 8_853;
    const BUNDLE: u16 = 6_506;
    let mut game = start();
    let here = game.position();
    game.draw(1);
    using(&mut game, RED);
    assert_eq!(game.carried(6_576), 1);
    game.draw(1_000_000);
    using(&mut game, RED);
    assert_eq!(game.carried(5_791), 1);
    // The first row of the suspicious one is only cream.
    game.draw(1);
    let before = things(&game);
    using(&mut game, SUSPICIOUS);
    assert_eq!(things(&game), before);
    using(&mut game, BUNDLE);
    assert_eq!(game.types_at(here), [GRASS]);
    assert_eq!(
        total(&game, &[6_569, 3_585, 3_586, 3_598, 3_599, 6_500, 6_501]),
        [15, 5, 10, 20, 10, 1, 1]
    );
    // Everything comes out of a box of balloons.
    using(&mut game, 39_706);
    let balloons: Vec<u16> = (39_671..=39_680).collect();
    assert_eq!(total(&game, &balloons), [1; 10]);
}

/// Makes the player one of those who may change the house.
fn invite(game: &Game) {
    let mut world = game.world.borrow_mut();
    world.write_house_list(HOUSE, HouseList::Subowners, "Tester");
}

/// How many piles it carries.
fn things(game: &Game) -> usize {
    let world = game.world.borrow();
    world.belongings(game.player).len()
}

#[test]
#[ignore = "needs the content of the server"]
fn mounts_and_outfits_are_given_once() {
    const HORSESHOE: u16 = 36_938;
    const PLAN: u16 = 27_655;
    const ADDON: u16 = 27_657;
    let mut game = start();
    let here = game.position();
    for _ in 0..4 {
        using(&mut game, HORSESHOE);
        assert_eq!(game.types_at(here), [GRASS]);
    }
    assert_eq!(
        using(&mut game, HORSESHOE),
        ["You already have this mount."]
    );
    assert!(game.types_at(here).contains(&HORSESHOE));
    clear(&game);
    assert_eq!(
        using(&mut game, ADDON),
        ["You need the outfit for this part."]
    );
    using(&mut game, PLAN);
    assert_eq!(
        using(&mut game, PLAN),
        ["You already own this outfit part."]
    );
    using(&mut game, ADDON);
    assert_eq!(game.types_at(here), [GRASS, PLAN]);
    act(
        &game,
        "assert(me:has_outfit('Makeshift Warrior', 1) and not me:has_outfit('Makeshift Warrior', 3))",
    );
}

#[test]
#[ignore = "needs the content of the server"]
fn every_candy_and_every_costume_works() {
    const CANDY: u16 = 11_587;
    let mut game = start();
    let here = game.position();
    let (mut good, mut bad) = (0, 0);
    for number in [
        1, 1_651, 3_301, 4_951, 6_601, 8_251, 9_901, 9_911, 9_926, 9_941, 9_956, 9_971, 9_986,
    ] {
        game.draw(number);
        let told = using(&mut game, CANDY).join(" ");
        good += usize::from(told.contains("feel different"));
        bad += usize::from(told.contains("OUCH"));
        assert_eq!(game.types_at(here), [GRASS], "{number}");
        act(
            &game,
            "me:set_data('exhaustion.special-foods-cooldown', nil)",
        );
    }
    assert_eq!((good, bad), (7, 6));
    for (bag, creatures) in [(653, 5), (654, 5), (655, 5), (24_949, 4)] {
        for number in 1..=creatures {
            game.draw(number);
            using(&mut game, bag);
            assert_eq!(game.types_at(here), [GRASS], "{bag}: {number}");
        }
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn the_music_box_tames_each_kind_once() {
    const MUSIC_BOX: u16 = 16_244;
    let mut game = start();
    let here = game.position();
    for name in [
        "Dragonling",
        "Draptor",
        "Enraged White Deer",
        "Ironblight",
        "Magma Crawler",
        "Midnight Panther",
        "Panda",
        "Wailing Widow",
        "Wild Horse",
    ] {
        for left in [0, 1] {
            let mut world = game.world.borrow_mut();
            let monster = world.create_monster(name, at(2, 3), None, true).unwrap();
            drop(world);
            using_on(&mut game, MUSIC_BOX, UseOn::Creature(monster));
            assert_eq!(
                game.world.borrow().creature(monster).is_some(),
                left > 0,
                "{name}"
            );
            assert_eq!(game.types_at(here).contains(&MUSIC_BOX), left > 0, "{name}");
            game.world.borrow_mut().remove_creature(monster);
        }
        clear(&game);
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn a_figurine_is_kept_by_who_has_the_familiar() {
    const SNOWBASH: u16 = 35_589;
    let mut game = start();
    let here = game.position();
    act(&game, "me:set_vocation(3)");
    assert_eq!(
        using(&mut game, SNOWBASH),
        ["Only knights can use this item."]
    );
    act(&game, "me:set_vocation(8)");
    assert_eq!(
        using(&mut game, SNOWBASH),
        ["You have summoned a Snowbash."]
    );
    assert_eq!(game.types_at(here), [GRASS]);
    assert_eq!(using(&mut game, SNOWBASH), Vec::<String>::new());
    assert_eq!(game.types_at(here), [GRASS, SNOWBASH]);
}

#[test]
#[ignore = "needs the content of the server"]
fn rust_and_muck_come_off_with_luck() {
    let mut game = start();
    let there = at(3, 2);
    game.draw(3_374);
    mixing(&mut game, 9_016, 8_894);
    assert_eq!(game.types_at(there), [GRASS, 3_358]);
    clear(&game);
    game.draw(1);
    mixing(&mut game, 9_016, 8_894);
    assert_eq!(game.types_at(there), [GRASS]);
    assert_eq!(game.types_at(game.position()), [GRASS]);
    // Five shards for one plug; the other plug of the pile stays.
    game.lay(16_102, 1, there);
    mixing(&mut game, 16_101, 16_102);
    assert_eq!(game.carried(16_120), 5);
    assert_eq!(game.types_at(there), [GRASS, 16_102]);
    assert_eq!(game.types_at(game.position()), [GRASS]);
}

#[test]
#[ignore = "needs the content of the server"]
fn windows_and_carpets_belong_to_the_house() {
    const CLOSED: u16 = 5_303;
    const OPEN: u16 = 6_448;
    const ROLLED: u16 = 22_737;
    const LAID: u16 = 22_736;
    const OTHER: u16 = 23_432;
    let mut game = start();
    let window = at(7, 2);
    game.lay(CLOSED, 1, window);
    game.place(at(6, 2));
    game.use_at(window, CLOSED, ITSELF);
    assert_eq!(game.told(), ["Sorry, not possible."]);
    invite(&game);
    game.place(at(8, 2));
    game.use_at(window, CLOSED, ITSELF);
    assert_eq!(game.types_at(window), [GRASS, OPEN]);
    game.use_at(window, OPEN, ITSELF);
    assert_eq!(game.types_at(window), [GRASS, CLOSED]);

    // Outside no carpet is laid.
    game.place(at(2, 2));
    assert_eq!(
        using(&mut game, ROLLED),
        ["You may use this only inside a house."]
    );
    let inside = at(9, 5);
    game.place(at(9, 6));
    game.lay(ROLLED, 3, inside);
    game.use_at(inside, ROLLED, ITSELF);
    assert_eq!(
        game.types_at(inside)
            .iter()
            .filter(|&&it| it == LAID)
            .count(),
        1
    );
    assert!(game.types_at(inside).contains(&ROLLED));
    // Two more fit over it, and no fourth one until one is rolled up.
    game.use_at(inside, ROLLED, ITSELF);
    game.use_at(inside, ROLLED, ITSELF);
    let laid = |game: &Game| {
        let types = game.types_at(inside);
        types.iter().filter(|&&it| it == LAID).count()
    };
    assert_eq!(laid(&game), 3);
    game.lay(OTHER, 1, inside);
    game.told();
    game.use_at(inside, OTHER, ITSELF);
    assert_eq!(game.told(), ["Sorry, not possible."]);
    assert!(game.types_at(inside).contains(&OTHER));
    game.use_at(inside, LAID, ITSELF);
    assert_eq!(laid(&game), 2);
    game.use_at(inside, OTHER, ITSELF);
    assert!(!game.types_at(inside).contains(&OTHER));
}

#[test]
#[ignore = "needs the content of the server"]
fn sensing_crown_becomes_a_tree_only_inside_a_house() {
    const CROWN: u16 = 50313;
    const TREE: u16 = 50314;
    let mut game = start();
    assert_eq!(
        using(&mut game, CROWN),
        ["You may use this only inside a house."]
    );
    assert!(game.types_at(game.position()).contains(&CROWN));
    invite(&game);
    game.place(at(9, 6));
    game.lay(CROWN, 1, at(9, 5));
    game.use_at(at(9, 5), CROWN, ITSELF);
    assert_eq!(game.types_at(at(9, 5)), [GRASS, TREE]);
    game.use_at(at(9, 5), TREE, ITSELF);
    assert_eq!(game.types_at(at(9, 5)), [GRASS, CROWN]);
}

#[test]
#[ignore = "needs the content of the server"]
fn a_kit_changes_a_whole_bed_or_none_of_it() {
    const KIT: u16 = 831;
    const HEAD: u16 = 2_487;
    const FOOT: u16 = 2_488;
    let mut game = start();
    invite(&game);
    let (head, foot) = (at(10, 2), at(10, 3));
    game.place(at(9, 2));
    game.lay(HEAD, 1, head);
    let on = UseOn::Thing {
        spot: Spot::Tile(head),
        stack: 1,
        type_id: HEAD,
    };
    assert_eq!(using_on(&mut game, KIT, on), ["Sorry, not possible."]);
    assert_eq!(game.types_at(head), [GRASS, HEAD]);
    game.lay(FOOT, 1, foot);
    using_on(&mut game, KIT, on);
    assert_eq!(game.types_at(head), [GRASS, 734]);
    assert_eq!(game.types_at(foot), [GRASS, 735]);
    assert_eq!(game.types_at(game.position()), [GRASS]);
}

#[test]
#[ignore = "needs the content of the server"]
fn toys_become_still_again() {
    let mut game = start();
    let here = game.position();
    for (still, moves) in [(9_144, 9_145), (5_791, 6_566), (22_120, 22_121)] {
        using(&mut game, still);
        assert_eq!(game.types_at(here), [GRASS, moves]);
        game.live(10_000);
        assert_eq!(game.types_at(here), [GRASS, still]);
        clear(&game);
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn what_makes_its_eater_wait_is_shown_with_its_item() {
    use kinetix_game::{BonusKind, GameEvent, WaitKind};
    const LEMON: u16 = 28_486;
    const DRAGON: u16 = 9_079;
    const FIRE: u16 = 36_729;
    const AID: u16 = 36_723;
    let (food, potion) = (BonusKind::Wait(WaitKind::Food), WaitKind::Potion);
    let mut game = start();
    let player = game.player;
    let list = |game: &Game| {
        let world = game.world.borrow();
        let known = world.bonuses(player).into_iter();
        // The clock of scripts may be some seconds ahead of the world.
        let known = known.map(|it| {
            (
                it.kind,
                it.item,
                (it.left + 5) / 10 * 10,
                it.whole / 10 * 10,
            )
        });
        known.collect::<Vec<_>>()
    };
    let clock = std::time::SystemTime::UNIX_EPOCH.elapsed().unwrap();
    let now = game.now / 1000;
    game.world.borrow_mut().set_epoch(clock.as_secs() - now);
    assert_eq!(list(&game), []);
    for item in [LEMON, DRAGON, FIRE, AID] {
        let here = game.position();
        game.lay(item, 1, here);
        game.events();
        game.use_at(here, item, ITSELF);
        let changed = GameEvent::BonusesChanged { id: player };
        assert!(game.events().contains(&changed), "{item}");
    }
    let day = 86_400;
    assert_eq!(
        list(&game),
        [
            (BonusKind::Potion, FIRE, 3_600, 3_600),
            (BonusKind::Wait(potion), AID, day, day),
            (BonusKind::Wait(potion), FIRE, day, day),
            (food, DRAGON, 600, 600),
            (food, LEMON, 600, 600),
        ]
    );
    // Nothing is noted of a wait that is not for the player to see.
    act(&game, "me:start_wait('something else', 60)");
    assert_eq!(list(&game).len(), 5);
    act(
        &game,
        "assert(not pcall(me.start_wait, me, 'x', 60, { drink = 5 }))",
    );
}
