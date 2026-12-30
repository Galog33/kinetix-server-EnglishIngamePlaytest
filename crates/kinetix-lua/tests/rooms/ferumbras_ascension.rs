// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of the Ferumbras' Ascension and the ways to them.

use super::*;
use kinetix_game::CreatureId;

const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";
const HOLY: &str = "COMBAT_HOLYDAMAGE";

const Q: &str = "local Q = 'U10_90.FerumbrasAscension.' ";

fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 40);
    // Nobody falls to what is not being tested.
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

impl Game {
    /// A monster of a name on the tiles around the player.
    pub(super) fn creature_near(&self, name: &str) -> CreatureId {
        let number = self.number(&format!(
            "(function()
                for _, one in ipairs(world.around(me:position(), 1)) do
                    if one:name() == '{name}' then return one:number() end
                end
                error('no {name} near')
            end)()"
        ));
        let number = u32::try_from(number).unwrap();
        self.world.borrow().numbered(number).unwrap()
    }

    /// Uses what the player carries from under the feet.
    fn use_on_creature(&mut self, tool: u16, creature: CreatureId) {
        let here = self.position();
        if !self.types_at(here).contains(&tool) {
            self.lay(tool, 1, here);
        }
        self.use_at(here, tool, UseOn::Creature(creature));
    }

    fn use_here(&mut self, kind: u16) {
        let here = self.position();
        self.lay(kind, 1, here);
        self.use_at(here, kind, UseOn::Itself { window: 1 });
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn gates_lead_on_for_a_while() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Lord of the Lice', 2)");
    game.fight("me:teleport(at(33226, 31478, 12)) assert(me:position() == at(33319, 32318, 13))");
    game.fight("begin('Plagirath', 2)");
    game.hit("Plagirath", 100, PHYSICAL);
    game.fight("me:teleport(at(33174, 31511, 13)) assert(me:position() == at(33204, 31510, 13))");
    game.pass(65);
    game.fight("me:teleport(at(33174, 31511, 13)) assert(me:position() == at(33319, 32318, 13))");
    // The part of the Godbreaker goes one floor up with the player.
    game.fight("me:teleport(at(33204, 31504, 13)) assert(me:give(22182, 1))");
    game.work_on(22_182, Position::new(33_204, 31_503, 13), 22_180);
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Plagirath') == 1) assert(me:position() == at(33204, 31504, 12))"
    ));
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'TheLordOfTheLiceAccess', 0) me:end_boss_wait('The Lord of the Lice')
        begin('The Lord of the Lice', 1)"
    ));
    game.hit("The Lord of the Lice", 100, PHYSICAL);
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'TheLordOfTheLiceAccess') == 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn zamulosh_fights_among_his_copies() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Zamulosh', 2) assert(#world.creatures_named('Zamulosh') == 7)");
    game.fight("me:teleport(at(33636, 32750, 11))");
    stand(&mut game, 21);
    game.fight(
        "assert(me:position():distance(at(33644, 32757, 11)) <= 3, tostring(me:position()))",
    );
    game.fight(
        "local n = 0
        for _, one in ipairs(world.creatures_named('Zamulosh')) do
            if one:max_health() <= 1000 then n = n + 1 one:hurt(100000) end
        end
        assert(n == 5, n) assert(#world.creatures_named('Zamulosh') == 2)",
    );
    stand(&mut game, 12);
    game.fight("assert(#world.creatures_named('Zamulosh') == 7)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn mazoran_lets_the_floor_burn() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Mazoran', 1) only('Mazoran')");
    game.fight(
        "local place = at(33585, 32694, 14)
        local floor = world.tile(place):items()[1]
        floor:set_attribute('action_id', 34200)
        me:set_health(1000000) me:teleport(place) assert(me:health() < 1000000)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_shatterer_is_freed_by_four_levers() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Shatterer', 2)");
    game.hit("The Fettered Shatterer", 50, PHYSICAL);
    game.fight("near(only('The Fettered Shatterer'), 100, 0.1)");
    let levers = [
        (33_385, 32_410),
        (33_403, 32_391),
        (33_430, 32_418),
        (33_410, 32_441),
    ];
    for (x, y) in levers {
        let lever = Position::new(x, y, 14);
        game.stand_beside(lever);
        game.pull(lever);
        assert!(game.types_at(lever).contains(&8_912));
    }
    let chain = Position::new(33_407, 32_416, 14);
    assert!(!game.types_at(chain).contains(&21_289));
    game.fight("near(only('The Shatterer'), 100, 0.1)");
    game.hit("The Shatterer", 200, PHYSICAL);
    game.fight(&format!("{Q} assert(me:quest(Q .. 'TheShatterer') == 1)"));
    stand(&mut game, 61);
    assert!(game.types_at(chain).contains(&21_289));
    assert!(
        game.types_at(Position::new(33_385, 32_410, 14))
            .contains(&8_911)
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn razzagorn_brings_what_blows_up() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Razzagorn', 2) assert(#world.boss_room_of('Razzagorn').region:monsters('Demon') == 4)");
    stand(&mut game, 26);
    game.fight("only('Eruption of Destruction') only('Razzagorn'):set_health(100000)");
    stand(&mut game, 9);
    game.fight(
        "none('Eruption of Destruction') assert(#world.boss_room_of('Razzagorn').region:monsters('Demon') == 5)
        assert(only('Razzagorn'):health() >= 111500)",
    );
    stand(&mut game, 16);
    game.fight("only('Eruption of Destruction'):hurt(100000)");
    stand(&mut game, 8);
    game.fight("assert(#world.boss_room_of('Razzagorn').region:monsters('Demon') == 5)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn ragiaz_hides_in_bones_and_heals() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Ragiaz', 2) assert(#world.creatures_named('Death Dragon') == 4) only('Ragiaz'):set_health(100000)");
    game.fight("world.creatures_named('Death Dragon')[1]:hurt(1000000)");
    stand(&mut game, 2);
    game.fight("assert(#world.creatures_named('Death Dragon') == 4)");
    stand(&mut game, 44);
    game.fight("only('Bone Capsule') none('Ragiaz') ");
    stand(&mut game, 5);
    game.hit("Bone Capsule", 200, PHYSICAL);
    game.fight(
        "none('Bone Capsule') local boss = only('Ragiaz')
        assert(boss:health() >= 105000 and boss:health() < 200000, boss:health())
        assert(boss:position():distance(at(33481, 32334, 13)) <= 1)",
    );
    game.hit("Ragiaz", 100, PHYSICAL);
    game.fight("none('Ragiaz')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn tarbaz_sends_everyone_to_despair() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Tarbaz', 2) assert(#world.creatures_named('Despair') == 4)");
    game.fight("assert(#world.boss_room_of('Tarbaz').region:monsters('Guilt') >= 33)");
    game.hit("Tarbaz", 60, PHYSICAL);
    game.fight(
        "for index = 1, 2 do assert(team[index]:position():distance(at(33453, 32872, 12)) <= 3) end
        me:teleport(at(33510, 32853, 12)) assert(me:position() == at(33459, 32848, 11))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn purified_souls_drive_out_the_devourers() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "begin('Shulgrax', 2) assert(only('Shulgrax'):max_health() == 290000)
        assert(#world.creatures_named('Sin Devourer') == 5 and #world.creatures_named('Damned Soul') == 4)
        local soul = world.creatures_named('Damned Soul')[1]
        local fell_at = soul:position() soul:hurt(10000)
        assert(world.tile(fell_at):item(22698), 'no purified soul')
        me:teleport(me:free_place(world.creatures_named('Sin Devourer')[1]:position(), 1))",
    );
    game.fight(
        "local devourer = world.creatures_named('Sin Devourer')[1]
        victim = devourer:number()",
    );
    let devourer = game.creature_near("Sin Devourer");
    game.use_on_creature(22_698, devourer);
    game.fight("assert(#world.creatures_named('Sin Devourer') == 4)");
    stand(&mut game, 6);
    game.fight(
        "for x = 33470, 33500 do for y = 32770, 32800 do
            assert(not world.tile(at(x, y, 13)):item(22698) or me:position() == at(x, y, 13))
        end end",
    );
    stand(&mut game, 115);
    game.fight("assert(#world.creatures_named('Sin Devourer') == 8)");
    quiet(&complaints);
}

/// Runs something that may `slay` an invader beside a place, telling where.
fn slay(game: &Game, source: &str) {
    game.fight(&format!(
        "local CRYSTALS = {{ {{ 33390, 31467 }}, {{ 33394, 31467 }}, {{ 33398, 31471 }}, {{ 33398, 31475 }},
            {{ 33394, 31479 }}, {{ 33390, 31479 }}, {{ 33386, 31475 }}, {{ 33386, 31471 }} }}
        local function slay(place)
            local one = world.creatures_named('Rift Invader')[1]
            one:teleport(place)
            local there = one:position()
            one:hurt(100000)
            return there
        end
        {source}"
    ));
}

#[test]
#[ignore = "needs the content and the map"]
fn ferumbras_falls_step_by_step() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "begin('Ascending Ferumbras', 2) assert(#world.creatures_named('Rift Invader') == 10)",
    );
    let crystal = Position::new(33_390, 31_468, 14);
    // Away from the crystals nothing counts but the vortex it leaves.
    slay(
        &game,
        "assert(world.tile(slay(at(33383, 31483, 14))):item(20121))",
    );
    game.pass(12);
    game.fight("assert(#world.creatures_named('Rift Invader') == 10)");
    assert!(game.types_at(crystal).contains(&14_955));
    for _ in 0..9 {
        slay(
            &game,
            "for _, c in ipairs(CRYSTALS) do slay(at(c[1], c[2], 14)) end",
        );
        game.pass(4);
        game.fight("for _, one in ipairs(team) do one:set_health(1000000) end");
    }
    assert!(game.types_at(crystal).contains(&14_961));
    game.fight("none('Ascending Ferumbras') assert(#world.creatures_named('Ferumbras Soul Splinter') == 8)");
    game.fight("for _, one in ipairs(world.creatures_named('Ferumbras Soul Splinter')) do one:hurt(1000000) end");
    game.fight(
        "assert(#world.creatures_named('Ferumbras Essence') == 8)
        world.creatures_named('Ferumbras Essence')[1]:hurt(10)",
    );
    game.pass(11);
    slay(
        &game,
        "local there = slay(at(33383, 31483, 14))
        for _, one in ipairs(world.creatures_named('Ferumbras Essence')) do one:teleport(there) end
        none('Ferumbras Essence') only('Destabilized Ferumbras')
        assert(#world.creatures_named('Rift Fragment') == 15)",
    );
    game.hit("Destabilized Ferumbras", 100, HOLY);
    game.fight("none('Destabilized Ferumbras') only('Ferumbras Mortal Shell')");
    game.hit("Ferumbras Mortal Shell", 100, PHYSICAL);
    game.fight("me:teleport(at(33392, 31485, 14)) assert(me:position() == at(33388, 31414, 14))");
    // The reward comes once.
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'Reward', 0) me:teleport(at(33388, 31410, 14))"
    ));
    let chest = Position::new(33_388, 31_409, 14);
    game.use_at(chest, 4_073, UseOn::Itself { window: 1 });
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Reward') == 1) assert(me:carries(22775) == 1)"
    ));
    game.use_at(chest, 4_073, UseOn::Itself { window: 1 });
    game.fight("assert(me:carries(22775) == 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_halls_open_to_who_may() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q}
        for _, part in ipairs({{ 'Razzagorn', 'Ragiaz', 'Zamulosh', 'Mazoran', 'Tarbaz', 'Shulgrax', 'Plagirath' }}) do
            me:set_quest(Q .. part, 0)
        end
        me:set_quest(Q .. 'Access', 0)
        me:teleport(at(33317, 32315, 13)) assert(me:position() == at(33275, 32390, 8))
        me:teleport(at(33275, 32388, 8)) assert(me:position() == at(33275, 32390, 8))
        me:set_quest(Q .. 'Access', 1)
        me:teleport(at(33275, 32388, 8)) assert(me:position() == at(33319, 32317, 13))
        me:teleport(at(33482, 32775, 12)) assert(me:position() == at(33419, 32841, 11))
        me:teleport(at(33676, 32690, 13)) me:teleport(at(33677, 32689, 13)) assert(me:position() == at(33676, 32690, 13))
        for _, part in ipairs({{ 'Razzagorn', 'Ragiaz', 'Zamulosh', 'Mazoran', 'Tarbaz', 'Shulgrax', 'Plagirath' }}) do
            me:set_quest(Q .. part, 1)
        end
        me:teleport(at(33317, 32315, 13)) assert(me:position() == at(33275, 32390, 9))
        me:start_boss_wait('Tarbaz', 60)
        me:teleport(at(33484, 32775, 12)) me:teleport(at(33482, 32775, 12)) assert(me:position() == at(33484, 32775, 12))"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_well_asks_for_four_things() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let (well, statue) = (
        Position::new(33_421, 32_384, 12),
        Position::new(33_415, 32_379, 12),
    );
    let flowers = Position::new(33_392, 32_393, 11);
    game.fight("for _, q in ipairs({ 'Flower', 'Vampire', 'Bone', 'Ring2', 'Ring', 'Statue' }) do me:set_quest('U10_90.FerumbrasAscension.' .. q, 0) end");
    game.stand_beside(flowers);
    game.use_at(flowers, 22_873, UseOn::Itself { window: 1 });
    assert!(game.types_at(flowers).contains(&22_874));
    game.fight("assert(me:carries(3661) == 1)");
    game.pass(31);
    assert!(game.types_at(flowers).contains(&22_873));
    for kind in [3_661, 9_685, 22_158, 22_170] {
        game.stand_beside(well);
        game.work_on(kind, well, 2_096);
    }
    game.fight("for _, q in ipairs({ 'Flower', 'Vampire', 'Bone', 'Ring2' }) do assert(me:quest('U10_90.FerumbrasAscension.' .. q) == 1, q) end");
    let gate = "me:teleport(at(33422, 32376, 12)) me:teleport(at(33422, 32374, 12))";
    game.fight(&format!(
        "me:set_quest('U10_90.FerumbrasAscension.Statue', 0) {gate} assert(me:position() == at(33422, 32376, 12))"
    ));
    game.stand_beside(statue);
    game.use_at(statue, 22_161, UseOn::Itself { window: 1 });
    assert!(game.types_at(statue).contains(&22_163));
    game.stand_beside(well);
    game.use_here(22_160);
    assert!(
        game.types_at(well).contains(&22_168),
        "{:?}",
        game.types_at(well)
    );
    game.fight(&format!(
        "{gate} assert(me:position() == at(33414, 32379, 13))"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn somebody_gets_his_name_back() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} for _, q in ipairs({{ 'FirstDoor', 'ColorLever', 'BoneFluteWall', 'BoneFlute', 'MonsterDoor', 'BasinCounter',
            'TarbazNotes', 'DesperateSoul', 'TarbazDoor' }}) do me:set_quest(Q .. q, 0) end"
    ));
    let use_there = |game: &mut Game, x: u16, y: u16, z: u8, kind: u16| {
        let place = Position::new(x, y, z);
        game.stand_beside(place);
        game.use_at(place, kind, UseOn::Itself { window: 1 });
    };
    use_there(&mut game, 33_451, 32_779, 11, 9_125);
    for x in [33_448, 33_450, 33_452, 33_454] {
        use_there(&mut game, x, 32_804, 10, 9_125);
    }
    game.fight(&format!("{Q} assert(me:quest(Q .. 'FirstDoor') == 1)"));
    use_there(&mut game, 33_482, 32_774, 11, 22_253);
    game.fight(
        "assert(me:carries(22254) == 1) me:set_data('ferumbras-spirit-animal', 1)
        world.monster('Snake', at(33484, 32778, 11))",
    );
    for _ in 0..60 {
        game.fight("for _, one in ipairs(world.around(at(33485, 32778, 11), 8)) do if one:name() == 'Snake' then me:teleport(me:free_place(one:position(), 1)) end end");
        let snake = game.creature_near("Snake");
        if game.number("me:quest('U10_90.FerumbrasAscension.BoneFlute')") == 1 {
            break;
        }
        game.use_on_creature(22_254, snake);
        game.pass(1);
    }
    game.fight(&format!("{Q} assert(me:quest(Q .. 'BoneFlute') == 1)"));
    for (x, y) in [
        (33_487, 32_788),
        (33_487, 32_789),
        (33_487, 32_792),
        (33_487, 32_793),
    ] {
        for x in [x, x + 6] {
            let basin = Position::new(x, y, 11);
            game.stand_beside(basin);
            game.work_on(5_467, basin, 22_875);
            assert!(game.types_at(basin).contains(&22_876));
        }
    }
    use_there(&mut game, 33_493, 32_795, 11, 22_253);
    use_there(&mut game, 33_492, 32_783, 10, 22_252);
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'TarbazNotes') == 2)
        me:teleport(at(33451, 32806, 11))
        local soul = world.monster('Desperate Soul', at(33452, 32808, 11)) soul:teleport(at(33453, 32809, 11))
        assert(not soul:exists()) assert(me:quest(Q .. 'DesperateSoul') == 1)
        local owner = world.npc('...', at(33449, 32805, 11)) me:teleport(me:free_place(owner:position(), 1))"
    ));
    for text in ["hi", "mission", "tevon"] {
        let player = game.player;
        game.world.borrow_mut().address(player, text, true);
        game.engine.settle(game.now);
        game.live(3_000);
    }
    game.fight(&format!("{Q} assert(me:quest(Q .. 'TarbazDoor') == 1)"));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn lonely_creatures_go_home() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!(
        "{Q} for _, q in ipairs({{ 'Roshamuul', 'Grass', 'Mushroom', 'Desert', 'Venom', 'Ice', 'Corrupted', 'Dimension' }}) do
            me:set_quest(Q .. 'Habitats.' .. q, 0) end"
    ));
    let (west, east) = (
        Position::new(33_628, 32_665, 12),
        Position::new(33_631, 32_665, 12),
    );
    let corner = Position::new(33_615, 32_662, 12);
    let across = Position::new(33_638, 32_662, 12);
    let (home, other) = (game.types_at(corner), game.types_at(across));
    game.stand_beside(east);
    game.pull(east);
    game.fight("me:teleport(at(33620, 32666, 12)) only('Lonely Frazzlemaw'):teleport(at(33626, 32665, 12)) none('Lonely Frazzlemaw')");
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Habitats.Roshamuul') <= 0)"
    ));
    assert_eq!(game.types_at(across), home);
    game.stand_beside(west);
    game.pull(west);
    assert_eq!(game.types_at(corner), other);
    game.fight("only('Lonely Deer') me:teleport(me:free_place(at(33640, 32662, 12), 6)) only('Lonely Deer'):teleport(at(33633, 32666, 12)) none('Lonely Deer')");
    game.fight(&format!("{Q} assert(me:quest(Q .. 'Habitats.Grass') == 1)"));
    stand(&mut game, 181);
    assert_eq!(game.types_at(corner), home);
    assert_eq!(game.types_at(across), other);
    game.fight(&format!(
        "{Q} me:teleport(at(33628, 32738, 12)) me:teleport(at(33629, 32739, 12)) assert(me:position() == at(33628, 32738, 12))
        for _, q in ipairs({{ 'Roshamuul', 'Grass', 'Mushroom', 'Desert', 'Venom', 'Ice', 'Corrupted', 'Dimension' }}) do
            me:set_quest(Q .. 'Habitats.' .. q, 1) end
        me:teleport(at(33629, 32739, 12)) assert(me:position() == at(33618, 32620, 10))"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn levers_in_the_lava_have_an_order() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let red = Position::new(33_651, 32_661, 13);
    let blue = Position::new(33_671, 32_638, 13);
    let green = Position::new(33_613, 32_691, 13);
    let ice = Position::new(33_673, 32_688, 13);
    game.fight(&format!(
        "{Q} me:set_quest(Q .. 'Elements.Done', 0) me:teleport(at(33660, 32627, 13))"
    ));
    for lever in [green, red] {
        game.stand_beside(lever);
        game.pull(lever);
    }
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Elements.Done') == 0) assert(me:position():distance(at(33646, 32654, 13)) <= 3)
        me:teleport(at(33660, 32627, 13))"
    ));
    game.pass(1);
    for lever in [green, blue, red, ice] {
        game.stand_beside(lever);
        game.pull(lever);
        game.pass(1);
    }
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'Elements.Done') == 4) me:end_boss_wait('Mazoran')
        me:teleport(at(33677, 32689, 13)) assert(me:position() == at(33593, 32658, 14))"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn roses_tell_the_colours_of_the_tiles() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let lever = Position::new(33_476, 32_700, 14);
    game.stand_beside(lever);
    game.pull(lever);
    game.fight("me:teleport(at(33477, 32701, 14)) me:teleport(at(33477, 32698, 14)) assert(me:position() == at(33477, 32701, 14))");
    let solve = "local roses = 0
        for index = 0, 17 do
            for steps, bed in ipairs({ { 3677, 32685 }, { 3678, 32691 }, { 3676, 32707 } }) do
                if world.tile(at(33455 + index % 6, bed[2] + math.floor(index / 6), 14)):item(bed[1]) then
                    roses = roses + 1
                    for _ = 1, steps do
                        me:teleport(at(33453, 32717, 14))
                        me:teleport(at(33452 + index % 6 * 3, 32721 + math.floor(index / 6) * 3, 14))
                    end
                end
            end
        end
        assert(roses == 9, roses)";
    game.fight(solve);
    game.stand_beside(lever);
    game.pull(lever);
    game.fight("me:end_boss_wait('Shulgrax') me:teleport(at(33477, 32698, 14)) assert(me:position() == at(33436, 32800, 13))");
    stand(&mut game, 602);
    game.fight(
        "me:teleport(at(33477, 32701, 14)) me:teleport(at(33477, 32698, 14)) assert(me:position() == at(33477, 32701, 14))
        for index = 0, 17 do
            assert(world.tile(at(33452 + index % 6 * 3, 32721 + math.floor(index / 6) * 3, 14)):item(22538))
        end",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn what_the_shell_leaves() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(&format!("{Q} me:set_quest(Q .. 'Reward', 0)"));
    game.use_here(22_865);
    game.fight(&format!(
        "{Q} assert(world.tile(me:position()):item(22865)):remove() me:set_quest(Q .. 'Reward', 1)"
    ));
    game.use_here(22_865);
    game.fight(
        "assert(not world.tile(me:position()):item(22865)) assert(me:has_mount('Rift Runner'))",
    );
    quiet(&complaints);
}
