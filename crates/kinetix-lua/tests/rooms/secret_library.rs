// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of The Secret Library and the ways to them.

use super::*;
use kinetix_core::{ItemPlace, StoredItem};

const DEATH: &str = "COMBAT_DEATHDAMAGE";
const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";

const Q: &str = "local Q = 'U11_80.TheSecretLibrary.' ";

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

#[test]
#[ignore = "needs the content and the map"]
fn lokathmor_is_freed_by_the_dark_knowledge() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Lokathmor', 2)");
    game.hit("Lokathmor", 5, DEATH);
    stand(&mut game, 5);
    game.fight(
        "only('Lokathmor Stuck') assert(#world.creatures_named('Force Field') > 10)
        assert(me:position():distance(at(32751, 32689, 10)) <= 2)",
    );
    game.hit("Lokathmor Stuck", 50, DEATH);
    game.fight("near(only('Lokathmor Stuck'), 95, 2) only('Dark Knowledge'):hurt(1000000)");
    let desk = Position::new(32_743, 32_689, 10);
    let fell = Position::new(32_751, 32_682, 10);
    assert!(
        game.types_at(fell).contains(&28_488),
        "{:?}",
        game.types_at(fell)
    );
    game.fight("me:teleport(at(32744, 32689, 10)) assert(me:give(28488, 1))");
    let kind = game.types_at(desk).into_iter().last().unwrap();
    game.work_on(28_488, desk, kind);
    game.use_at(desk, kind, UseOn::Itself { window: 1 });
    game.fight("only('Lokathmor') none('Force Field')");
    game.hit("Lokathmor", 100, DEATH);
    game.fight("none('Lokathmor')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn mazzinor_bursts_but_for_the_depolarized() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Mazzinor', 2)");
    stand(&mut game, 37);
    game.fight(
        "only('Supercharged Mazzinor')
        for _, one in ipairs(world.creatures_named('Wild Knowledge')) do one:hurt(1000000) end
        for _, one in ipairs(team) do one:set_health(1000000) one:teleport(at(32724, 32721, 10)) end",
    );
    game.hit("Supercharged Mazzinor", 50, DEATH);
    game.fight("near(only('Supercharged Mazzinor'), 100)");
    game.fight(
        "local found
        for _, place in ipairs(world.between(at(32716, 32713, 10), at(32732, 32728, 10))) do
            local tile = world.tile(place)
            if tile and tile:item(28673) then found = place end
        end
        assert(found, 'a vortex') me:teleport(found)",
    );
    game.pass(7);
    game.fight(
        "only('Mazzinor') assert(me:health() > me:max_health() - 1000, me:health())
        assert(team[2]:health() == 0 or team[2]:health() < team[2]:max_health() - 1900, team[2]:health())",
    );
    game.hit("Mazzinor", 100, DEATH);
    game.fight("none('Mazzinor')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn ghulosh_is_beaten_by_his_own_gaze() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Ghulosh')");
    game.hit("Ghulosh", 30, PHYSICAL);
    game.fight("only(\"Ghulosh' Deathgaze\") only('The Book of Death'):hurt(1000000)");
    game.pass(1);
    // Its beam goes the way it looks.
    game.fight(
        "local gaze = only(\"Ghulosh' Deathgaze\") gaze:set_speed(0)
        only('Concentrated Death'):teleport(gaze:position():ahead(gaze:direction()))
        only('Concentrated Death'):set_speed(0)",
    );
    game.pass(5);
    game.fight("only('Ghulosh') only('Concentrated Death'):hurt(1000000)");
    stand(&mut game, 14);
    game.fight("only('The Book of Death') only('Ghulosh'):hurt(100000000) none('Ghulosh')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn gorzindel_loses_his_books_first() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Gorzindel', 2)");
    game.hit("Gorzindel", 50, DEATH);
    game.fight(
        "near(only('Gorzindel'), 100)
        only('Stolen Tome of Portals'):hurt(100000000)
        me:teleport(at(32688, 32715, 10)) assert(me:position():distance(at(32687, 32707, 10)) <= 1)
        team[2]:teleport(at(32688, 32715, 10)) assert(team[2]:position():distance(at(32698, 32715, 10)) <= 1)",
    );
    stand(&mut game, 12);
    game.fight(
        "assert(me:position():distance(at(32687, 32719, 10)) <= 1)
        only('Stolen Tome of Portals')
        for _, what in ipairs({ 'Armor', 'Summoning', 'Lifesteal', 'Spells', 'Healing' }) do
            only('Stolen Knowledge of ' .. what):hurt(100000000)
        end
        none('Mean Minion')",
    );
    game.hit("Gorzindel", 100, DEATH);
    game.fight("none('Gorzindel')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_library_is_invaded_wing_by_wing() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Scourge of Oblivion', 2)");
    game.fight(
        "none('The Scourge of Oblivion') me:teleport(at(32734, 32724, 11))
        assert(me:position().x <= 32734, tostring(me:position()))",
    );
    stand(&mut game, 45);
    was_told(&game, "THE MASTERBOOK HAS FILLED UP");
    game.fight("me:teleport(at(32726, 32735, 11))");
    let stand_at = Position::new(32_726, 32_734, 11);
    let kind = game.types_at(stand_at).into_iter().last().unwrap();
    game.use_at(stand_at, kind, UseOn::Itself { window: 1 });
    stand(&mut game, 48);
    game.fight(
        "local stealer = only('The Spellstealer')
        me:teleport(at(32734, 32724, 11)) assert(me:position().x > 32736, tostring(me:position()))
        stealer:set_speed(0)",
    );
    game.hit("The Spellstealer", 50, DEATH);
    game.fight("near(only('The Spellstealer'), 100)");
    game.fight(
        "local stealer = only('The Spellstealer')
        stealer:teleport(at(32738, 32710, 11)) stealer:teleport(at(32744, 32716, 11)) stealer:teleport(at(32751, 32723, 11))",
    );
    game.hit("The Spellstealer", 10, DEATH);
    game.fight("near(only('The Spellstealer'), 90, 3) only('The Spellstealer'):hurt(100000000)");
    stand(&mut game, 62);
    game.fight("only('The Scion of Havoc')");
    stand(&mut game, 11);
    game.fight(
        "assert(#world.creatures_named('Spawn of Havoc') > 0) only('The Scion of Havoc'):hurt(100000000)",
    );
    stand(&mut game, 62);
    game.fight("only('Brother Chill'):hurt(100000000) only('Brother Freeze'):hurt(100000000)");
    stand(&mut game, 62);
    game.fight(
        "assert(#world.creatures_named('The Book of Secrets') == 4)
        only('The Devourer of Secrets'):hurt(100000000)",
    );
    stand(&mut game, 62);
    game.hit("The Scourge of Oblivion", 10, DEATH);
    game.fight("near(only('The Scourge of Oblivion'), 90, 3)");
    stand(&mut game, 20);
    game.hit("The Scourge of Oblivion", 10, DEATH);
    game.fight("near(only('The Scourge of Oblivion'), 89, 4) only('The Scourge of Oblivion'):hurt(1000000000)");
    was_told(&game, "COME TO ME! WE HAVE TO TALK!");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn oberon_must_be_answered() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Grand Master Oberon')");
    for _ in 0..3 {
        game.hit("Grand Master Oberon", 90, FIRE);
        game.fight("near(only('Grand Master Oberon'), 100)");
        game.hit("Grand Master Oberon", 90, FIRE);
        game.fight("near(only('Grand Master Oberon'), 100)");
        game.fight("me:teleport(only('Grand Master Oberon'):position():offset(1, 0))");
        for answer in [
            "I do not know",
            "how appropriate, you look like something worms already got the better of!",
            "are you ever going to fight or do you prefer talking!",
            "even before they smell your breath?",
            "then let me show you the concept of mortality before it!",
            "too bad you barely exist at all!",
            "excuse me but i still do not get the message!",
            "dare strike up a minnesang and you will receive your last accolade!",
            "then why are we fighting alone right now?",
            "sehwo asimo, tolido esd",
        ] {
            game.world.borrow_mut().address(game.player, answer, false);
            game.engine.settle(game.now);
        }
    }
    game.hit("Grand Master Oberon", 100, FIRE);
    game.fight(&format!(
        "none('Grand Master Oberon') {Q} assert(me:quest(Q .. 'FalconBastion.KillingBosses') == 6)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_true_asuri_choose_who_hurts_them() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    for (door, boss, pleases) in [
        ("32858, 32766, 10", "The Diamond Blossom", Some((4, 3_566))),
        ("32818, 32780, 11", "The Lily of Night", None),
        ("32854, 32737, 10", "The Blazing Rose", Some((5, 28_494))),
    ] {
        let player = game.player;
        game.fight(&format!(
            "for _, slot in ipairs({{ 4, 5 }}) do if me:worn(slot) then me:worn(slot):remove() end end
            me:teleport(at({door})) only('{boss}')"
        ));
        game.hit(boss, 50, PHYSICAL);
        game.fight(&format!("near(only('{boss}'), 100)"));
        if let Some((slot, type_id)) = pleases {
            let worn = StoredItem {
                id: 77,
                place: ItemPlace::Body(slot),
                type_id,
                count: 1,
                attributes: None,
            };
            game.world.borrow_mut().equip(player, vec![worn]);
        } else {
            game.fight(&format!(
                "{Q} me:set_quest(Q .. 'Asuras.Fragrance', time() + 600)"
            ));
        }
        game.hit(boss, 300, PHYSICAL);
        game.fight(&format!("none('{boss}')"));
    }
    game.fight(
        "me:teleport(at(33464, 32157, 7)) only('Raxias'):hurt(10000000)
        me:teleport(at(32963, 32312, 8)) only('Furious Scorpion')
        assert(#world.creatures_named('Skeleton Elite Warrior') == 4)",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_six_places_can_be_walked_to_the_end() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The deserted isle: the raft, the stars and the way home.
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'BoatStages', 'Questline', 'Hawser' }}) do me:set_quest(Q .. 'SmallIslands.' .. name, 0) end
        me:set_quest(Q .. 'SmallIslands.Hawser', 1) assert(me:give(28707, 1))
        local raft
        for _, place in ipairs(world.between(at(31990, 32440, 7), at(32060, 32500, 7))) do
            for _, item in ipairs(world.tile(place) and world.tile(place):items() or {{}}) do
                if item:action_id() == 4937 then raft = place end
            end
        end
        assert(raft, 'the raft') me:teleport(raft)
        assert(me:quest(Q .. 'SmallIslands.BoatStages') == 2 and me:carries(28707) == 0)
        me:set_quest(Q .. 'SmallIslands.BoatStages', 3) me:teleport(raft:offset(0, 1)) me:teleport(raft)
        assert(me:position() == at(32187, 32473, 7), tostring(me:position()))
        assert(me:quest(Q .. 'SmallIslands.Questline') == 3)"
    ));
    // The path nobody sees, the carpets and the food.
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'PuzzleSqm', 'ColorPuzzle', 'EatenFood' }}) do me:set_quest(Q .. 'Darashia.' .. name, 0) end
        me:set_quest(Q .. 'Darashia.Questline', 1)
        me:teleport(at(33110, 32385, 7)) assert(me:position().z == 8 and me:quest(Q .. 'Darashia.Questline') == 2)
        me:teleport(at(32965, 32310, 9)) assert(me:quest(Q .. 'Darashia.PuzzleSqm') == 1, me:quest(Q .. 'Darashia.PuzzleSqm'))
        me:teleport(at(32965, 32309, 9)) assert(me:quest(Q .. 'Darashia.PuzzleSqm') == 2)
        for _, x in ipairs({{ 32948, 32945, 32945, 32951, 32951, 32951 }}) do
            me:teleport(at(x, 32289, 10)) me:teleport(at(x, 32288, 10))
        end
        assert(me:quest(Q .. 'Darashia.ColorPuzzle') == 1)"
    ));
    // The seals of the museum.
    game.fight(&format!(
        "{Q} for _, name in ipairs({{ 'YellowGem', 'GreenGem', 'RedGem', 'FinalBasin', 'TrialTimer', 'LeverPermission' }}) do
            me:set_quest(Q .. 'MoTA.' .. name, 0) end
        me:set_quest(Q .. 'MoTA.Questline', 5)
        me:teleport(at(33287, 32106, 9)) assert(me:position() == at(33226, 32084, 9))
        me:teleport(at(33219, 32101, 9)) assert(me:give(27868, 1))"
    ));
    let basin = Position::new(33_219, 32_100, 9);
    let kind = game.types_at(basin).into_iter().last().unwrap();
    game.work_on(27_868, basin, kind);
    game.fight(&format!(
        "{Q} assert(me:quest(Q .. 'MoTA.YellowGem') == 1)
        me:teleport(at(33218, 32097, 10)) assert(me:give(27847, 1))"
    ));
    let lever = Position::new(33_218, 32_096, 10);
    let kind = game.types_at(lever).into_iter().last().unwrap();
    game.use_at(lever, kind, UseOn::Itself { window: 1 });
    game.fight("assert(me:carries(28709) == 1)");
    game.pass(16);
    game.fight("assert(me:carries(28709) == 0) assert(me:carries(27847) == 1)");
    quiet(&complaints);
}
