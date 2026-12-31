// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What players use every day: liquids, food, plants, tools, instruments,
//! tamed monsters and travels.

use super::*;
use kinetix_core::Tenant;
use kinetix_data::houses::HousePlan;

const HELPERS: &str = "local function carries(kind, amount, filled) local has = me:carries(kind, filled) assert(has == amount, kind .. ' x' .. has) end
    local function here(kind) local item = world.tile(SPOT):item(kind) assert(item, 'no ' .. kind) return item end
    local function gone(kind) assert(not world.tile(SPOT):item(kind), kind .. ' is still there') end
    local function lay(kind, count) return world.create(kind, count or 1, SPOT) end
    local function clear() for _, item in ipairs(world.tile(SPOT):items()) do if item:is_movable() then item:remove(item:count()) end end end
    local function lucky() math.random = function(one, two) if not one then return 0 end return two and one or 1 end end
    local function unlucky() math.random = function(one, two) if not one then return 0.999 end return two or one end end
    local function is(x, y, z) assert(me:position() == at(x, y, z), tostring(me:position())) end ";

struct Bench {
    game: Game,
    spot: Position,
}

impl std::ops::Deref for Bench {
    type Target = Game;
    fn deref(&self) -> &Game {
        &self.game
    }
}

impl std::ops::DerefMut for Bench {
    fn deref_mut(&mut self) -> &mut Game {
        &mut self.game
    }
}

/// The player at a place with a free tile beside it.
fn bench_at(place: Position) -> Bench {
    let game = start();
    {
        let mut world = game.world.borrow_mut();
        let player = world.creature_mut(game.player).unwrap();
        let player = player.player_mut().unwrap();
        player.capacity = 10_000_000;
        player.town = 8; // Thais
    }
    game.place(place);
    let spot = game.free_beside(place).unwrap();
    let bench = Bench { game, spot };
    bench.step(
        "for slot = 1, 10 do local item = me:worn(slot) if item then item:remove(item:count()) end end me:hand(2854)",
    );
    bench
}

/// A meadow south of Thais, where nothing is protected.
fn bench() -> Bench {
    bench_at(Position::new(32_369, 32_300, 7))
}

impl Bench {
    fn step(&self, source: &str) {
        let Position { x, y, z } = self.spot;
        self.game.fight(&format!(
            "local SPOT = world.position({x}, {y}, {z}) {HELPERS}{source}"
        ));
    }

    /// Something carried, on something that lies beside.
    fn apply(&mut self, item: u16, target: u16) {
        let spot = self.spot;
        self.game.use_with(item, spot, target);
    }

    /// Something that lies beside.
    fn touch(&mut self, item: u16) {
        let spot = self.spot;
        self.game.use_at(spot, item, UseOn::Itself { window: 1 });
    }

    /// Something carried, on something else that is carried.
    fn combine(&mut self, item: u16, other: u16) {
        let on = UseOn::Thing {
            spot: Spot::Body(0),
            stack: 0,
            type_id: other,
        };
        self.game.use_carried(item, on);
    }

    /// Something carried, by itself.
    fn open(&mut self, item: u16) {
        self.game.use_carried(item, UseOn::Itself { window: 1 });
    }

    /// Something carried, on a monster of that name.
    fn on_monster(&mut self, item: u16, name: &str) {
        let id = *self
            .game
            .world
            .borrow()
            .creatures_named(name)
            .first()
            .unwrap_or_else(|| panic!("no {name}"));
        self.game.use_carried(item, UseOn::Creature(id));
    }

    /// Puts something new on, or takes off what is worn there.
    fn wear(&mut self, type_id: u16, slot: u8) {
        let here = self.game.position();
        self.game.lay(type_id, 1, here);
        self.shift(type_id, Spot::Tile(here), Spot::Body(slot));
    }

    fn take_off(&mut self, type_id: u16, slot: u8) {
        self.shift(type_id, Spot::Body(slot), Spot::Body(3));
    }

