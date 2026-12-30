// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of Feaster of Souls and of the Primal Ordeal.

use super::*;
use kinetix_core::Direction;

const QUEST: &str = "local Q = 'U12_30.FeasterOfSouls.' ";

pub(super) fn walk(game: &mut Game, direction: Direction) {
    let now = game.now;
    game.world
        .borrow_mut()
        .follow_path(game.player, [direction], now);
    game.live(1500);
}

fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 40);
    game
}

#[test]
#[ignore = "needs the content and the map"]
fn the_unwelcome_falls_with_its_brother() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Unwelcome', 5) none('Brother Worm')");
    stand(&mut game, 21);
    game.fight(
        "assert(#world.creatures_named('Wormling') >= 2)
        for _, one in ipairs(world.creatures_named('Wormling')) do one:vanish() end
        me:set_health(me:max_health())
        world.monster('Wormling', me:free_place(me:position(), 1)):hurt(5000)",
    );
    game.wait(100);
    game.fight("local lost = me:max_health() - me:health() assert(lost > 0, lost)");
    game.hit("Brother Worm", 50, FIRE);
    // A blow may be a critical one, a tenth worse.
    game.fight("near(only('The Unwelcome'), 50, 6) near(only('Brother Worm'), 50, 6)");
    game.fight("only('The Unwelcome'):set_health(3000) only('Brother Worm'):set_health(3000)");
    game.hit("Brother Worm", 50, FIRE);
    // Whoever only hurt the brother is among those who won.
    game.fight(&format!("{QUEST} none('Brother Worm') none('The Unwelcome') assert(me:quest(Q .. 'UnwelcomeKilled') == 1)"));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_dread_maiden_weakens_with_each_soul() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Dread Maiden', 5)");
    game.hit("The Dread Maiden", 20, FIRE);
    game.fight("near(only('The Dread Maiden'), 100)");
    let vortices = [
        ("Blue", 33_710, 31_498),
        ("Green", 33_707, 31_504),
        ("Red", 33_709, 31_507),
    ];
    for (colour, x, y) in vortices {
        game.fight(&format!(
            "only('{colour} Soul Stealer'):teleport(at({x}, {y}, 14)) none('{colour} Soul Stealer')"
        ));
    }
    game.fight(
        "local lady = only('The Dread Maiden') lady:set_health(lady:max_health()) lady:hold(true)",
    );
    game.hit("The Dread Maiden", 20, FIRE);
    // It is hurt a tenth more by fire, and may have healed a bit meanwhile.
    game.fight("near(only('The Dread Maiden'), 87, 2)");
    stand(&mut game, 9);
    game.fight("only('Red Soul Stealer') only('Blue Soul Stealer') only('Green Soul Stealer')");
    game.fight("only('Red Soul Stealer'):teleport(at(33710, 31498, 14)) none('Red Soul Stealer')");
    for _ in 0..3 {
        for (colour, x, y) in vortices {
            game.fight(&format!("for _, one in ipairs(world.creatures_named('{colour} Soul Stealer')) do one:teleport(at({x}, {y}, 14)) end"));
        }
        stand(&mut game, 9);
    }
    game.fight("local lady = only('The Dread Maiden') lady:set_health(lady:max_health())");
    game.hit("The Dread Maiden", 20, FIRE);
    game.fight("near(only('The Dread Maiden'), 78, 3)");
    game.hit("The Dread Maiden", 300, FIRE);
    game.fight(&format!(
        "{QUEST} none('The Dread Maiden') assert(me:quest(Q .. 'DreadMaidenKilled') == 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_fear_feaster_shows_everyone_their_fear() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Fear Feaster', 5) assert(#world.creatures_named('Phobia') == 4)");
    stand(&mut game, 31);
    let symbol = Position::new(33_780, 31_471, 14);
    assert!(!game.types_at(symbol).contains(&7_059));
    game.fight(
        "for _, one in ipairs(team) do assert(one:position().x > 33770, tostring(one:position())) end
        assert(only('Symbol of Fear'):position() == at(33780, 31471, 14))
        for _, one in ipairs(team) do one:set_max_health(90000) one:set_health(90000) end",
    );
    stand(&mut game, 6);
    game.fight("for _, one in ipairs(team) do assert(one:health() < 89500, one:health()) end only('Symbol of Fear'):hurt(30000)");
    game.wait(100);
    game.fight("for _, one in ipairs(team) do assert(one:position().x < 33720) end");
    assert!(game.types_at(symbol).contains(&7_059));
    stand(&mut game, 46);
    game.fight(
        "only('Symbol of Fear') assert(me:position().x > 33770) me:teleport(at(33711, 31473, 14))",
    );
    game.hit("The Fear Feaster", 200, FIRE);
    game.fight(&format!(
        "{QUEST} none('The Fear Feaster') assert(me:quest(Q .. 'FearFeasterKilled') == 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_pale_worm_is_weak_underneath() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "begin('The Pale Worm', 10)
        for _, one in ipairs(team) do assert(one:is_ill('greater hex')) end
        assert(only('A Weak Spot'):position().z == 15)",
    );
    game.fight("me:teleport(at(33800, 31508, 14))");
    stand(&mut game, 6);
    game.fight("assert(#world.creatures_named('Greed Worm') >= 1)");
    // Those who hide from the greed come to the hole of the hunger.
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(500000) one:set_health(500000) end",
    );
    stand(&mut game, 35);
    game.fight(
        "local worm = only('Hunger Worm') worm:hold(true) worm:teleport(at(33803, 31508, 14))
        me:teleport(at(33802, 31508, 14)) worm:hurt(30000)",
    );
    game.wait(100);
    let hole = Position::new(33_803, 31_508, 14);
    assert!(game.types_at(hole).contains(&385));
    // Nobody in the way, and no swaying.
    game.fight(
        "for _, one in ipairs(world.creatures_named('Greed Worm')) do one:vanish() end
        only('The Pale Worm'):hold(true) only('The Pale Worm'):teleport(at(33797, 31503, 14)) me:cure() me:set_speed(400)",
    );
    walk(&mut game, Direction::East);
    game.fight(
        "assert(me:position().z == 15, tostring(me:position())) me:set_health(me:max_health())",
    );
    game.hit("A Weak Spot", 40, FIRE);
    // A critical blow takes 44 percent instead.
    game.fight("near(only('The Pale Worm'), 58, 3)");
    stand(&mut game, 9);
    assert!(!game.types_at(hole).contains(&385));
    game.fight("assert(me:health() < 499000, me:health())");
    // Out by the ramp.
    game.fight("me:teleport(at(33807, 31499, 15))");
    walk(&mut game, Direction::East);
    game.fight("assert(me:position().z == 14, tostring(me:position()))");
    game.lay(32_591, 1, game.position());
    let here = game.position();
    game.use_at(here, 32_591, UseOn::Itself { window: 0 });
    game.fight("assert(not me:is_ill('greater hex')) for _, one in ipairs({ 'The Pale Worm', 'A Weak Spot' }) do only(one):set_health(3000) end");
    game.hit("The Pale Worm", 5, FIRE);
    game.fight(&format!(
        "{QUEST} none('The Pale Worm') none('A Weak Spot') assert(me:quest(Q .. 'PaleWormKilled') == 1)
        assert(me:quest('U12_30.PoltergeistOutfits.Received') == 1)"
    ));
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn beasts_become_fungi_around_the_primal_menace() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('The Primal Menace', 5)");
    stand(&mut game, 15);
    game.fight("local beasts = #world.creatures_named('Primal Pack Beast') assert(beasts >= 3 and beasts <= 5, beasts) none('Fungosaurus')");
    stand(&mut game, 19);
    game.fight("assert(#world.creatures_named('Fungosaurus') >= 3)");
    game.hit("The Primal Menace", 300, "COMBAT_ENERGYDAMAGE");
    game.fight("none('The Primal Menace') none('Fungosaurus') assert(me:quest('U12_90.PrimalOrdeal.Bosses.ThePrimalMenaceKilled') == 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn one_alone_walks_in_to_irgix() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight(
        "me:teleport(at(33491, 31399, 8)) me:teleport(at(33491, 31398, 8))
        assert(me:position() == at(33467, 31405, 8), tostring(me:position()))
        only('Irgix the Flimsy') me:teleport(at(33467, 31396, 8))
        assert(me:position() == at(33493, 31400, 8))
        me:teleport(at(33491, 31399, 8)) me:teleport(at(33491, 31398, 8))
        assert(me:position() == at(33491, 31399, 8), 'it has to wait')",
    );
    was_told(&game, "You have to wait");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_ways_of_bounac_and_gnomprona() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Stairs, up and down.
    game.fight(
        "me:teleport(at(32475, 32499, 7)) me:teleport(at(32475, 32498, 7))
        assert(me:position() == at(32475, 32496, 6), tostring(me:position()))
        me:teleport(at(32475, 32497, 6)) assert(me:position() == at(32475, 32499, 7))",
    );
    // A wagon.
    game.fight("me:teleport(at(33544, 32912, 15))");
    game.pull(Position::new(33_543, 32_912, 15));
    game.fight("assert(me:position() == at(33637, 32841, 15), tostring(me:position()))");
    // What the Magma Bubble leaves comes once.
    game.told();
    for _ in 0..2 {
        game.fight("local one = world.monster('Magma Bubble', me:free_place(me:position(), 3)) one:set_health(100)");
        game.hit("Magma Bubble", 50, FIRE);
    }
    let told = game.told().join(" / ");
    assert_eq!(told.matches("Fire-Fighter").count(), 1, "{told}");
    quiet(&complaints);
}
