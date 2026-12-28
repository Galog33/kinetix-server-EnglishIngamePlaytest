// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of The Dream Courts and the ways of its quest.

use super::*;

const EARTH: &str = "COMBAT_EARTHDAMAGE";
const DEATH: &str = "COMBAT_DEATHDAMAGE";

const Q: &str = "local Q = 'U12_00.TheDreamCourts.' ";

/// The champion of today becomes this one, with its map.
fn champion(game: &mut Game, name: &str) {
    game.fight(&format!(
        "for _, room in ipairs(world.boss_rooms()) do
            if room.region:contains(at(32208, 32048, 14)) then room.boss = '{name}' end
        end
        world.lay_map('world/quest/the_dream_courts/{}.otbm')
        begin('{name}')",
        name.to_lowercase().replace(' ', "_"),
    ));
}

fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 40);
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn the_faceless_bane_opens_with_its_floors() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    const FLOORS: &str = "for _, spot in ipairs({ { 33623, 32563 }, { 33611, 32558 }, { 33619, 32567 }, { 33614, 32557 },
            { 33620, 32557 }, { 33623, 32558 }, { 33610, 32561 }, { 33611, 32563 }, { 33624, 32561 }, { 33621, 32567 },
            { 33613, 32567 }, { 33617, 32558 }, { 33615, 32567 } }) do me:teleport(at(spot[1], spot[2], 13)) end";
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'HauntedHouse.Questline', 4) begin('Faceless Bane')"
    ));
    game.hit("Faceless Bane", 50, FIRE);
    game.fight("near(only('Faceless Bane'), 100)");
    for life in 0..3 {
        game.fight(FLOORS);
        game.pass(1);
        game.hit("Faceless Bane", 50, FIRE);
        game.fight("assert(only('Faceless Bane'):health() < 25000)");
        game.hit("Faceless Bane", 50, FIRE);
        if life < 2 {
            game.fight(&format!(
                "near(only('Faceless Bane'), 100) assert(#world.creatures_named('Burster Spectre') == {})",
                life + 1
            ));
            game.hit("Faceless Bane", 50, FIRE);
            game.fight("near(only('Faceless Bane'), 100)");
        }
    }
    game.fight(&format!(
        "none('Faceless Bane') {Q} assert(me:quest(Q .. 'HauntedHouse.Questline') == 5)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_champions_of_the_dream_scar_fight_their_own_way() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("me:teleport(at(32208, 32026, 13))");

    champion(&mut game, "Alptramun");
    game.fight(
        "assert(#world.creatures_named('Unpleasant Dream') == 4)
        only('Alptramun'):set_health(200000)
        world.creatures_named('Unpleasant Dream')[1]:hurt(1000000)",
    );
    stand(&mut game, 2);
    game.fight("only('Horrible Dream')");
    stand(&mut game, 6);
    game.fight("assert(only('Alptramun'):health() > 200000)");
    game.fight("only('Alptramun'):set_health(200000)");
    game.hit("Alptramun", 10, DEATH);
    game.fight("assert(only('Alptramun'):health() > 200000)");

    champion(&mut game, "Izcandar the Banished");
    game.fight("me:teleport(at(32202, 32050, 14)) only('Izcandar the Banished'):teleport(at(32202, 32048, 14)) only('Izcandar the Banished'):set_health(100000)");
    for _ in 0..24 {
        game.fight(
            "for _, one in ipairs(world.boss_room_of('Izcandar the Banished').region:monsters()) do
                if one:name():find('Izcandar') then one:teleport(at(32202, 32048, 14)) end
            end",
        );
        stand(&mut game, 1);
    }
    game.fight(
        "assert(only('Izcandar Champion of Summer'):health() < 200000)
        assert(#world.creatures_named('The Heat of Summer') == 3)",
    );
    for _ in 0..4 {
        game.fight(
            "for _, one in ipairs(world.boss_room_of('Izcandar the Banished').region:monsters()) do
                if one:name():find('Izcandar') then one:teleport(at(32212, 32048, 14)) end
            end",
        );
        stand(&mut game, 1);
    }
    game.fight("only('Izcandar the Banished')");

    champion(&mut game, "Plagueroot");
    game.fight(
        "only('Plagueroot'):set_health(100000) only('Plagueroot'):teleport(at(32203, 32044, 14))
        local plant = world.creatures_named('Plant Attendant')[1]
        plant:teleport(at(32212, 32054, 14))",
    );
    game.fight(
        "assert(only('Plagueroot'):health() >= 107000) only('Plant Abomination'):hurt(1000000)",
    );
    stand(&mut game, 2);
    game.fight("none('Plant Abomination') assert(#world.creatures_named('Plant Attendant') == 3)");
    stand(&mut game, 30);
    game.hit("Plagueroot", 1, EARTH);

    champion(&mut game, "Malofur Mangrinder");
    game.fight(
        "assert(#world.creatures_named('Whirling Blades') == 21)
        me:set_max_health(100000)",
    );
    stand(&mut game, 50);
    game.fight("assert(only('Malofur Mangrinder'):speed() > 40)");

    champion(&mut game, "Maxxenius");
    game.fight(
        "only('Maxxenius'):set_health(100000) only('Maxxenius'):teleport(at(32204, 32047, 14))",
    );
    stand(&mut game, 7);
    game.fight("assert(only('Maxxenius'):health() > 100000)");
    stand(&mut game, 32);
    game.fight(&format!(
        "{Q} local count = me:quest(Q .. 'DreamScar.BossCount') only('Maxxenius'):hurt(1000000)
        assert(me:quest(Q .. 'DreamScar.BossCount') == count + 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_nightmare_beast_curses_and_the_catcher_moves_the_curse() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'WardStones.Questline', 2) begin('The Nightmare Beast', 2)
        world.creatures_named('Nightmare Tendril')[1]:hurt(1000000)
        assert(#world.creatures_named('Nightmare Tendril') == 3)"
    ));
    stand(&mut game, 11);
    game.fight(
        "assert(#world.creatures_named('Nightmare Tendril') == 4)
        local cursed = world.boss_room_of('The Nightmare Beast').fight.curse.player
        assert(cursed:look() == 235, cursed:look())
        me:set_data('test.cursed', cursed:name())",
    );
    // The pole, and then the one that was not cursed takes it.
    let pole = Position::new(32_203, 32_045, 15);
    game.fight("me:teleport(at(32204, 32046, 15))");
    game.use_at(pole, 29_274, UseOn::Itself { window: 1 });
    let below = Position::new(32_203, 32_046, 15);
    assert!(game.types_at(below).contains(&29_276));
    assert!(game.types_at(pole).contains(&29_275));
    game.fight(
        "local room = world.boss_room_of('The Nightmare Beast')
        room.fight.curse.player = team[2] team[2]:teleport(at(32205, 32047, 15))",
    );
    let ann = game.world.borrow().player_named("Ann").unwrap();
    game.use_at(below, 29_276, UseOn::Creature(ann));
    game.fight(
        "local room = world.boss_room_of('The Nightmare Beast')
        local now = room.fight.curse.player:name()
        assert(now == me:name(), now) assert(me:look() == 235, me:look()) assert(team[2]:look() ~= 235, 'still cursed')",
    );
    stand(&mut game, 16);
    game.fight("assert(me:look() == 241, me:look())");
    stand(&mut game, 10);
    game.fight(
        "assert(me:position():distance(at(32211, 32084, 15)) <= 1) assert(me:look() ~= 241)",
    );
    game.fight(&format!(
        "me:teleport(at(32208, 32052, 15)) only('The Nightmare Beast'):hurt(10000000) {Q}
        assert(me:quest(Q .. 'WardStones.Questline') == 3)"
    ));
    quiet(&complaints);
}

fn put(game: &mut Game, x: u16, y: u16, z: u8) -> Position {
    let place = Position::new(x, y, z);
    game.place(place);
    place
}

/// Whether a closed door lets the player in.
fn opens(game: &mut Game, door: Position) -> bool {
    game.stand_beside(door);
    let before = game.types_at(door);
    let top = *before.last().unwrap();
    game.use_at(door, top, UseOn::Itself { window: 1 });
    before != game.types_at(door)
}

#[test]
#[ignore = "needs the content and the map"]
fn the_haunted_house_opens_the_nexus() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let nexus = Position::new(33_618, 32_546, 13);
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'Tomb', 'Cellar', 'Temple', 'IdolCount' }}) do me:set_quest(Q .. 'HauntedHouse.' .. name, 0) end
        me:set_quest(Q .. 'HauntedHouse.Questline', 1)
        for _ = 1, 3 do me:teleport(at(33618, 32548, 13)) me:teleport(at(33618, 32546, 13)) end"
    ));
    assert_eq!(game.position().z, 13);
    was_told(&game, "Connect all three gateways");
    // The temple: an idol on each altar.
    let altars = [
        (32_591, 32_629),
        (32_591, 32_621),
        (32_602, 32_629),
        (32_602, 32_621),
    ];
    for (x, y) in altars {
        let altar = Position::new(x, y, 9);
        game.stand_beside(altar);
        game.work(29_299, altar);
        assert!(game.types_at(altar).contains(&29_300), "{altar}");
        game.work(29_299, altar);
    }
    was_told(&game, "There is already an idol here");
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'HauntedHouse.Temple') == 1)"
    ));
    assert!(!opens(&mut game, Position::new(32_606, 32_629, 9)));
    // The tomb: two keys, and the onyx.
    for (x, y) in [
        (33_054, 32_335),
        (33_081, 32_355),
        (33_091, 32_319),
        (33_083, 32_338),
    ] {
        let tomb = Position::new(x, y, 8);
        game.stand_beside(tomb);
        game.fight("me:set_health(me:max_health())");
        game.use_at(tomb, 29_349, UseOn::Itself { window: 1 });
        game.use_at(tomb, 29_349, UseOn::Itself { window: 1 });
    }
    was_told(
        &game,
        "The opening of the last sarcophagus still haunts you",
    );
    let pillar = Position::new(33_069, 32_317, 8);
    game.fight("me:cure('curse') me:set_health(me:max_health()) me:take(29351, me:carries(29351)) me:hand(29351, 2)");
    game.stand_beside(pillar);
    let top = *game.types_at(pillar).last().unwrap();
    game.use_at(pillar, top, UseOn::Itself { window: 1 });
    assert_eq!(game.position(), Position::new(33_069, 32_310, 8));
    assert_eq!(game.carried(29_351), 0);
    let onyx = Position::new(33_068, 32_308, 8);
    game.stand_beside(onyx);
    let top = *game.types_at(onyx).last().unwrap();
    game.use_at(onyx, top, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'HauntedHouse.Tomb') == 1) me:hand(29310, 1)"
    ));
    // The cellar: buckets filled from the eggs, and out as a slime.
    let step = put(&mut game, 32_730, 32_280, 8);
    game.fight("me:disguise('Slime', 100)");
    game.fight("me:teleport(at(32729, 32280, 8))");
    assert_eq!(game.position(), Position::new(32_727, 32_280, 8), "{step}");
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'HauntedHouse.Cellar') == 1)
        assert(me:quest(Q .. 'HauntedHouse.Questline') == 2)"
    ));
    game.place(nexus);
    assert_eq!(game.position(), Position::new(32_723, 32_270, 8));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_seven_doors_and_the_four_words() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'Count', 'RoseBush', 'MushRoom', 'DoorMedusa', 'DoorInvisible', 'Painting',
            'SequenceSkulls', 'Lock' }}) do me:set_quest(Q .. 'TheSevenKeys.' .. name, 0) end
        for _, name in ipairs({{ 'WordCount', 'LakeWord', 'BarrelWord', 'EstatueWord', 'BedWord', 'SequenceBooks' }}) do
            me:set_quest(Q .. 'BurriedCatedral.' .. name, 0)
        end
        me:set_quest(Q .. 'TheSevenKeys.Questline', 1) me:set_quest(Q .. 'HauntedHouse.Questline', 2)"
    ));
    let last = Position::new(32_091, 31_970, 14);
    assert!(!opens(&mut game, last));
    was_told(&game, "The lock in this door is missing");
    game.work(29_992, last);
    was_told(&game, "The other six dream doors");
    // The rosebush, and the portal it opens.
    let portal = Position::new(32_016, 32_037, 13);
    game.place(portal);
    assert_ne!(game.position(), Position::new(32_057, 32_001, 13));
    let soil = Position::new(32_014, 32_035, 13);
    game.stand_beside(soil);
    game.work(29_993, soil);
    game.place(portal);
    assert_eq!(game.position(), Position::new(32_057, 32_001, 13));
    // The ointment.
    let stone = Position::new(31_983, 31_960, 14);
    assert!(!opens(&mut game, stone));
    game.work(21_506, stone);
    assert!(opens(&mut game, stone));
    // The invisible door.
    put(&mut game, 32_060, 31_938, 14);
    game.fight("me:teleport(at(32061, 31938, 14))");
    assert_eq!(game.position(), Position::new(32_060, 31_938, 14));
    game.fight("me:hand(23738, 1)");
    let hidden = Position::new(32_061, 31_938, 14);
    let top = *game.types_at(hidden).last().unwrap();
    game.use_at(hidden, top, UseOn::Itself { window: 1 });
    assert_eq!(game.position().x, 32_064);
    // The painting.
    let painting = Position::new(32_103, 31_921, 13);
    game.stand_beside(painting);
    game.work(29_994, painting);
    let top = *game.types_at(painting).last().unwrap();
    game.use_at(painting, top, UseOn::Itself { window: 1 });
    assert_eq!(game.position(), Position::new(32_114, 32_014, 13));
    // The mushroom, and the skulls.
    let here = game.position();
    game.lay(30_009, 1, here);
    game.use_at(here, 30_009, UseOn::Itself { window: 1 });
    game.fight("me:hand(29991, 1)");
    for (skull, x) in [(29_988, 32_071), (29_990, 32_077), (29_989, 32_074)] {
        let coffin = Position::new(x, 31_977, 14);
        game.stand_beside(coffin);
        game.work(skull, coffin);
    }
    assert!(opens(&mut game, Position::new(32_074, 31_974, 14)));
    // The old lock.
    game.stand_beside(last);
    game.work(29_992, last);
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'TheSevenKeys.Count') == 7, me:quest(Q .. 'TheSevenKeys.Count'))
        assert(me:quest(Q .. 'TheSevenKeys.Questline') == 2)"
    ));
    assert!(opens(&mut game, last));
    // The words, the book and the chants.
    let cathedral = Position::new(33_625, 32_525, 14);
    assert!(!opens(&mut game, cathedral));
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'BarrelWord', 'EstatueWord', 'BedWord' }}) do me:set_quest(Q .. 'BurriedCatedral.' .. name, 1) end"
    ));
    put(&mut game, 33_560, 32_557, 15);
    let pool = Position::new(33_560, 32_559, 15);
    game.work(29_950, pool);
    was_told(&game, "K'muuh");
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'BurriedCatedral.WordCount') == 4)"
    ));
    assert!(opens(&mut game, cathedral));
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'HauntedHouse.Questline', 3)"
    ));
    for (x, y) in [
        (33_613, 32_515),
        (33_621, 32_520),
        (33_616, 32_520),
        (33_624, 32_515),
    ] {
        let book = Position::new(x, y, 15);
        game.stand_beside(book);
        let top = *game.types_at(book).last().unwrap();
        game.use_at(book, top, UseOn::Itself { window: 1 });
    }
    assert_eq!(game.position(), Position::new(33_640, 32_561, 13));
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'HauntedHouse.Questline') == 4)"
    ));
    quiet(&complaints);
}