    fn shift(&mut self, type_id: u16, from: Spot, to: Spot) {
        self.game.now += 2_000;
        let stack = match from {
            Spot::Tile(at) => self.game.index_of(at, type_id),
            _ => 0,
        };
        let order = MoveOrder {
            from,
            stack,
            type_id,
            to,
            count: 1,
        };
        let world = &self.game.world;
        world
            .borrow_mut()
            .move_item(self.game.player, order, self.game.now);
        self.game.engine.settle(self.game.now);
    }

    fn achieved(&self, name: &str) {
        let has = format!("assert(Player('Tester'):hasAchievement(\"{name}\"), \"{name}\")");
        self.game.engine.run_old("an achievement", &has).unwrap();
    }
}

const VIAL: u16 = 2_874;

#[test]
#[ignore = "needs the content and the map"]
fn liquids() {
    let mut bench = bench();
    let me = bench.player;
    // Drinking.
    bench.step("me:hand(2874, 1, 1) me:hurt(80) me:hand(2874, 1, 11)");
    bench.step("while me:take(2874, 1, 11) do end carries(2874, 1, 1)");
    bench.use_carried(VIAL, UseOn::Creature(me));
    bench.step("carries(2874, 1, 0)");
    bench.use_carried(VIAL, UseOn::Creature(me));
    was_told(&bench, "It is empty.");
    // From a barrel of water into the vial, and out on the ground.
    bench.step("lay(2873, 9)");
    bench.apply(VIAL, 2_873);
    bench.step("carries(2874, 1, 9) assert(here(2873):count() == 0)");
    bench.apply(VIAL, 2_873);
    bench.step("carries(2874, 1, 0) assert(here(2873):count() == 9) clear() lay(26076)");
    bench.apply(VIAL, 26_076);
    was_told(&bench, "It is empty.");
    bench.step("me:take(2874, 1, 0) me:hand(2874, 1, 1)");
    bench.apply(VIAL, 26_076);
    bench.step(
        "carries(2874, 1, 0) here(26077) here(26077):remove() me:take(2874, 1, 0) me:hand(2874, 1, 5)",
    );
    let spot = bench.spot;
    let ground = bench.types_at(spot)[0];
    bench.apply(VIAL, ground);
    bench.step("carries(2874, 1, 0) assert(here(2886):count() == 5)");
}

