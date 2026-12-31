// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Floors, special weapons, stances and what happens as players come, go and
//! get better, by the scripts the server runs, on a small field:
//!
//! `cargo test --release -p kinetix-lua --test routines -- --ignored`
#![allow(
    clippy::unwrap_used,
    clippy::indexing_slicing,
    clippy::field_reassign_with_default
)]

mod common;

use std::{
    fs, io,
    sync::{Mutex, Once},
};

use common::Game;
use kinetix_core::{Element, Position, Spot};
use kinetix_data::{
    items::ItemTypes,
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Ailment, Aim, Blow, Creature, CreatureId, CreatureKind, MoveOrder, Player, Strike, World,
};
use kinetix_lua::Folders;

const GRASS: u16 = 106;

fn at(x: u16, y: u16) -> Position {
    Position::new(1_000 + x, 1_000 + y, 7)
}

static LOG: Mutex<Vec<u8>> = Mutex::new(Vec::new());

struct Log;

impl io::Write for Log {
    fn write(&mut self, bytes: &[u8]) -> io::Result<usize> {
        LOG.lock().unwrap().extend_from_slice(bytes);
        let line = String::from_utf8_lossy(bytes);
        if line.contains("ERROR") {
            eprint!("{line}");
        }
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

/// Grass from 0 to 15 each way, protected from y = 12 on. The player stands at
/// (5, 5) and did not enter yet.
fn waiting(prepare: impl FnOnce(&mut Player)) -> Game {
    listen();
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let tiles: Vec<_> = (0..256)
        .map(|n| (n % 16, n / 16))
        .map(|(x, y)| RawTile {
            position: at(x, y),
            flags: u32::from(y >= 12),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let mut world = World::new(BaseMap::from_tiles(&tiles, &types).unwrap(), types);
    world.number_items_from(1_000);
    for list in ["outfits", "mounts", "familiars"] {
        let text = String::from_utf8(read(&format!("items/{list}.toml"))).unwrap();
        world.wardrobe.read(&text).unwrap();
    }
    let mut game = Game::new(world, at(5, 5));
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap().player_mut();
        let player = player.unwrap();
        player.premium_until = u32::MAX;
        player.level = 300;
        player.capacity = 100_000_000;
        player.last_login = 1;
        for skill in &mut player.skills {
            skill.level = 100;
        }
        prepare(player);
    }
    let folders = Folders {
        own: common::own_scripts(),
        ported: Some(content),
    };
    let report = game.engine.load(&folders).unwrap();
    assert_eq!(report.broken, Vec::<String>::new());
    game.engine.startup(game.now);
    let player = game.player;
    {
        let mut world = game.world.borrow_mut();
        world.equip(player, Vec::new());
        world.refresh_limits(player);
        world.set_health(player, 100_000);
    }
    game.run("world.players()[1]:set_look(128)");
    game.now += 1;
    game
}

fn enter(game: &Game) {
    assert!(game.engine.login(game.player, game.now));
    game.engine.settle(game.now);
}

fn start() -> Game {
    let mut game = waiting(|_| ());
    enter(&game);
    game.live(2_000);
    game.events();
    game
}

/// Runs a script with the player as `me`.
fn act(game: &Game, source: &str) {
    game.run(&format!("local me = world.players()[1]\n{source}"));
    game.engine.settle(game.now);
}

/// What a script says about the player.
fn ask(game: &Game, source: &str) -> String {
    game.events();
    act(game, &format!("me:message(tostring({source}))"));
    game.told().pop().unwrap()
}

fn unix() -> u64 {
    let now = std::time::SystemTime::now();
    let since = now.duration_since(std::time::UNIX_EPOCH);
    since.unwrap().as_secs()
}

fn health(game: &Game, id: CreatureId) -> u32 {
    let world = game.world.borrow();
    world.creature(id).map_or(0, kinetix_game::Creature::health)
}

fn full(game: &Game) {
    act(game, "me:heal(me:max_health())");
}

fn ill(game: &Game, id: CreatureId, kind: Ailment) -> bool {
    let world = game.world.borrow();
    let creature = world.creature(id).unwrap();
    creature.conditions().iter().any(|it| it.kind == kind)
}

fn look(game: &Game) -> String {
    ask(game, "me:look()")
}

fn monster(game: &Game, name: &str, place: Position) -> CreatureId {
    let mut world = game.world.borrow_mut();
    world.create_monster(name, place, None, true).unwrap()
}

#[test]
#[ignore = "needs the content of the server"]
fn login_offers_the_advertising_channels_allowed_by_vocation_and_rank() {
    use kinetix_game::{Channel, GameEvent};

    let game = waiting(|_| ());
    let cases = [
        (0, 1, 3, vec![Channel::BeginnersAdvertising]),
        (4, 1, 3, vec![Channel::Advertising]),
        (
            0,
            2,
            3,
            vec![Channel::Advertising, Channel::BeginnersAdvertising],
        ),
        (
            4,
            4,
            3,
            vec![Channel::Advertising, Channel::BeginnersAdvertising],
        ),
        (0, 1, 2, vec![]),
    ];
    for (vocation, rank, town, expected) in cases {
        {
            let mut world = game.world.borrow_mut();
            let player = world
                .creature_mut(game.player)
                .unwrap()
                .player_mut()
                .unwrap();
            (player.vocation, player.rank, player.town) = (vocation, rank, town);
        }
        game.events();
        enter(&game);
        let offered: Vec<_> = game
            .events()
            .into_iter()
            .filter_map(|event| match event {
                GameEvent::ChannelOffered { id, channel }
                    if id == game.player && channel.is_for_offers() =>
                {
                    Some(channel)
                }
                _ => None,
            })
            .collect();
        assert_eq!(
            offered, expected,
            "vocation {vocation}, rank {rank}, town {town}"
        );
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn water_changes_who_is_in_it() {
    let game = start();
    let dry = look(&game);
    game.lay(629, 1, at(6, 5));
    act(
        &game,
        "me:sicken({ ill = 'poison', each = 1, every = 2 }) me:hide(60)",
    );
    assert!(ill(&game, game.player, Ailment::Invisible));
    game.place(at(6, 5));
    assert!(!ill(&game, game.player, Ailment::Poison));
    assert!(!ill(&game, game.player, Ailment::Invisible));
    assert_eq!(look(&game), "267");
    game.place(at(5, 5));
    assert_eq!(look(&game), dry);

    game.lay(26_077, 1, at(7, 5));
    game.place(at(7, 5));
    assert!(game.types_at(at(7, 5)).contains(&26_100));
    assert_ne!(look(&game), dry);
    game.place(at(5, 5));
    assert!(game.types_at(at(7, 5)).contains(&26_077));
    assert_eq!(look(&game), dry);
}

#[test]
#[ignore = "needs the content of the server"]
fn nobody_breathes_in_deep_water_without_a_helmet() {
    const HELMET: u16 = 5460;
    let mut game = start();
    // As ground: that is what tells whether one is still in it.
    act(
        &game,
        "for x = 1006, 1007 do world.tile(world.position(x, 1005, 7)):items()[1]:become(5404) end",
    );
    if !game.types_at(at(6, 5)).contains(&5404) {
        game.lay(5404, 1, at(6, 5));
        game.lay(5404, 1, at(7, 5));
    }
    game.place(at(6, 5));
    assert!(ill(&game, game.player, Ailment::Drown));
    let before = health(&game, game.player);
    // Each step puts the harm off, and it ends after five hits.
    game.live(3_500);
    game.place(at(7, 5));
    game.live(3_500);
    assert_eq!(before, health(&game, game.player));
    game.live(1_000);
    assert_eq!(before - health(&game, game.player), 20);
    full(&game);
    let before = health(&game, game.player);
    game.live(30_000);
    assert!(!ill(&game, game.player, Ailment::Drown));
    let lost = before - health(&game, game.player);
    assert!((60..=80).contains(&lost), "{lost}");
    game.place(at(6, 5));
    assert!(ill(&game, game.player, Ailment::Drown));
    game.place(at(5, 5));
    assert!(!ill(&game, game.player, Ailment::Drown));

    act(&game, &format!("assert(me:give({HELMET}))"));
    let speed = ask(&game, "me:speed()");
    game.place(at(6, 5));
    assert!(!ill(&game, game.player, Ailment::Drown));
    assert_eq!(ask(&game, "me:speed()"), speed);
    game.place(at(5, 5));
    act(&game, "me:start_wait('coconut-shrimp-bake', 60)");
    game.place(at(6, 5));
    assert_ne!(ask(&game, "me:speed()"), speed);
    game.place(at(5, 5));
    assert_eq!(ask(&game, "me:speed()"), speed);
}

#[test]
#[ignore = "needs the content of the server"]
fn traps_close_and_hurt() {
    let mut game = start();
    for (trap, into, least, most) in [
        (2145, 2146, 50, 100),
        (3482, 3481, 30, 30),
        (3944, 3945, 30, 30),
    ] {
        for place in [at(6, 5), at(6, 13)] {
            full(&game);
            game.lay(trap, 1, place);
            let before = health(&game, game.player);
            game.place(place);
            let lost = before - health(&game, game.player);
            if place.y > 1_011 {
                assert_eq!(lost, 0, "{trap} in a protection zone");
                assert!(game.types_at(place).contains(&trap));
            } else {
                assert!((1..=most).contains(&lost), "{trap}: {lost} of {least}");
                assert!(game.types_at(place).contains(&into), "{trap}");
            }
            game.place(at(5, 5));
            let again = trap == 2145 || place.y > 1_011;
            assert_eq!(game.types_at(place).contains(&trap), again, "{trap}");
            if trap == 3944 {
                game.live(151_000);
                assert!(game.types_at(place).contains(&trap));
            }
            act(
                &game,
                &format!(
                    "for _, item in ipairs(world.tile(world.position({}, {}, 7)):items()) do if item:type() ~= 106 then item:remove() end end",
                    place.x, place.y
                ),
            );
        }
    }

    // Something thrown on a jungle maw closes it.
    game.lay(3944, 1, at(8, 7));
    game.lay(3031, 1, at(6, 7));
    game.place(at(6, 6));
    drag(&mut game, 3031, at(6, 7), Spot::Tile(at(8, 7)), 1);
    assert!(game.types_at(at(8, 7)).contains(&3945));

    // Picking an open one up closes it.
    game.lay(3482, 1, at(7, 5));
    game.place(at(6, 6));
    drag(&mut game, 3482, at(7, 5), Spot::Tile(at(8, 5)), 1);
    assert!(game.types_at(at(8, 5)).contains(&3481));

    game.lay(12_368, 1, at(9, 9));
    let wolf = monster(&game, "Starving Wolf", at(10, 9));
    game.world.borrow_mut().teleport(wolf, at(9, 9)).unwrap();
    game.engine.settle(game.now);
    assert!(game.world.borrow().creature(wolf).is_none());
    assert!(game.types_at(at(9, 9)).contains(&12_369));
}

#[test]
#[ignore = "needs the content of the server"]
fn floors_that_are_pressed() {
    let mut game = start();
    for (up, down) in [
        (419, 420),
        (431, 430),
        (452, 453),
        (563, 564),
        (549, 562),
        (10_145, 10_146),
    ] {
        game.lay(up, 1, at(6, 5));
        game.place(at(6, 5));
        assert!(game.types_at(at(6, 5)).contains(&down), "{up}");
        game.place(at(5, 5));
        assert!(game.types_at(at(6, 5)).contains(&up), "{down}");
        act(
            &game,
            &format!("world.tile(world.position(1006, 1005, 7)):item({up}):remove()"),
        );
    }
    // One for level 301, and one a quest opens.
    for (mark, opens) in [(1_301, false), (1_300, true), (900, false)] {
        game.lay(419, 1, at(6, 5));
        act(
            &game,
            &format!(
                "world.tile(world.position(1006, 1005, 7)):item(419):set_attribute('action_id', {mark})"
            ),
        );
        game.events();
        game.place(at(6, 5));
        assert_eq!(game.position() == at(6, 5), opens, "{mark}");
        assert_eq!(game.told().is_empty(), opens);
        game.place(at(5, 5));
        assert!(game.types_at(at(6, 5)).contains(&419));
        act(
            &game,
            "world.tile(world.position(1006, 1005, 7)):item(419):remove()",
        );
    }
    // Beside a depot, in a protection zone.
    game.lay(419, 1, at(6, 13));
    game.lay(3497, 1, at(7, 13));
    game.events();
    game.place(at(6, 13));
    let told = game.told().join("\n");
    assert!(
        told.contains("Your depot contains 0 items using 0 out of"),
        "{told}"
    );
    game.place(at(5, 5));

    game.lay(799, 1, at(8, 8));
    game.place(at(8, 8));
    game.place(at(5, 5));
    assert!(game.types_at(at(8, 8)).contains(&6594));
    game.live(3_600_000);
    assert!(!game.types_at(at(8, 8)).contains(&6594));
    game.lay(293, 1, at(9, 8));
    game.place(at(9, 8));
    assert!(!game.types_at(at(9, 8)).contains(&293));
}

#[test]
#[ignore = "needs the content of the server"]
fn dough_bakes_and_cakes_get_candles() {
    let mut game = start();
    game.lay(2535, 1, at(6, 6));
    game.lay(3604, 1, at(5, 6));
    drag(&mut game, 3604, at(5, 6), Spot::Tile(at(6, 6)), 1);
    assert!(game.types_at(at(6, 6)).contains(&3600));
    game.lay(6278, 1, at(7, 7));
    game.lay(2918, 1, at(6, 5));
    drag(&mut game, 2918, at(6, 5), Spot::Tile(at(7, 7)), 1);
    assert_eq!(game.types_at(at(7, 7)), [GRASS, 6279]);
}

fn drag(game: &mut Game, type_id: u16, from: Position, to: Spot, count: u8) {
    game.now += 1_000;
    let order = MoveOrder {
        from: Spot::Tile(from),
        stack: game.index_of(from, type_id),
        type_id,
        to,
        count,
    };
    let player = game.player;
    let mut world = game.world.borrow_mut();
    world.move_item(player, order, game.now);
    drop(world);
    game.engine.settle(game.now);
}

fn armed(game: &mut Game, weapon: u16, ammunition: Option<u16>) {
    act(
        game,
        &format!("assert(me:give(2854)) assert(me:give({weapon}))"),
    );
    if let Some(kind) = ammunition {
        act(
            game,
            &format!("assert(me:give(35562)) assert(me:give({kind}, 100))"),
        );
        game.live(2_000);
        let mut world = game.world.borrow_mut();
        world.equip_by_key(game.player, kind, None);
        drop(world);
        game.live(1_000);
    }
}

fn shoot(game: &mut Game, target: CreatureId, milliseconds: u64) {
    game.world.borrow_mut().attack(game.player, Some(target));
    game.live(milliseconds);
    game.world.borrow_mut().attack(game.player, None);
}

/// Dummies that take a lot.
fn row(game: &Game) -> [CreatureId; 3] {
    [at(9, 5), at(10, 5), at(11, 5)].map(|place| monster(game, "Demon", place))
}

fn archer(kind: u16) -> (Game, [CreatureId; 3]) {
    let mut game = waiting(|player| {
        player.vocation = 7;
        player.last_login = 1;
    });
    enter(&game);
    game.live(1_000);
    let thrown = kind == 7366;
    armed(
        &mut game,
        if thrown { kind } else { 3350 },
        (!thrown).then_some(kind),
    );
    let foes = row(&game);
    (game, foes)
}

#[test]
#[ignore = "needs the content of the server"]
fn arrows_that_burst_reach_those_around() {
    // The burst arrow reaches one tile away, and the diamond arrow two.
    for (kind, reached) in [(3449, 2), (35_901, 3), (3447, 1)] {
        let (mut game, foes) = archer(kind);
        let mut hurt = [false; 3];
        for _ in 0..15 {
            let before = foes.map(|foe| health(&game, foe));
            act(&game, "me:heal(me:max_health())");
            shoot(&mut game, foes[0], 1_000);
            for n in 0..3 {
                hurt[n] |= health(&game, foes[n]) < before[n];
            }
        }
        let hurt = hurt.into_iter().filter(|&it| it).count();
        assert_eq!(hurt > 1, reached > 1, "{kind}: {hurt}");
        let world = game.world.borrow();
        let player = world.creature(game.player).unwrap().player().unwrap();
        assert!(player.skills[4].tries > 0, "{kind} taught nothing");
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn a_black_skull_shoots_no_arrow_that_bursts() {
    let (mut game, foes) = archer(3449);
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap().player_mut();
        let player = player.unwrap();
        player.skull = kinetix_game::Skull::Black;
        player.skull_until = u64::MAX;
    }
    let before = game.carried(3449);
    shoot(&mut game, foes[0], 5_000);
    assert_eq!(game.carried(3449), before);
}

#[test]
#[ignore = "needs the content of the server"]
fn poison_comes_with_some_shots() {
    for kind in [3448, 7366] {
        let (mut game, _) = archer(kind);
        let foe = monster(&game, "Orc Warlord", at(5, 9));
        for _ in 0..40 {
            if game.world.borrow().creature(foe).is_none() || ill(&game, foe, Ailment::Poison) {
                break;
            }
            shoot(&mut game, foe, 1_000);
        }
        assert!(
            game.world.borrow().creature(foe).is_some() && ill(&game, foe, Ailment::Poison),
            "{kind}"
        );
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn stances_last_until_ended_and_come_back() {
    let game = waiting(|player| player.vocation = 8);
    act(
        &game,
        "me:set_data('spells.stances', 'Blood Rage;Sharpshooter')",
    );
    let plain = ask(&game, "me:skill('sword')");
    enter(&game);
    let raging = ask(&game, "me:skill('sword')");
    assert_ne!(plain, raging);
    // That of another vocation is gone.
    assert_eq!(ask(&game, "me:data('spells.stances')"), "Blood Rage");
    game.engine.logout(game.player, game.now);
    assert_eq!(ask(&game, "me:skill('sword')"), plain);
}

#[test]
#[ignore = "needs the content of the server"]
fn auras_weaken_who_is_hit() {
    let game = waiting(|player| player.vocation = 5);
    act(
        &game,
        "me:set_data('spells.stances', 'Aura of Exposed Weakness')",
    );
    enter(&game);
    let foe = monster(&game, "Demon", at(6, 5));
    act(&game, "me:set_stance('Aura of Sapped Strength', true)");
    {
        let mut world = game.world.borrow_mut();
        let strike = Strike {
            blow: Blow {
                element: Element::Energy,
                amount: Some((10, 10)),
                aggressive: true,
                ..Blow::default()
            },
            ..Strike::default()
        };
        world.strike(Some(game.player), Aim::Creature(foe), &strike);
    }
    let world = game.world.borrow();
    let marks = world.creature(foe).unwrap().conditions().iter();
    let marks = marks.filter(|it| it.kind == Ailment::Attributes);
    assert_eq!(marks.count(), 2);
}

#[test]
#[ignore = "needs the content of the server"]
fn a_new_level_heals_and_opens_the_familiar() {
    let mut game = waiting(|player| {
        player.vocation = 5;
        player.level = 199;
        player.experience = 126_000_000;
    });
    enter(&game);
    assert_eq!(ask(&game, "me:has_familiar('Thundergiant')"), "false");
    act(&game, "me:hurt(50)");
    act(&game, "me:gain_experience(5000000)");
    assert_ne!(ask(&game, "me:level()"), "199");
    assert_eq!(ask(&game, "me:health() == me:max_health()"), "true");
    assert_eq!(ask(&game, "me:has_familiar('Thundergiant')"), "true");
    assert_eq!(ask(&game, "me:familiar_look()"), "994");
    game.live(3_000);
}

#[test]
#[ignore = "needs the content of the server"]
fn the_familiar_comes_back_for_the_time_left() {
    let mut game = waiting(|player| player.vocation = 5);
    act(&game, "me:set_data('familiar-summon-time', time() + 100)");
    enter(&game);
    assert_eq!(ask(&game, "#me:summons()"), "1");
    assert_eq!(ask(&game, "me:summons()[1]:look()"), "994");
    game.events();
    game.live(41_000);
    let told = game.told().join("\n");
    assert!(told.contains("less than one minute"), "{told}");
    game.live(60_000);
    assert_eq!(ask(&game, "#me:summons()"), "0");

    // The time stands still while its player is away.
    act(&game, "me:set_data('familiar-summon-time', time() + 100)");
    game.engine.logout(game.player, game.now);
    act(&game, "me:set_data('familiar-summon-time', time() - 500)");
    enter(&game);
    assert_eq!(ask(&game, "#me:summons()"), "1");
    assert_eq!(ask(&game, "me:data('familiar-time-left')"), "nil");
    let left = ask(&game, "me:data('familiar-summon-time') - time()");
    assert!((95..=100).contains(&left.parse::<i64>().unwrap()), "{left}");
    game.live(101_000);
    assert_eq!(ask(&game, "#me:summons()"), "0");

    // Its death is the end of the time too.
    act(&game, "me:set_data('familiar-summon-time', time() + 100)");
    enter(&game);
    game.events();
    act(
        &game,
        "local it = me:summons()[1] it:hurt(it:max_health() * 2)",
    );
    game.live(100_000);
    assert_eq!(
        ask(&game, "me:data('familiar-summon-time') <= time()"),
        "true"
    );
    assert!(!game.told().join("\n").contains("will disappear"));
}

#[test]
#[ignore = "needs the content of the server"]
fn a_spell_calls_the_familiar_for_a_quarter_of_an_hour() {
    let mut game = waiting(|player| {
        player.vocation = 7;
        player.max_mana = 5_000;
        player.mana = 5_000;
    });
    enter(&game);
    game.live(3_000);
    game.events();
    assert!(game.engine.say(game.player, "utevo gran res sac", game.now));
    game.engine.settle(game.now);
    let told = game.told();
    assert_eq!(ask(&game, "#me:summons()"), "1", "{told:?}");
    // The look is there even for who chose none.
    for kind in ["Sorcerer", "Druid", "Paladin", "Knight", "Monk"] {
        let world = game.world.borrow();
        let familiar = world.monster_kind(&format!("{kind} familiar"));
        assert!(familiar.unwrap().outfit.look > 0, "{kind}");
    }
    game.live(30_000);
    assert_eq!(ask(&game, "#me:summons()"), "1");
    assert_eq!(ask(&game, "me:mana() < 5000"), "true");
    game.live(880_000);
    assert_eq!(ask(&game, "#me:summons()"), "0");
    // The next one comes only after the whole half hour.
    let _ = game.engine.say(game.player, "utevo gran res sac", game.now);
    game.engine.settle(game.now);
    assert_eq!(ask(&game, "#me:summons()"), "0");
    game.live(900_000);
    act(&game, "me:fill_mana(5000)");
    let _ = game.engine.say(game.player, "utevo gran res sac", game.now);
    game.engine.settle(game.now);
    assert_eq!(ask(&game, "#me:summons()"), "1");
}

#[test]
#[ignore = "needs the content of the server"]
fn stamina_comes_back_while_away() {
    // Minutes before, hours away, minutes after.
    for (before, hours, after) in [
        (600, 2, 636),
        (2_330, 2, 2_353),
        (2_500, 24, 2_520),
        (600, 0, 600),
    ] {
        let game = waiting(|player| {
            player.stamina_minutes = before;
            player.last_logout = unix() - hours * 3_600;
        });
        enter(&game);
        assert_eq!(
            ask(&game, "me:stamina()"),
            after.to_string(),
            "{before} {hours}"
        );
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn skills_are_trained_while_away() {
    let trained = |premium: u32, minutes: u16, away: u64| {
        let game = waiting(|player| {
            player.vocation = 8;
            player.premium_until = premium;
            player.offline_training_minutes = minutes;
            player.last_logout = unix() - away;
        });
        act(&game, "me:set_data('offline_training_skill', 2)");
        game.events();
        enter(&game);
        let told = game.told().join("\n");
        let world = game.world.borrow();
        let player = world.creature(game.player).unwrap().player().unwrap();
        let sword = (u64::from(player.skills[2].level), player.skills[2].tries);
        (told, sword, player.offline_training_minutes)
    };
    let (told, paid, left) = trained(u32::MAX, 720, 2 * 3_600);
    assert!(told.contains("you trained for 2 hours."), "{told}");
    assert_eq!(left, 600);
    let (_, free, _) = trained(0, 720, 2 * 3_600);
    assert!(paid > free, "{paid:?} {free:?}");
    // Only what is left of the time, and the rest of the absence gives it back.
    let (told, _, left) = trained(u32::MAX, 61, 2 * 3_600);
    assert!(
        told.contains("you trained for 1 hour and 1 minute."),
        "{told}"
    );
    assert_eq!(left, 59);
    let (told, _, left) = trained(u32::MAX, 720, 300);
    assert!(told.contains("more than 10 minutes"), "{told}");
    assert_eq!(left, 720);
}

#[test]
#[ignore = "needs the content of the server"]
fn a_new_character_gets_its_things_once() {
    for (vocation, weapon, bag) in [
        (0, 3003, 3457),
        (1, 3074, 268),
        (2, 3066, 268),
        (3, 3277, 3350),
        (4, 7773, 7774),
        (9, 50_171, 266),
    ] {
        let game = waiting(|player| {
            player.vocation = vocation;
            player.level = 8;
            player.last_login = 0;
            player.capacity = 47_000;
        });
        enter(&game);
        assert!(game.carried(weapon) > 0, "{vocation}");
        assert!(game.carried(bag) > 0, "{vocation}");
        assert_eq!(ask(&game, "me:worn(3) and me:worn(3):type()"), "2854");
        assert_eq!(ask(&game, "me:has_blessing(2)"), "true");
        assert_eq!(game.types_at(game.position()), [GRASS], "{vocation}");
    }
    let game = waiting(|player| {
        player.vocation = 4;
        player.level = 22;
    });
    enter(&game);
    assert_eq!(game.carried(7773), 0);
    assert_eq!(ask(&game, "me:has_blessing(2)"), "false");
}

#[test]
#[ignore = "needs the content of the server"]
fn a_locked_name_holds_the_player() {
    let mut game = start();
    game.events();
    act(&game, "me:set_data('namelock', 'it is a bad one')");
    game.live(1_500);
    let told = game.told().join("\n");
    assert!(
        told.contains("locked for the following reason: it is a bad one."),
        "{told}"
    );
    game.live(30_000);
    assert!(game.told().join("\n").contains("bad one"));
    act(&game, "me:set_data('namelock', nil)");
    game.live(40_000);
    assert!(!game.told().join("\n").contains("bad one"));
}

#[test]
#[ignore = "needs the content of the server"]
fn some_monsters_leave_others_behind() {
    let game = start();
    let there = || {
        let world = game.world.borrow();
        let found = world.creatures_around(at(8, 8), 4, 7..=7);
        let names = found
            .into_iter()
            .filter_map(|id| Some(world.creature(id)?.name.to_string()));
        names.collect::<Vec<_>>()
    };
    let fall = |name: &str| {
        let id = monster(&game, name, at(8, 8));
        act(
            &game,
            "for _, it in ipairs(world.around(world.position(1008, 1008, 7), 4)) do if it:is_monster() then it:hurt(1000000) break end end",
        );
        assert!(game.world.borrow().creature(id).is_none(), "{name}");
    };
    game.draw(30);
    fall("White Deer");
    assert!(
        there().contains(&"Enraged White Deer".to_owned()),
        "{:?}",
        there()
    );
    act(
        &game,
        "for _, it in ipairs(world.around(me:position(), 8)) do if it:is_monster() then it:vanish() end end",
    );
    game.draw(31);
    fall("White Deer");
    assert!(
        there().contains(&"Desperate White Deer".to_owned()),
        "{:?}",
        there()
    );
    act(
        &game,
        "for _, it in ipairs(world.around(me:position(), 8)) do if it:is_monster() then it:vanish() end end",
    );
    game.draw(10);
    fall("Enraged White Deer");
    let scouts = there().iter().filter(|name| *name == "Elf Scout").count();
    assert_eq!(scouts, 2);
}

#[test]
#[ignore = "needs the content of the server"]
fn a_record_is_told_once() {
    let game = waiting(|_| ());
    game.events();
    enter(&game);
    assert!(!game.told().join("\n").contains("New record"));
    let mut guest = Player::default();
    guest.character = 8;
    guest.last_login = 1;
    let mut creature = Creature::new("Guest", at(4, 5), 100);
    creature.kind = CreatureKind::Player(Box::new(guest));
    let guest = game.world.borrow_mut().add_creature(creature);
    for is_told in [true, false] {
        assert!(game.engine.login(guest, game.now));
        game.engine.settle(game.now);
        let told = game.told().join("\n");
        assert_eq!(
            told.contains("New record: 2 players are logged in."),
            is_told
        );
    }
}

#[test]
#[ignore = "needs the content of the server"]
fn the_server_warns_and_saves_once_a_day() {
    let mut game = start();
    game.lay(3031, 5, at(8, 8));
    // At whatever hour it is, one more day has the save in it.
    game.wait(86_400_000);
    let warned = |game: &Game, minutes: &str| {
        let told = game.told().join("\n");
        assert!(
            told.contains(&format!(
                "Server is saving the game in {minutes}. Please logout."
            )),
            "{told}"
        );
    };
    warned(&game, "5 minutes");
    for left in ["4 minutes", "3 minutes", "2 minutes", "1 minute"] {
        game.wait(60_000);
        warned(&game, left);
    }
    assert!(game.types_at(at(8, 8)).contains(&3031));
    game.wait(60_000);
    game.engine.settle(game.now);
    assert!(!game.types_at(at(8, 8)).contains(&3031));
}

/// Runs last by name; the log holds what went wrong in any of them.
#[test]
#[ignore = "needs the content of the server"]
fn zz_no_script_fails() {
    let mut game = start();
    game.live(10_000);
    let log = String::from_utf8(LOG.lock().unwrap().clone()).unwrap();
    let wrong = log
        .lines()
        .filter(|line| line.contains("ERROR") && line.contains("scripts/"));
    let wrong: Vec<_> = wrong.take(15).collect();
    assert!(wrong.is_empty(), "{}", wrong.join("\n"));
}

#[test]
#[ignore = "needs the content of the server"]
fn every_form_of_goshnar_counts_for_the_highscore() {
    let game = start();
    let mut points = 0;
    for (name, worth) in [
        ("Greed", 1),
        ("Megalomania Blue", 10),
        ("Megalomania Green", 10),
    ] {
        let boss = monster(&game, &format!("Goshnar's {name}"), at(7, 5));
        let strike = Strike {
            blow: Blow {
                element: Element::Physical,
                amount: Some((9_000_000, 9_000_000)),
                aggressive: true,
                ..Blow::default()
            },
            ..Strike::default()
        };
        game.world.borrow_mut().set_health(boss, 1);
        game.world
            .borrow_mut()
            .strike(Some(game.player), Aim::Creature(boss), &strike);
        game.engine.settle(game.now);
        points += worth;
        let had = ask(&game, "me:data('totals.goshnar_taint')");
        assert_eq!(had, points.to_string(), "{name}");
    }
}
