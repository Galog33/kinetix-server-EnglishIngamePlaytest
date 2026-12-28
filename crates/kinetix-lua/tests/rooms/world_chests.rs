// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Every chest of the quests: the listed ones and those with the reward in the map.

use super::*;

fn list() -> Vec<Position> {
    let path = crate::common::own_scripts().join("systems/quest-chests/chests.toml");
    let text = std::fs::read_to_string(path).unwrap();
    let places = text
        .lines()
        .filter_map(|line| line.trim().strip_prefix("{ at = ["));
    let places = places.map(|rest| {
        let numbers = rest.split(']').next().unwrap().split(", ");
        let at: Vec<u16> = numbers.map(|it| it.parse().unwrap()).collect();
        Position::new(at[0], at[1], u8::try_from(at[2]).unwrap())
    });
    places.collect()
}

const HELPERS: &str = "local function belongings()
        local all = {}
        local function add(item)
            all[#all + 1] = item
            for _, inside in ipairs(item:contents() or {}) do add(inside) end
        end
        for slot = 1, 10 do local item = me:worn(slot) if item then add(item) end end
        return all
    end
    local function row(number) return system('quest-chests/chests').chests[number] end ";

fn step(game: &Game, source: &str) {
    game.fight(&format!("{HELPERS}{source}"));
}

/// The chest itself, whatever lies on it.
fn chest_at(game: &Game, place: Position) -> u16 {
    let (x, y, z) = (place.x, place.y, place.z);
    let source = format!(
        "(function()
            local found = 0
            for _, item in ipairs(world.tile(world.position({x}, {y}, {z})):items()) do
                if item:is_movable() and (item:action_id() ~= 0 or item:unique_id() ~= 0) then return item:type() end
                if not item:is_movable() then found = item:type() end
            end
            return found
        end)()"
    );
    u16::try_from(game.number(&source)).unwrap()
}

/// With nothing but an empty backpack, strong enough for anything.
fn strip(game: &Game) {
    let world = &game.world;
    let mut world = world.borrow_mut();
    world
        .creature_mut(game.player)
        .unwrap()
        .player_mut()
        .unwrap()
        .capacity = 10_000_000;
    drop(world);
    game.fight(
        "for slot = 1, 10 do local item = me:worn(slot) if item then item:remove(item:count()) end end
        me:hand(2854)",
    );
}

/// Beside it, even where barrels or a lava floor have to be got past first.
fn reach(game: &Game, place: Position) {
    for past_what_blocks in [false, true] {
        for (x, y) in (0..9).map(|n| (n % 3, n / 3)) {
            let beside = Position::new(place.x + x - 1, place.y + y - 1, place.z);
            let is_floor = {
                let world = game.world.borrow();
                let traits = world.traits(beside);
                beside != place && traits.has_ground() && (past_what_blocks || !traits.blocks())
            };
            if !is_floor {
                continue;
            }
            let to = game.world.borrow_mut().teleport(game.player, beside);
            game.engine.settle(game.now);
            // A hole or another chest does not let one stay.
            if to.is_ok() && game.position() == beside {
                return;
            }
        }
    }
    panic!("nowhere to stand beside {place}");
}

fn belongings(game: &Game) -> i64 {
    game.fight(&format!(
        "{HELPERS} me:set_data('test.count', #belongings())"
    ));
    game.number("me:data('test.count')")
}