#[test]
#[ignore = "needs the content and the map"]
fn liquids_open_the_altar_and_the_crypt() {
    let altar = Position::new(33_207, 32_537, 6);
    let mut bench = bench_at(Position::new(33_208, 32_538, 6));
    bench.spot = altar;
    let top = *bench.types_at(altar).last().unwrap();
    bench.step("me:hand(2874, 1, 1) world.create(5858, 1, at(33205, 32537, 6))");
    bench.step("assert(world.tile(at(33206, 32536, 6)):item(1085), 'no wall')");
    bench.apply(VIAL, top);
    bench.step(
        "assert(world.tile(at(33206, 32536, 6)):item(7181), 'still closed') carries(2874, 1, 0)",
    );

    // The gravestone with that mark.
    bench.step("me:take(2874, 1, 0) me:hand(2874, 1, 5) me:teleport(at(32369, 32300, 7))");
    let here = Position::new(32_369, 32_300, 7);
    bench.spot = bench.free_beside(here).unwrap();
    bench.step("lay(1967):set_attribute('action_id', 2023)");
    bench.apply(VIAL, 1_967);
    bench.step("is(32791, 32332, 10) carries(2874, 1, 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn cooking() {
    let mut bench = bench();
    bench.step(
        "me:give(3603, 3) me:hand(2874, 1, 1) me:give(133) me:give(3605) me:give(5466) me:give(3464)",
    );
    bench.combine(3_603, VIAL);
    bench.step("carries(3604, 1) carries(3603, 2) carries(2874, 1, 0) me:take(2874, 1, 0) me:hand(2874, 1, 9)");
    bench.combine(3_603, VIAL);
    bench.combine(3_603, 133);
    bench.step("carries(6276, 1) carries(8195, 1) carries(3603, 0) carries(133, 0)");
    bench.combine(3_605, 5_466);
    bench.combine(6_276, 3_464);
    bench.step(
        "carries(12802, 1) carries(3605, 0) carries(5466, 0) carries(8020, 1) carries(3464, 0)",
    );
    bench.step("world.create(2535, 1, SPOT)");
    for dough in [3_604, 8_195, 8_020] {
        bench.apply(dough, 2_535);
    }
    bench.step("carries(3600, 2) carries(3598, 12) carries(3464, 1) carries(3604, 0) here(2535):remove() lay(1943) me:give(3605)");
    bench.apply(3_605, 1_943);
    bench.step("carries(3603, 1) carries(3605, 0)");
}

#[test]
#[ignore = "needs the content and the map"]
fn flower_pots() {
    const CAN: u16 = 650;
    let mut bench = bench();
    bench.step("me:give(650) me:give(13844) lay(330) lucky()");
    bench.apply(CAN, 330);
    bench.step("here(316)");
    bench.apply(CAN, 316);
    was_told(&bench, "Your plant doesn't need water.");
    bench.step("here(316):become(324)");
    for (dry, wet) in [(324, 321), (329, 331), (332, 339), (340, 339), (325, 331)] {
        bench.step(&format!("clear() lay({dry})"));
        bench.apply(CAN, dry);
        bench.step(&format!("here({wet})"));
    }
    bench.step("clear() lay(339)");
    bench.apply(13_844, 339);
    bench.step("here(14033) carries(13844, 0)");
    bench.achieved("Preservationist");
}

#[test]
#[ignore = "needs the content and the map"]
fn furniture() {
    let mut bench = bench();
    for kit in [2_775, 37_562, 22_737] {
        bench.step(&format!("lay({kit})"));
        bench.touch(kit);
        was_told(&bench, "only inside a house");
        bench.step(&format!("here({kit}):remove()"));
    }
    // The hut behind the door of Alai Flats, Flat 01.
    bench.world.borrow_mut().load_houses(vec![HousePlan {
        id: 2_881,
        name: "Alai Flats, Flat 01".into(),
        entry: Position::new(32_377, 32_256, 7),
        ..HousePlan::default()
    }]);
    let character = {
        let world = bench.world.borrow();
        let player = world.creature(bench.player).unwrap();
        player.player().unwrap().character
    };
    let owner = Tenant {
        character,
        account: 1,
        name: "Tester".into(),
    };
    let world = &bench.world;
    world.borrow_mut().set_house_owner(2_881, Some(owner));
    let free = |at| bench.world.borrow().house_at(at).is_some() && bench.types_at(at).len() == 1;
    let inside = (0..400).map(|n| Position::new(32_367 + n % 20, 32_250 + n / 20, 7));
    let inside = { inside }
        .find(|&at| free(at) && free(Position::new(at.x + 1, at.y, at.z)))
        .unwrap();
    bench.game.place(inside);
    bench.spot = Position::new(inside.x + 1, inside.y, 7);
    bench.step("lay(2775)");
    bench.touch(2_775);
    bench.step("gone(2775) here(23398):remove() lay(37562)");
    bench.touch(37_562);
    bench.step("gone(37562) here(37547):remove() lay(22737, 2)");
    bench.touch(22_737);
    bench.step("here(22736) assert(here(22737):count() == 1)");
    // The second one goes over the first, and each is rolled up by itself.
    bench.touch(22_737);
    bench.step("here(22736) gone(22737)");
    bench.touch(22_736);
    bench.step("here(22736) here(22737):remove()");
    bench.touch(22_736);
    bench.step("here(22737) gone(22736)");
}

#[test]
#[ignore = "needs the content and the map"]
fn surprises_and_toys() {
    let mut bench = bench();
    // Every bag gives something it has, and only one bag is used up.
    for bag in [
        6_570, 6_571, 14_751, 14_759, 21_203, 12_045, 6_506, 6_507, 6_508, 39_704, 39_705, 39_706,
        39_710, 37_457, 37_461, 37_462, 37_463, 37_465, 37_466, 37_467, 37_468, 37_469, 37_614,
        12_413, 14_172, 15_698, 21_333, 21_334, 22_763, 23_509, 26_186, 27_654,
    ] {
        bench.step(&format!("me:give({bag}, 1) unlucky()"));
        bench.open(bag);
        bench.step(&format!(
            "carries({bag}, 0) local pack, found = me:worn(3), 0 for slot = 1, 10 do local item = me:worn(slot)
             if item and item ~= pack then found = found + 1 item:remove(item:count()) end end
             for _, item in ipairs(pack:contents()) do found = found + 1 item:remove(item:count()) end
             assert(found > 0, 'nothing in {bag}')"
        ));
    }
    bench.step("me:give(20264)");
    bench.open(20_264);
    bench.step("carries(20264, 1) me:take(20264) me:give(8853) me:give(5080) me:give(6576) me:give(906) me:give(2995) lucky()");
    bench.open(8_853);
    bench.step("carries(8853, 0)");
    bench.open(5_080);
    bench.step("carries(5080, 0) carries(6568, 1)");
    bench.open(6_576);
    bench.open(906);
    bench.step("carries(906, 0) carries(6576, 0)");
    bench.achieved("Joke's on You");
    // The birdcage, once in a thousand.
    bench.step("lay(2976)");
    bench.touch(2_976);
    bench.step("here(2975)");
    bench.achieved("Oops");
    // A rocket flies after ten seconds.
    bench.step("clear() lay(37454)");
    bench.touch(37_454);
    bench.step("gone(37454)");
    bench.live(11_000);
    bench.step("assert(#world.tile(SPOT):items() <= 1, 'it is still there')");
}

#[test]
#[ignore = "needs the content and the map"]
fn knives_stakes_and_squeezers() {
    let mut bench = bench();
    bench.step("me:give(5908) me:give(5942) me:give(5865) lucky() lay(4011)");
    bench.apply(5_908, 4_011);
    bench.step("here(4012) carries(5878, 1) clear() lay(4097)");
    bench.apply(5_942, 4_097);
    bench.step("here(4098) carries(5906, 1) clear() lay(4137) unlucky()");
    bench.apply(5_942, 4_137);
    bench.step("here(4138) carries(5905, 0) clear() lucky() lay(4173)");
    bench.apply(5_908, 4_173);
    bench.step("carries(12172, 1) clear() lay(7441)");
    for next in [7_442, 7_444, 7_445, 7_446] {
        let now = [
            (7_442, 7_441),
            (7_444, 7_442),
            (7_445, 7_444),
            (7_446, 7_445),
        ];
        let now = now.iter().find(|it| it.0 == next).unwrap().1;
        bench.apply(5_908, now);
        bench.step(&format!("here({next})"));
    }
    bench.achieved("Ice Sculptor");
    bench.step("clear() unlucky() lay(10426)");
    bench.apply(5_908, 10_426);
    bench.step("gone(10426) carries(10429, 1) assert(me:find(10429):attribute('description'):find('Tester'))");
    bench.achieved("Marblelous");
    // Juice.
    bench.step("me:give(3585, 2) me:give(3589)");
    bench.combine(5_865, 3_585);
    was_told(&bench, "You need an empty vial.");
    bench.step("carries(3585, 2) me:hand(2874, 1, 0) me:hand(2874, 1, 0)");
    bench.combine(5_865, 3_585);
    bench.combine(5_865, 3_589);
    bench.step("carries(3585, 1) carries(3589, 0) carries(2874, 1, 14) carries(2874, 1, 15)");
}

#[test]
#[ignore = "needs the content and the map"]
fn fishing() {
    let mut bench = bench();
    bench.step("me:give(3483) me:give(9306) me:give(3492, 5) me:give(953, 5) lucky() lay(629)");
    bench.apply(3_483, 629);
    bench.step("carries(3578, 1) carries(3492, 4)");
    bench.apply(3_483, 629);
    bench.step("carries(3578, 1) carries(3492, 4)");
    bench.later(2_300);
    bench.apply(9_306, 629);
    bench.step("carries(9307, 1) carries(953, 4) here(629):become(13988)");
    bench.later(2_300);
    bench.apply(3_483, 13_988);
    bench.step("here(13989) carries(13992, 1) carries(3492, 3) here(13989):become(7236)");
    bench.apply(3_483, 7_236);
    bench.step("here(7237) carries(3578, 2) carries(3492, 2) here(7237):become(9582) unlucky()");
    bench.apply(3_483, 9_582);
    bench.step("here(9583) carries(9303, 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn every_monster_is_tamed() {
    // The foxmouse is not among the monsters yet.
    let tamed = [
        (5_907, "Bear", "Bearbaiting"),
        (12_260, "Boar", "Pig-Headed"),
        (12_304, "Undead Cavebear", "Out of the Stone Age"),
        (12_306, "Midnight Panther", "Starless Night"),
        (12_307, "Draptor", "Scales and Tail"),
        (12_308, "Black Sheep", "Little Ball of Wool"),
        (12_311, "Terror Bird", "Pecking Order"),
        (12_318, "Crustacea Gigantica", "Fried Shrimp"),
        (12_320, "Wailing Widow", "Spin-Off"),
        (12_509, "Sandstone Scorpion", "Golden Sands"),
        (12_519, "Slug", "Slugging Around"),
        (12_546, "Dromedary", "Fata Morgana"),
        (12_547, "Crystal Wolf", "The Right Tone"),
        (12_548, "Donkey", "Loyal Lad"),
        (12_549, "Panda", "Chequered Teddy"),
        (12_550, "Enraged White Deer", "Friend of Elves"),
        (12_802, "Wild Horse", "Lucky Horseshoe"),
        (14_142, "Manta Ray", "Beneath the Sea"),
        (14_143, "Ladybug", "Lovely Dots"),
        (16_153, "Ironblight", "Magnetised"),
        (16_154, "Magma Crawler", "Way to Hell"),
        (16_155, "Dragonling", "Dragon Mimicry"),
        (16_251, "Modified Gnarlhound", "Mind the Dog!"),
        (17_858, "Water Buffalo", "Swamp Beast"),
        (19_136, "Gravedigger", "Blacknailed"),
        (20_274, "Shock Head", "Personal Nightmare"),
        (21_186, "Walker", "Gear Up"),
        (21_439, "Noble Lion", "Lion King"),
        (24_960, "Stone Rhino", "Rhino Rider"),
        (27_605, "Mole", "Up the Molehill"),
        (28_791, "Flying Book", "Bibliomaniac"),
        (30_170, "Lacewing Moth", "Lacewing Catcher"),
        (30_171, "Hibernal Moth", "Moth Whisperer"),
        (31_576, "Gryphon", "Gryphon Rider"),
        (34_258, "White Lion", "Well Roared, Lion!"),
    ];
    let mut bench = bench();
    bench.step("lucky()");
    let mut wrong = Vec::new();
    for (item, monster, achievement) in tamed {
        bench.step(&format!(
            "me:give({item}) assert(world.monster(\"{monster}\", SPOT), \"no {monster}\")"
        ));
        if item == 31_576 {
            bench.on_monster(item, monster);
            was_told(&bench, "You have to look more like one of them.");
            bench.wear(31_369, 1);
        }
        bench.on_monster(item, monster);
        let left = bench.world.borrow().creatures_named(monster).len();
        let kept = bench.carried(item);
        if left != 0 || kept != 0 {
            wrong.push(format!(
                "{monster}: {left} left, {kept} kept: {:?}",
                bench.told()
            ));
            continue;
        }
        bench.achieved(achievement);
    }
    assert!(wrong.is_empty(), "{wrong:#?}");
}

#[test]
#[ignore = "needs the content and the map"]
fn taming_fails_and_machines_start() {
    let mut bench = bench();
    // The three ways it goes wrong: away, broken and nothing.
    for (way, left, kept) in [(50, 0, 1), (55, 1, 0), (56, 1, 1)] {
        bench.step(&format!(
            "me:give(5907) world.monster('Bear', SPOT)
             math.random = function(one) return one == 100 and 100 or {way} end"
        ));
        bench.on_monster(5_907, "Bear");
        assert_eq!(
            bench.world.borrow().creatures_named("Bear").len(),
            left,
            "{way}"
        );
        assert_eq!(bench.carried(5_907), kept, "{way}");
        bench.step("me:take(5907) for _, bear in ipairs(world.creatures_named('Bear')) do bear:vanish() end");
    }
    // The rune only rests.
    bench.step(
        "me:give(24960) world.monster('Stone Rhino', SPOT) math.random = function(one) return one == 100 and 100 or 1 end",
    );
    bench.on_monster(24_960, "Stone Rhino");
    bench.step("carries(25059, 1) for _, one in ipairs(world.creatures_named('Stone Rhino')) do one:vanish() end lucky()");
    for (key, machine, achievement, stays) in [
        (12_305, 12_319, "Knock on Wood", true),
        (12_801, 12_800, "Stuntman", true),
        (37_397, 37_398, "Engine Driver", false),
    ] {
        bench.step(&format!("me:give({key}) lay({machine})"));
        bench.apply(key, machine);
        bench.achieved(achievement);
        assert_eq!(bench.carried(key), 0);
        let spot = bench.spot;
        assert_eq!(bench.types_at(spot).contains(&machine), stays);
        bench.step(&format!(
            "local it = world.tile(SPOT):item({machine}) if it then it:remove() end"
        ));
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn the_ring_of_ending() {
    let mut bench = bench();
    bench.step("me:give(20208, 3) lay(12737)");
    bench.apply(20_208, 12_737);
    was_told(&bench, "You have to wear the ring.");
    // Whole again after ninety seconds.
    bench.step("lucky() here(12737):remove()");
    bench.wear(12_737, 9);
    let worn = |bench: &mut Bench, type_id| {
        bench.game.use_carried(
            20_208,
            UseOn::Thing {
                spot: Spot::Body(9),
                stack: 0,
                type_id,
            },
        );
    };
    worn(&mut bench, 12_737);
    bench.step("assert(me:worn(9):type() == 20209) carries(20208, 2)");
    bench.pass(91);
    bench.step("assert(me:worn(9):type() == 20182, me:worn(9):type()) me:worn(9):remove()");
    bench.wear(12_737, 9);
    // Taken off in time: both parts are back.
    worn(&mut bench, 12_737);
    bench.pass(15);
    bench.step("carries(20208, 1)");
    bench.take_off(20_209, 9);
    bench.pass(2);
    bench.step("carries(20208, 2) carries(12737, 1) unlucky()");
    bench.wear(12_737, 9);
    // Or it kills.
    worn(&mut bench, 12_737);
    bench.pass(91);
    was_told(&bench, "You die.");
}

#[test]
#[ignore = "needs the content and the map"]
fn travels_instruments_and_shrines() {
    let mut bench = bench();
    bench.step("me:give(25718, 2) me:give(16277) me:give(2949)");
    bench.open(16_277);
    was_told(&bench, "center of a temple");
    bench.open(25_718);
    bench.step("carries(25718, 1) assert(me:position() == world.town(me:town()).temple) me:teleport(at(32369, 32241, 7))");
    bench.open(16_277);
    bench.step("is(32210, 32300, 6) assert(me:quest('U9_80.AdventurersGuild.Stone') == 8) carries(16277, 1)");
    // Edala listens once a day.
    bench.step("me:teleport(at(32697, 31718, 2))");
    bench.open(2_949);
    bench.step("assert(me:storage(52120) == 1 and me:storage(52122) == 1)");
    bench.open(2_949);
    bench.step("assert(me:storage(52120) == 1) me:set_storage(52122, 0)");
    bench.open(2_949);
    bench.step("assert(me:storage(52120) == 1)");
    bench.later(86_500);
    bench.open(2_949);
    bench.step("assert(me:storage(52120) == 2)");
    // The scroll, the etcher and a sword.
    bench.step("me:give(51443) me:give(3264)");
    bench.combine(51_443, 3_264);
    was_told(&bench, "This item has no imbuements to clear.");
    bench.step("carries(51443, 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_exhibition_of_thais() {
    let mut game = start();
    game.place(Position::new(32_399, 32_210, 9));
    let lever = Position::new(32_399, 32_209, 9);
    game.use_at(lever, 2_772, UseOn::Itself { window: 1 });
    assert!(game.types_at(lever).contains(&2_773));
    assert!(!game.told().is_empty());
    game.live(7_000);
    assert!(game.types_at(lever).contains(&2_772));
}

#[test]
#[ignore = "needs the content and the map"]
fn tools_of_quests() {
    let mut bench = bench();
    bench.step("lucky() me:give(27270) me:give(27261) me:give(27262)");
    bench.combine(27_270, 27_261);
    bench.combine(27_270, 27_262);
    bench.step("carries(27264, 1) carries(27263, 1)");
    // Ties, juice of the sun fruit, clay.
    bench.step("me:give(3461) me:give(5901) me:give(3452) me:give(5908) me:give(11339)");
    bench.combine(3_461, 5_901);
    bench.combine(5_908, 11_339);
    bench.step("carries(9114, 1) carries(5901, 0) carries(11339, 0) lay(11366)");
    bench.apply(3_452, 11_366);
    bench.step("carries(11329, 1)");
    // The parrot's nest.
    bench.step("here(11366):remove() lay(6094) me:set_quest('U7_8.TheShatteredIsles.TheGovernorDaughter', 1)");
    bench.apply(3_452, 6_094);
    bench.step("assert(world.tile(SPOT:offset(1, 0)):item(6093), 'no ring') assert(me:quest('U7_8.TheShatteredIsles.TheGovernorDaughter') == 2) here(6094):remove()");
    // The lucky charm.
    bench.step("me:give(12171) me:give(12172) me:set_quest('U8_7.RottinWoodAndTheMarriedMen.Mission03', 1)");
    bench.combine(12_171, 12_172);
    bench.step("carries(12173, 1) carries(12171, 0) carries(12172, 0)");
    // The almanach of Rabaz.
    bench.step("me:give(11699) me:set_quest('U8_6.AnInterestInBotany.Questline', 1) lay(10735)");
    bench.apply(5_908, 10_735);
    bench.step("assert(me:quest('U8_6.AnInterestInBotany.Questline') == 2) here(10735):remove() lay(10697)");
    bench.apply(5_908, 10_697);
    bench.step("assert(me:quest('U8_6.AnInterestInBotany.Questline') == 3) here(10697):remove()");
    // The falcon shield.
    bench.step("me:give(28721) me:give(28824) me:give(28821) me:teleport(at(33364, 31343, 7))");
    let anvil = Position::new(33_363, 31_342, 7);
    let top = *bench.types_at(anvil).last().unwrap();
    bench.game.use_with(28_721, anvil, top);
    bench.step("carries(28722, 1) carries(28721, 0) carries(28821, 0) carries(28824, 1)");
}

#[test]
#[ignore = "needs the content and the map"]
fn the_vase_of_the_thieves() {
    const PICK: u16 = 7_889;
    let chest = Position::new(32_337, 31_812, 6);
    let mut bench = bench_at(Position::new(32_337, 31_813, 6));
    let mission = "U8_2.TheThievesGuildQuest.Mission02";
    bench.step(&format!(
        "me:give({PICK}, 2) me:set_quest('{mission}', 1) unlucky()"
    ));
    bench.game.use_with(PICK, chest, 7_892);
    was_told(&bench, "Your lock pick broke.");
    bench.step(&format!("carries({PICK}, 1) carries(227, 0) lucky()"));
    bench.game.use_with(PICK, chest, 7_892);
    bench.step(&format!(
        "carries({PICK}, 1) carries(227, 1) assert(me:quest('{mission}') == 2)"
    ));
}
