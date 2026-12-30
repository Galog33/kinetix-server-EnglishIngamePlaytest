// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The treasure of the fairies and the laboratory of Dr Merlay.

use super::*;

const HELPERS: &str = "local treasure = include('quests/fairy_treasure')
    local function go(x, y, z) me:teleport(at(x, y, z)) end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
    local function has(name) for _, one in ipairs(me:achievements()) do if one == name or type(one) == 'table' and one.name == name then return end end error('no ' .. name) end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

fn place(x: u16, y: u16, z: u8) -> Position {
    Position { x, y, z }
}

const ITSELF: UseOn = UseOn::Itself { window: 1 };

fn begin() -> (Game, Complaints, DefaultGuard) {
    let mut game = start();
    game.pass(1);
    step(
        &game,
        "me:set_max_health(100000000) me:set_health(100000000) me:hand(2854)",
    );
    let (complaints, guard) = Complaints::listen();
    (game, complaints, guard)
}

#[test]
#[ignore = "needs the content and the map"]
fn teeth_stones_and_a_mosaic_lead_to_the_treasure() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "treasure.set(me, 'Teeth', 1) me:hand(25302, 3)");
    for (stand, drawers, kind, bed, bed_kind) in [
        (
            "32389, 32221, 6",
            place(32_388, 32_221, 6),
            2_472,
            place(32_391, 32_220, 6),
            2_487,
        ),
        (
            "32988, 32062, 5",
            place(32_987, 32_063, 5),
            2_434,
            place(32_987, 32_061, 5),
            2_488,
        ),
        (
            "32323, 31793, 6",
            place(32_322, 31_793, 6),
            2_434,
            place(32_327, 31_795, 6),
            2_488,
        ),
    ] {
        step(&game, &format!("go({stand})"));
        game.use_at(drawers, kind, ITSELF);
        step(
            &game,
            &format!("go({}, {}, {})", bed.x - 1, bed.y + 1, bed.z),
        );
        game.use_with(25_302, bed, bed_kind);
    }
    step(
        &game,
        "carries(25303, 3) carries(25302, 0) assert(treasure.visited_all(me)) treasure.set(me, 'Stones', 1) me:hand(3452) go(32618, 31864, 7)",
    );
    for (x, y, kind) in [
        (32_617, 31_863, 25_448),
        (32_616, 31_864, 25_449),
        (32_619, 31_865, 25_454),
        (32_620, 31_864, 25_456),
        (32_615, 31_866, 25_459),
    ] {
        if x == 32_616 {
            step(&game, "go(32617, 31864, 7)");
        } else if x == 32_619 {
            step(&game, "go(32620, 31866, 7)");
        } else if x == 32_620 {
            step(&game, "go(32619, 31864, 7)");
        } else if x == 32_615 {
            step(&game, "go(32616, 31866, 7)");
        }
        game.use_with(3_452, place(x, y, 7), kind);
    }
    step(
        &game,
        "assert(treasure.has_all(me, 'Scratched', 5), treasure.get(me, 'Scratched')) go(32320, 31701, 7)",
    );
    let agaric = place(32_319, 31_701, 7);
    game.use_at(agaric, 25_385, ITSELF);
    step(
        &game,
        "carries(24947, 0) me:hand(24943) me:hand(24944) me:hand(24945)",
    );
    game.use_at(agaric, 25_385, ITSELF);
    step(
        &game,
        "carries(24947, 1) carries(24943, 0) go(32363, 32416, 7)",
    );
    let mosaic = place(32_364, 32_416, 7);
    game.use_at(mosaic, 25_373, ITSELF);
    game.use_at(mosaic, 25_373, ITSELF);
    step(
        &game,
        "carries(25698, 1) carries(25737, 5) carries(24390, 5)",
    );
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}

#[test]
#[ignore = "needs the content and the map"]
fn rot_elementals_enter_the_laboratory() {
    let (mut game, complaints, _guard) = begin();
    step(&game, "go(33579, 31892, 11) me:hand(21137)");
    let statue = place(33_579, 31_891, 11);
    game.use_at(statue, 21_134, ITSELF);
    step(&game, "is(33579, 31892, 11)");
    let me = game.player;
    game.use_carried(21_137, UseOn::Creature(me));
    game.use_at(statue, 21_134, ITSELF);
    step(
        &game,
        "is(33579, 31890, 11) has('Elementary, My Dear') carries(21137, 0)",
    );
    game.use_at(statue, 21_134, ITSELF);
    step(
        &game,
        "is(33579, 31892, 11) go(33571, 31871, 12) me:hand(21216) me:set_quest('U10_50.OramondQuest.DrMerlay.Mission', 1)",
    );
    game.use_with(21_216, place(33_570, 31_871, 12), 21_147);
    step(
        &game,
        "carries(21142, 1) assert(me:quest('U10_50.OramondQuest.DrMerlay.Pill') == 1)",
    );
    let told = complaints.take();
    assert!(told.is_empty(), "{told}");
}
