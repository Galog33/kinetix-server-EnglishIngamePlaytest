// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of Cults of Tibia and the way to them.

use kinetix_core::{ItemPlace, StoredItem};

use super::*;

const RUBBISH_AMULET: u16 = 25_296;
const GLOWING_AMULET: u16 = 25_297;
const GOLD: u16 = 3_031;
const ICE: &str = "COMBAT_ICEDAMAGE";

/// Tester has not begun any of it.
fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 40);
    game.fight(
        "for _, name in ipairs({ 'Barkless.Mission', 'Barkless.Tar', 'Barkless.Sulphur', 'Barkless.Ice', 'Barkless.Objects',
            'Barkless.Temp', 'Misguided.Mission', 'Misguided.Exorcisms', 'Humans.Mission', 'Humans.Decaying',
            'Humans.Vaporized', 'Orcs.Mission', 'Orcs.LookType', 'Minotaurs.Mission', 'Life.Mission', 'FinalBoss.Mission' }) do
            me:set_quest('U11_40.CultsOfTibia.' .. name, 0)
        end",
    );
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn leiden_falls_to_spirits_and_healing() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Ravenous Hunger') near(only('Leiden'), 50)");
    game.hit("Leiden", 10, FIRE);
    game.fight("near(only('Leiden'), 60) none('Liquor Spirit')");
    game.hit("Wine Cask", 20, FIRE);
    game.fight("near(only('Wine Cask'), 100) only('Liquor Spirit'):teleport(only('Leiden'):position():offset(1, 0))");
    game.hit("Liquor Spirit", 50, FIRE);
    // The first blow heals it by 3300 when it is a critical one.
    game.fight(
        "none('Liquor Spirit')
        local health = only('Leiden'):health()
        assert(health <= 18300 - 3000 and health >= 18000 - 6000, health)",
    );
    // Healing is what hurts it.
    let heal = "for _, one in ipairs(Game.getSpectators(Player('Tester'):getPosition(), false, false, 30, 30, 30, 30)) do
            if one:getName() == 'Leiden' then doTargetCombatHealth(Player('Tester'), one, COMBAT_HEALING, 5000, 5000) end
        end";
    game.engine.run_old("a cure", heal).unwrap();
    game.fight("assert(only('Leiden'):health() <= 10000, only('Leiden'):health()) only('Leiden'):hurt(30000)");
    game.wait(100);
    game.fight("none('Leiden') only('Ravenous Hunger')");
    game.hit("Ravenous Hunger", 150, FIRE);
    game.fight("assert(me:quest('U11_40.CultsOfTibia.Barkless.Mission') == 6)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_malice_comes_once_its_servants_fell() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Essence of Malice') none('Essence Of Malice') assert(#world.creatures_named('Destroyed Pillar') == 0)");
    for (servant, pillar) in [
        ("Eshtaba The Conjurer", "Pillar Of Summoning"),
        ("Malkhar Deathbringer", "Pillar Of Death"),
        ("Eliz The Unyielding", "Pillar Of Protection"),
        ("Mezlon The Defiler", "Pillar Of Healing"),
        ("Dorokoll The Mystic", "Pillar Of Draining"),
    ] {
        game.fight("none('Essence Of Malice')");
        let safe = format!(
            "local one = only(\"{servant}\") assert(one:health() == one:max_health(), one:health())"
        );
        game.hit(servant, 50, ICE);
        game.fight(&safe);
        game.fight(&format!("only(\"{pillar}\"):hurt(30000)"));
        game.pass(1);
        game.hit(servant, 200, ICE);
        game.fight(&format!("none(\"{servant}\")"));
    }
    game.pass(1);
    game.fight("only('Essence Of Malice') assert(#world.creatures_named('Destroyed Pillar') == 5)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_hermit_is_hurt_only_while_clean() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Souldespoiler')");
    game.pass(1);
    game.hit("The Sinister Hermit", 50, FIRE);
    game.fight("near(only('The Sinister Hermit'), 100)");
    let onto_geyser = "local hermit, found = only('The Sinister Hermit'), false
        for x = -15, 15 do for y = -15, 15 do
            local place = hermit:position():offset(x, y)
            local tile = world.tile(place)
            if not found and tile and tile:item(25510) then hermit:teleport(place) found = true end
        end end
        assert(found, 'no geyser')";
    game.pass(14);
    game.fight(onto_geyser);
    game.pass(2);
    game.hit("The Sinister Hermit", 30, FIRE);
    game.fight(
        "assert(only('The Sinister Hermit'):health() < only('The Sinister Hermit'):max_health())
        assert(#world.creatures_named('Vermin Swarm') >= 1)
        only('The Sinister Hermit'):hurt(1000000)",
    );
    game.wait(100);
    game.fight("none('The Sinister Hermit') only('The Souldespoiler'):hurt(300000)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_crystals_break_the_armor_of_the_voidborn() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "begin('The Armored Voidborn') assert(#world.creatures_named('Containment Crystal') == 0)",
    );
    game.fight("only('Containment Machine'):hurt(1000000)");
    game.fight(
        "assert(#world.creatures_named('Containment Crystal') == 4)
        assert(not world.tile(at(33135, 31856, 15)):item(6116))
        local boss = only('The Armored Voidborn')
        for _, one in ipairs(world.creatures_named('Containment Crystal')) do
            if one:position() ~= at(33133, 31856, 15) then one:hurt(30000) end
        end
        boss:teleport(at(33135, 31858, 15))",
    );
    game.fight("me:set_data('test.before', only('The Armored Voidborn'):health())");
    game.hit("Containment Crystal", 3, FIRE);
    game.fight(
        "local lost = me:data('test.before') - only('The Armored Voidborn'):health()
        assert(lost >= 6000 and lost <= 7500, lost)
        assert(#world.creatures_named('Voidshard') == 2)
        only('The Armored Voidborn'):hurt(1000000)",
    );
    game.wait(100);
    game.fight("only('The Unarmored Voidborn')");
    game.hit("The Unarmored Voidborn", 150, FIRE);
    game.fight("assert(me:quest('U11_40.CultsOfTibia.Orcs.Mission') == 2)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_sandking_hides_and_becomes_three() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Sandking')");
    for mark in [84, 67] {
        game.hit("The Sandking", 60, FIRE);
        game.fight("none('The Sandking') assert(#world.creatures_named('Sand Vortex') == 4)");
        for _ in 0..9 {
            game.fight("only('Sand Brood'):hurt(3000)");
            stand(&mut game, 5);
        }
        game.fight(&format!(
            "near(only('The Sandking'), {mark}) none('Sand Vortex')"
        ));
    }
    game.hit("The Sandking", 60, FIRE);
    game.fight("assert(#world.creatures_named('The Sandking') == 3)");
    game.hit("The Sandking", 20, FIRE);
    game.fight(
        "for _, king in ipairs(world.creatures_named('The Sandking')) do near(king, 30, 5) end",
    );
    stand(&mut game, 16);
    game.fight(
        "only('Enraged Sand Brood') assert(me:quest('U11_40.CultsOfTibia.Life.Mission') == 0)",
    );
    game.hit("The Sandking", 60, FIRE);
    game.pass(2);
    game.fight(
        "local king = only('The Sandking') near(king, 50)
        local corpse = world.create(6023, 1, king:position():offset(0, 1))
        king:teleport(king:position():offset(0, 1))
        -- Others of the brood may have fallen on the same spot.
        local eaten = (king:health() - 25000) / 7500
        assert(eaten >= 1 and eaten % 1 == 0, king:health())
        assert(not corpse:exists())",
    );
    game.hit("The Sandking", 150, FIRE);
    game.fight("assert(me:quest('U11_40.CultsOfTibia.Life.Mission') == 8)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_corruptor_gives_in_to_guilt() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Source Of Corruption')");
    game.pass(1);
    game.hit("The Remorseless Corruptor", 50, FIRE);
    game.fight(
        "near(only('The Remorseless Corruptor'), 100)
        for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game.hit("Zarcorix Of Yalahar", 1, "COMBAT_HOLYDAMAGE");
    game.fight(
        "near(only('Zarcorix Of Yalahar'), 100)
        assert(me:health() < 1000000)
        world.create(25774, 1, only('The Remorseless Corruptor'):position())",
    );
    game.pass(2);
    was_told(&game, "You have raised the guilt of the corruptor.");
    game.fight("only('The Corruptor Of Souls')");
    game.hit("The Corruptor Of Souls", 20, FIRE);
    game.fight("assert(only('The Corruptor Of Souls'):health() < 290000)");
    game.pass(31);
    game.fight("local one = only('The Remorseless Corruptor') assert(one:health() < one:max_health()) one:hurt(1000000)");
    game.wait(100);
    game.fight("none('Zarcorix Of Yalahar') only('The Source Of Corruption')");
    game.hit("The Source Of Corruption", 200, FIRE);
    game.fight("assert(me:quest('U11_40.CultsOfTibia.FinalBoss.Mission') == 2)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_way_to_the_cults_is_walked() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let quest = "local Q = 'U11_40.CultsOfTibia.' ";
    // The barkless: tar first, then sulphur, then ice.
    for (name, region, mark, end) in [
        ("Tar", "32750, 31500", "32750, 31508", "32746, 31469"),
        ("Sulphur", "32690, 31490", "32680, 31485", "32664, 31504"),
    ] {
        game.fight(&format!("me:teleport(at({region}, 8))"));
        stand(&mut game, 92);
        game.fight(&format!(
            "{quest} assert(me:quest(Q .. 'Barkless.{name}') == 1, me:quest(Q .. 'Barkless.{name}'))
            me:teleport(at({mark}, 8))
            assert(me:quest(Q .. 'Barkless.{name}') == 2)
            me:teleport(at({end}, 8))
            assert(me:quest(Q .. 'Barkless.{name}') == 3)"
        ));
    }
    game.fight(&format!(
        "{quest} assert(me:quest(Q .. 'Barkless.Mission') == 2) me:teleport(at(32700, 31420, 8))"
    ));
    stand(&mut game, 122);
    game.fight(&format!(
        "{quest} me:teleport(at(32698, 31405, 8))
        assert(me:quest(Q .. 'Barkless.Ice') == 2)
        me:teleport(at(32682, 31412, 8))
        assert(me:quest(Q .. 'Barkless.Mission') == 3 and me:health() == 1)"
    ));
    for place in [
        (32_731, 31_531, 9),
        (32_739, 31_489, 9),
        (32_739, 31_507, 9),
        (32_761, 31_518, 9),
        (32_720, 31_545, 8),
        (32_745, 31_423, 8),
        (32_742, 31_410, 8),
        (32_685, 31_430, 8),
        (32_746, 31_462, 8),
        (32_683, 31_537, 9),
    ] {
        let place = Position::new(place.0, place.1, place.2);
        game.place(place);
        let top = *game.types_at(place).last().unwrap();
        game.use_at(place, top, UseOn::Itself { window: 1 });
    }
    game.fight(&format!(
        "{quest} assert(me:quest(Q .. 'Barkless.Mission') == 4, me:quest(Q .. 'Barkless.Objects'))"
    ));
    let object = Position::new(32_740, 31_494, 9);
    game.place(object);
    game.use_at(object, 25_685, UseOn::Itself { window: 1 });
    // The humans: ten souls of each kind.
    game.fight(&format!(
        "{quest} assert(me:quest(Q .. 'Barkless.Mission') == 5)
        me:teleport(at(32350, 31658, 8)) me:teleport(at(32350, 31657, 8))
        assert(me:position() == at(32350, 31658, 8), tostring(me:position()))
        for index = 1, 10 do
            local remains = world.create(25777, 1, at(32350, 31659 + index % 2, 8))
            me:teleport(remains:position())
        end
        assert(me:quest(Q .. 'Humans.Decaying') == 10, me:quest(Q .. 'Humans.Decaying'))
        me:teleport(at(32350, 31658, 8)) me:teleport(at(32350, 31657, 8))
        assert(me:position() == at(32350, 31657, 8), tostring(me:position()))
        world.monster('Cult Scholar', at(32350, 31659, 8)):hurt(10000)"
    ));
    // The misguided: one more of them charges the amulet...
    game.fight(&format!(
        "{quest} me:teleport(at(32545, 32400, 10))
        me:set_quest(Q .. 'Misguided.Mission', 3) me:set_quest(Q .. 'Misguided.Monsters', 9)
        me:worn(2):remove()"
    ));
    let amulet = StoredItem {
        id: 77,
        place: ItemPlace::Body(2),
        type_id: RUBBISH_AMULET,
        count: 1,
        attributes: None,
    };
    let player = game.player;
    game.world.borrow_mut().equip(player, vec![amulet]);
    game.fight("world.monster('Misguided Bully', at(32546, 32400, 10))");
    game.hit("Misguided Bully", 200, FIRE);
    game.fight("assert(me:worn(2):type() == 25297, me:worn(2):type())");
    // ... which shows the next one for what it is, and the hideout too.
    let place = Position::new(32_545, 32_400, 10);
    let other = Position::new(32_540, 32_400, 10);
    let looks = |game: &Game| {
        let tiles =
            (32_523..32_573).flat_map(|x| (32_330..32_470).map(move |y| Position::new(x, y, 10)));
        // Gold behind a wall is a bit different from one map to the other.
        let grounds = tiles.map(|it| game.types_at(it).first().copied());
        grounds
            .filter(|it| !matches!(it, Some(351 | 13_508)))
            .collect::<Vec<_>>()
    };
    let rich = looks(&game);
    game.place(place);
    game.lay(GOLD, 7, other);
    game.lay(GLOWING_AMULET, 1, place);
    game.fight("the_thief = world.monster('Misguided Thief', at(32546, 32401, 10))");
    let beside = Position::new(32_546, 32_401, 10);
    let thief = game.world.borrow().creatures_at(beside).next().unwrap();
    game.use_at(place, GLOWING_AMULET, UseOn::Creature(thief));
    game.fight("none('Misguided Thief') only('Misguided Shadow')");
    assert_ne!(looks(&game), rich);
    assert!(
        game.types_at(other).contains(&GOLD),
        "what players dropped stays"
    );
    game.hit("Misguided Shadow", 200, FIRE);
    game.fight(&format!(
        "{quest} assert(me:quest(Q .. 'Misguided.Exorcisms') == 1)"
    ));
    game.pass(16);
    assert_eq!(looks(&game), rich);
    assert!(
        game.types_at(other).contains(&GOLD),
        "what players dropped stays"
    );
    quiet(&complaints);
}