fn every_fourth(first: usize) {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let list = list();
    assert_eq!(list.len(), 365);
    let mut wrong = Vec::new();
    for (index, &place) in list.iter().enumerate().skip(first).step_by(4) {
        strip(&game);
        step(
            &game,
            &format!(
                "local chest = row({})
            if chest.takes then me:hand(chest.takes) end
            if chest.quest then me:set_quest(chest.quest, chest.from or 0) end",
                index + 1
            ),
        );
        reach(&game, place);
        game.wait(1_000);
        game.told();
        let kind = chest_at(&game, place);
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        let told = game.told();
        if !told.iter().any(|it| it.starts_with("You have found")) {
            wrong.push(format!("{place} {kind}: {told:?}"));
            continue;
        }
        step(&game, &format!(
            "local chest = row({})
            if chest.key then
                assert(me:find(chest.gives[1][1]):action_id() == chest.key, 'the key opens nothing')
            end
            for _, item in ipairs(chest.written and belongings() or {{}}) do
                assert(item:type() ~= chest.gives[1][1] or item:attribute('text'), 'nothing is written on ' .. item:type())
            end",
            index + 1
        ));
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        let told = game.told();
        if !told.iter().any(|it| it.ends_with("is empty.")) {
            wrong.push(format!("{place} again: {told:?}"));
        }
    }
    assert!(wrong.is_empty(), "{wrong:#?}");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_listed_1() {
    every_fourth(0);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_listed_2() {
    every_fourth(1);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_listed_3() {
    every_fourth(2);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_listed_4() {
    every_fourth(3);
}

/// Who chooses one of several, comes too early or has no room.
#[test]
#[ignore = "needs the content and the map"]
fn chests_refuse() {
    let mut game = start();
    // The Annihilator: one of the four.
    let places: Vec<_> = list()
        .into_iter()
        .filter(|it| it.z == 13 && it.y == 31_656)
        .collect();
    assert_eq!(places.len(), 4, "{places:?}");
    for (number, &place) in places.iter().enumerate() {
        reach(&game, place);
        game.wait(1_000);
        game.told();
        let kind = chest_at(&game, place);
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        was_told(
            &game,
            if number == 0 {
                "You have found"
            } else {
                "is empty"
            },
        );
    }
    // The posthorn of a colleague, before the mission.
    reach(&game, Position::new(32_567, 32_024, 6));
    game.told();
    let place = Position::new(32_567, 32_024, 6);
    let kind = chest_at(&game, place);
    game.use_at(place, kind, UseOn::Itself { window: 1 });
    was_told(&game, "is empty");
    // The lamp asks for another lamp.
    let lamp = Position::new(33_094, 32_524, 1);
    game.fight(
        "me:set_quest('U7_4.DjinnWar.EfreetFaction.Mission03', 1) assert(me:carries(3231) == 0)",
    );
    reach(&game, lamp);
    let kind = chest_at(&game, lamp);
    game.use_at(lamp, kind, UseOn::Itself { window: 1 });
    game.fight("assert(me:quest('U7_4.DjinnWar.EfreetFaction.Mission03') == 1 and me:carries(3243) == 0) me:hand(3231)");
    game.use_at(lamp, kind, UseOn::Itself { window: 1 });
    game.fight("assert(me:quest('U7_4.DjinnWar.EfreetFaction.Mission03') == 2 and me:carries(3243) == 1 and me:carries(3231) == 0)");
}

/// The chests whose reward is in the map. Four more belong to the Explorer
/// Society and to the Dangerous Depths.
const FILLED: &[(u16, u16, u8, u16)] = &[
    (31_987, 31_223, 7, 2_469),
    (32_084, 31_062, 10, 2_472),
    (32_231, 31_051, 7, 2_472),
    (32_235, 31_050, 7, 2_482),
    (32_231, 31_054, 7, 2_480),
    (32_235, 31_052, 7, 2_482),
    (32_235, 31_054, 7, 2_482),
    (32_231, 31_058, 7, 2_472),
    (32_235, 31_057, 7, 2_482),
    (32_235, 31_059, 7, 2_482),
    (32_231, 31_061, 7, 2_480),
    (32_235, 31_061, 7, 2_482),
    (32_231, 31_065, 7, 2_472),
    (32_235, 31_064, 7, 2_482),
    (32_235, 31_066, 7, 2_482),
    (32_231, 31_068, 7, 2_480),
    (32_235, 31_068, 7, 2_482),
    (32_027, 31_104, 11, 2_472),
    (32_121, 31_106, 12, 4_024),
    (32_154, 31_116, 9, 2_472),
    (32_216, 31_168, 11, 2_473),
    (32_483, 31_110, 8, 2_523),
    (32_490, 31_192, 10, 4_024),
    (32_015, 31_409, 7, 2_473),
    (32_146, 31_430, 8, 2_473),
    (32_431, 31_235, 8, 2_523),
    (32_601, 31_386, 14, 4_024),
    (32_582, 31_405, 15, 2_472),
    (32_588, 31_406, 14, 4_240),
    (32_549, 31_437, 14, 2_472),
    (32_650, 31_467, 15, 4_024),
    (32_753, 31_456, 1, 2_472),
    (32_754, 31_462, 15, 2_472),
    (32_172, 31_602, 10, 2_472),
    (32_030, 31_688, 8, 2_472),
    (32_546, 31_522, 11, 1_983),
    (32_576, 31_572, 10, 2_473),
    (32_674, 31_610, 8, 2_481),
    (32_059, 31_800, 10, 2_472),
    (32_122, 31_912, 14, 1_983),
    (32_180, 31_930, 11, 2_473),
    (32_053, 31_939, 9, 2_472),
    (32_078, 31_976, 8, 2_472),
    (32_079, 31_976, 8, 2_472),
    (32_091, 31_976, 8, 2_472),
    (32_092, 31_976, 8, 2_472),
    (32_156, 31_954, 13, 1_983),
    (32_367, 31_781, 8, 2_473),
    (32_262, 31_861, 11, 4_240),
    (32_467, 31_970, 5, 2_469),
    (32_649, 31_932, 1, 2_472),
    (32_636, 31_985, 14, 2_469),
    (32_757, 31_953, 9, 2_473),
    (32_757, 31_957, 9, 2_473),
    (32_097, 32_187, 8, 2_473),
    (32_138, 32_171, 3, 2_472),
    (32_311, 32_177, 5, 2_433),
    (32_414, 32_148, 15, 2_434),
    (32_309, 32_209, 8, 2_434),
    (32_309, 32_211, 8, 2_434),
    (32_309, 32_213, 8, 2_434),
    (32_563, 32_115, 4, 2_469),
    (32_059, 32_265, 7, 7_757),
    (32_032, 32_276, 5, 7_757),
    (32_033, 32_278, 8, 7_757),
    (32_067, 32_264, 8, 7_757),
    (32_316, 32_260, 8, 2_472),
    (32_411, 32_460, 6, 28_827),
    (32_436, 32_483, 6, 28_828),
    (32_475, 32_493, 7, 28_827),
    (32_598, 32_380, 10, 2_433),
    (32_093, 32_574, 8, 4_240),
    (32_406, 32_764, 1, 3_990),
    (32_551, 32_652, 10, 2_469),
    (32_643, 32_733, 7, 2_472),
    (33_057, 31_019, 2, 2_472),
    (33_264, 31_130, 7, 2_472),
    (33_247, 31_161, 6, 2_472),
    (33_157, 31_229, 15, 2_480),
    (33_306, 31_125, 9, 2_472),
    (33_009, 31_251, 8, 2_472),
    (32_978, 31_427, 2, 2_472),
    (33_164, 31_257, 10, 2_472),
    (33_215, 31_413, 10, 11_591),
    (33_004, 31_530, 10, 2_469),
    (32_773, 31_582, 11, 4_240),
    (32_804, 31_586, 0, 4_073),
    (32_825, 31_664, 9, 23_736),
    (32_883, 31_686, 10, 21_858),
    (33_167, 31_600, 15, 2_482),
    (33_026, 31_662, 14, 9_253),
    (33_343, 31_610, 1, 2_472),
    (32_939, 31_776, 9, 2_480),
    (32_867, 31_909, 8, 2_472),
    (32_872, 31_958, 11, 2_469),
    (33_143, 31_800, 11, 2_472),
    (33_271, 31_839, 3, 2_433),
    (32_907, 32_012, 6, 2_473),
    (32_902, 32_143, 4, 2_433),
    (32_783, 32_224, 14, 2_469),
    (32_812, 32_232, 11, 2_472),
    (32_814, 32_232, 11, 2_472),
    (32_819, 32_232, 11, 2_472),
    (32_824, 32_232, 11, 2_472),
    (32_826, 32_232, 11, 2_472),
    (32_770, 32_245, 8, 2_434),
    (32_786, 32_254, 8, 2_523),
    (32_835, 32_223, 14, 2_469),
    (32_842, 32_225, 8, 2_472),
    (32_860, 32_249, 9, 4_240),
    (33_231, 32_017, 8, 2_472),
    (33_212, 32_081, 9, 2_472),
    (33_072, 32_169, 2, 2_469),
    (33_078, 32_169, 2, 2_469),
    (33_342, 32_120, 10, 2_472),
    (33_457, 32_073, 8, 2_469),
    (33_468, 32_083, 8, 2_478),
    (33_487, 32_085, 9, 2_478),
    (32_832, 32_277, 10, 5_972),
    (32_850, 32_285, 14, 2_472),
    (32_828, 32_340, 7, 2_472),
    (32_854, 32_325, 11, 5_972),
    (32_815, 32_502, 8, 2_469),
    (33_049, 32_399, 10, 1_983),
    (33_261, 32_444, 12, 2_472),
    (33_053, 32_468, 11, 1_983),
    (33_261, 32_448, 12, 2_480),
    (33_273, 32_470, 11, 2_469),
    (33_305, 32_277, 10, 1_983),
    (33_409, 32_278, 14, 2_472),
    (33_384, 32_323, 12, 1_983),
    (33_393, 32_373, 11, 1_986),
    (33_408, 32_396, 11, 21_818),
    (32_860, 32_516, 11, 2_472),
    (32_970, 32_646, 8, 2_472),
    (32_922, 32_755, 7, 2_472),
    (33_064, 32_529, 5, 2_472),
    (33_064, 32_531, 5, 2_472),
    (33_126, 32_589, 15, 1_994),
    (33_131, 32_661, 7, 2_473),
    (33_145, 32_663, 15, 1_994),
    (33_182, 32_712, 14, 1_994),
    (33_444, 32_605, 11, 2_433),
    (31_981, 32_893, 0, 2_472),
    (32_088, 32_780, 11, 2_472),
    (32_369, 32_795, 10, 2_472),
    (32_935, 32_886, 7, 2_473),
    (32_782, 32_910, 8, 2_469),
    (33_041, 32_772, 14, 1_994),
    (33_235, 32_803, 12, 1_994),
    (33_150, 32_862, 7, 2_472),
    (33_155, 32_840, 6, 2_438),
    (33_174, 32_932, 15, 1_994),
    (33_186, 33_010, 14, 1_994),
    (33_349, 32_825, 14, 1_994),
    (33_449, 32_796, 11, 2_469),
];

fn filled(first: usize) {
    let mut game = start();
    let (complaints, _guard) = Complaints::listen();
    let mut wrong = Vec::new();
    let listed = list();
    for &(x, y, z, kind) in FILLED.iter().skip(first).step_by(3) {
        let place = Position::new(x, y, z);
        if listed.contains(&place) {
            continue; // the mark is from before it was listed
        }
        strip(&game);
        game.fight(
            "for _, name in ipairs({ 'TheThievesGuildQuest.Reward' }) do me:set_quest('U8_2.' .. name, 0) end
            for _, name in ipairs({ 'Greenhorn', 'Scrapper', 'Warlord' }) do me:set_quest('U8_0.BarbarianArena.Reward' .. name, 0) end",
        );
        let before = belongings(&game);
        reach(&game, place);
        game.wait(1_000);
        game.told();
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        let told = game.told();
        if !told.iter().any(|it| it.starts_with("You have found")) || belongings(&game) <= before {
            wrong.push(format!("{place} {kind}: {told:?}"));
            continue;
        }
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        let told = game.told();
        if !told.iter().any(|it| it.ends_with("is empty.")) {
            wrong.push(format!("{place} again: {told:?}"));
        }
    }
    assert!(wrong.is_empty(), "{wrong:#?}");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_filled_1() {
    filled(0);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_filled_2() {
    filled(1);
}

#[test]
#[ignore = "needs the content and the map"]
fn chests_filled_3() {
    filled(2);
}
