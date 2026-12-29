// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The First Dragon: the four trials, the lairs of its descendants, the fight
//! in its hall and the chests of the winners.
use super::*;

const HELPERS: &str = "local B = 'U11_02.TheFirstDragon.'
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
    local function fall(name) for _, one in ipairs(world.creatures_named(name)) do if one:exists() and one:health() > 0 then one:set_immune(false) one:hurt(one:health()) end end end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// The quests that everyone is given come little by little, so they come first.
fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 45);
    step(
        &game,
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

/// Number, place and look of each chest, as the map has them.
const CHESTS: [(u16, u16, u16, u8, u16); 20] = [
    (14_001, 32_809, 32_546, 6, 24_877),
    (14_002, 32_765, 31_019, 9, 24_877),
    (14_003, 32_046, 32_894, 10, 24_877),
    (14_004, 32_808, 31_580, 3, 24_875),
    (14_005, 33_260, 32_228, 10, 24_875),
    (14_006, 33_016, 32_614, 6, 24_875),
    (14_007, 33_054, 32_393, 10, 24_875),
    (14_008, 32_208, 31_849, 10, 24_875),
    (14_009, 32_024, 32_602, 10, 24_875),
    (14_010, 33_224, 31_647, 7, 24_875),
    (14_011, 32_701, 31_458, 5, 24_875),
    (14_012, 32_647, 32_091, 8, 24_875),
    (14_013, 32_577, 31_896, 7, 24_877),
    (14_014, 33_676, 31_753, 6, 24_875),
    (14_015, 32_242, 31_390, 5, 24_877),
    (14_016, 33_613, 31_811, 9, 24_875),
    (14_017, 32_873, 32_900, 9, 24_875),
    (14_018, 32_171, 32_974, 7, 24_875),
    (14_019, 32_960, 31_461, 3, 24_877),
    (14_020, 33_340, 31_411, 7, 24_875),
];
/// Place, look and what comes out of those of the winners.
const REWARDS: [((u16, u16, u8), u16, u16); 3] = [
    ((33_616, 31_015, 13), 2_478, 25_088),
    ((33_617, 31_015, 13), 24_863, 24_390),
    ((33_618, 31_015, 13), 2_478, 25_089),
];

fn fresh() -> Game {
    let game = begin();
    step(
        &game,
        "for _, one in ipairs(team) do for _, name in ipairs({ 'Questline', 'DragonCounter', 'ChestCounter', 'SecretsCounter', 'GelidrazahAccess', 'DesertTile', 'StoneSculptureTile', 'SuntowerTile', 'Horn', 'Scale', 'Bones', 'Tooth', 'AccessCave', 'Feathers' }) do q(name, 0, one) end end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn first_dragons_trials() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    // Power: only counts for who heard of it.
    step(&game, "go(33047, 32714, 3)"); // nobody fights in a temple
    let beside = game.position();
    let dragon = format!(
        "assert(world.monster('Dragon', at({}, {}, {})))",
        beside.x + 1,
        beside.y,
        beside.z
    );
    step(&game, &dragon);
    game.hit("Dragon", 1_000, "COMBAT_DEATHDAMAGE");
    step(
        &game,
        &format!("told(0, 'DragonCounter') q('Questline', 1) {dragon}"),
    );
    game.hit("Dragon", 1_000, "COMBAT_DEATHDAMAGE");
    step(&game, "told(1, 'DragonCounter') q('DragonCounter', 200)");
    // Life: each sacred site once.
    step(
        &game,
        "go(33135, 32652, 7) go(33128, 32654, 7) told(1, 'SecretsCounter') go(32348, 31691, 7) told(2, 'SecretsCounter') go(32697, 31720, 7) told(3, 'SecretsCounter')",
    );
    was_told(&game, "You entered the suntower");
    // The lava asks for all four of what the descendants leave.
    let pool = Position::new(33_047, 32_712, 3);
    step(&game, "go(33047, 32713, 3)");
    game.use_at(pool, 25_160, UseOn::Itself { window: 1 });
    step(&game, "is(33047, 32713, 3)");
    for (done, part) in (1..).zip([24_939, 24_940, 24_941, 24_942]) {
        step(&game, &format!("me:hand({part}, 2)"));
        game.use_with(part, pool, 25_160);
        game.use_with(part, pool, 25_160);
        step(
            &game,
            &format!("told({done}, 'AccessCave') assert(me:carries({part}) == 1)"),
        );
    }
    game.use_at(pool, 25_160, UseOn::Itself { window: 1 });
    step(&game, "is(31994, 32391, 9)");
    game.pass(2);
    game.use_at(
        Position::new(31_994, 32_390, 9),
        25_160,
        UseOn::Itself { window: 1 },
    );
    step(&game, "is(33047, 32713, 3)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn first_dragons_chests() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    step(&game, "assert(me:give(2854, 1))"); // more than one backpack holds
    // Where the map has them.
    let chests: &[(u16, u16, u16, u8, u16)] = &CHESTS;
    for (done, &(unique, x, y, z, chest)) in (1..).zip(chests) {
        let place = Position::new(x, y, z);
        game.stand_beside(place);
        game.pass(2);
        for _ in 0..2 {
            game.use_at(place, chest, UseOn::Itself { window: 1 });
            step(
                &game,
                &format!("assert(q('ChestCounter') == {done}, '{unique}: ' .. q('ChestCounter'))"),
            );
        }
    }
    step(
        &game,
        "assert(me:carries(281) == 2 and me:carries(3035) == 3 and me:carries(3038) == 1)",
    );
    // The winners' own, only after the dragon was spoken to.
    for (x, chest, gives) in REWARDS {
        let place = Position::new(x.0, x.1, x.2);
        game.stand_beside(place);
        game.pass(2);
        step(&game, "q('Feathers', 1)");
        game.use_at(place, chest, UseOn::Itself { window: 1 });
        step(
            &game,
            &format!("assert(me:carries({gives}) == 0) q('Feathers', 2)"),
        );
        game.use_at(place, chest, UseOn::Itself { window: 1 });
        let amount = game.number(&format!("me:carries({gives})"));
        assert!(amount > 0, "{gives}");
        game.use_at(place, chest, UseOn::Itself { window: 1 });
        step(&game, &format!("assert(me:carries({gives}) == {amount})"));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn first_dragons_descendants() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    for (name, trial, enough, door, back) in [
        (
            "Tazhadur",
            "DragonCounter",
            200,
            "33234, 32276, 12",
            "33234, 32278, 12",
        ),
        (
            "Kalyassa",
            "ChestCounter",
            5,
            "33160, 31320, 5",
            "33162, 31320, 5",
        ),
        (
            "Zorvorax",
            "SecretsCounter",
            3,
            "33003, 31593, 11",
            "33002, 31595, 11",
        ),
        (
            "Gelidrazah the Frozen",
            "GelidrazahAccess",
            1,
            "32276, 31367, 4",
            "32278, 31367, 4",
        ),
    ] {
        step(
            &game,
            &format!("q('Questline', 1) q('{trial}', {}) go({door}) assert(#world.boss_room_of('{name}').region:players() == 0) there('{name}', 0) q('{trial}', {enough}) go({back}) go({door})
            assert(#world.boss_room_of('{name}').region:players() == 1, tostring(me:position())) there('{name}', 1)", enough - 1),
        );
        was_told(&game, "You have ten minutes");
        stand(&mut game, 2);
        step(&game, &format!("fall('{name}')"));
        stand(&mut game, 62);
        // The time to take the loot is what is left of the ten minutes.
        step(
            &game,
            &format!("assert(#world.boss_room_of('{name}').region:players() == 1) assert(me:boss_wait_left('{name}') > 0) me:teleport(world.boss_room_of('{name}').portal) is({back}) go({door})
            assert(#world.boss_room_of('{name}').region:players() == 0)"),
        );
        game.pass(2);
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn first_dragons_hall() {
    let mut game = fresh();
    let (complaints, _guard) = Complaints::listen();
    let lever = Position::new(33_583, 30_992, 14);
    step(
        &game,
        "for index, place in ipairs(world.boss_room_of('The First Dragon').places) do if team[index] then team[index]:teleport(place) end end",
    );
    game.pull(lever);
    stand(&mut game, 1);
    step(
        &game,
        "there('Fallen Challenger', 5) there('Unbeatable Dragon', 5) there('The First Dragon', 0) assert(has(3657, 33608, 31022, 14))
        assert(me:boss_wait_left('The First Dragon') > 19 * 3600)
        fall('Fallen Challenger')",
    );
    stand(&mut game, 1);
    // Each flame leads all who step on it to the hall.
    step(
        &game,
        "for index, one in ipairs(team) do one:teleport(at(33592, 31013, 14)) is(33621, 31023, 14, one) end
        fall('Dragon Warden')",
    );
    for round in 0..5 {
        // Five times the spirit, the plant and the bowl.
        step(
            &game,
            "for _, one in ipairs(world.creatures_named('Spirit of Fertility')) do one:vanish() end
            for _, one in ipairs(world.creatures_named('Unbeatable Dragon')) do
                one:set_speed(0)
                -- None may be where the bowl comes.
                if one:position() == at(33613, 31024, 14) then one:teleport(at(33616, 31024, 14)) end
            end
            local spirit = world.monster('Spirit of Fertility', at(33609, 31022, 14)) spirit:teleport(at(33608, 31022, 14))",
        );
        if round == 0 {
            step(
                &game,
                "there('Angry Plant', 1) assert(not has(3657, 33608, 31022, 14)) world.creatures_named('Angry Plant')[1]:teleport(at(33613, 31024, 14)) fall('Angry Plant')",
            );
            stand(&mut game, 1);
            step(&game, "assert(has(2983, 33613, 31024, 14))");
        }
        step(
            &game,
            &format!(
                "local dragon = world.creatures_named('Unbeatable Dragon')[1] dragon:teleport(at(33613, 31024, 14)) there('Unbeatable Dragon', {}) there('Somewhat Beatable', 1) there('Dragon Essence', 0)",
                4 - round
            ),
        );
        stand(&mut game, 1);
        step(&game, "fall('Somewhat Beatable')");
        stand(&mut game, 2);
    }
    step(
        &game,
        "there('Dragon Essence', 6) there('The First Dragon', 0) local one = world.creatures_named('Dragon Essence')[1] one:hurt(one:health())",
    );
    stand(&mut game, 3);
    step(
        &game,
        "there('Dragon Essence', 0) there('The First Dragon', 1) fall('The First Dragon')",
    );
    for _ in 0..4 {
        stand(&mut game, 1);
        step(&game, "fall('The First Dragon')");
    }
    stand(&mut game, 1);
    step(
        &game,
        "there('The First Dragon', 0) for _, one in ipairs(team) do told(1, 'Feathers', one) assert(one:position():distance(at(33617, 31020, 13)) <= 2, tostring(one:position())) end",
    );
    stand(&mut game, 62);
    step(
        &game,
        "assert(not world.boss_room_of('The First Dragon').fight and not has(2983, 33613, 31024, 14) and has(3657, 33608, 31022, 14) and not has(775, 33592, 31013, 14))",
    );
    quiet(&complaints);
}
