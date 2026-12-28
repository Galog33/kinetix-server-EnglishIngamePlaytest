// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The fights of Kilmaresh, the crypt of the ogres and the rituals.

use super::*;

const PHYSICAL: &str = "COMBAT_PHYSICALDAMAGE";
const HOLY: &str = "COMBAT_HOLYDAMAGE";

fn begin() -> Game {
    let mut game = start();
    // The quests that everyone is given come little by little.
    stand(&mut game, 45);
    game.fight(
        "for _, one in ipairs(team) do one:set_max_health(1000000) one:set_health(1000000) end",
    );
    game
}

/// Sets the quests of the player, by the end of their names.
fn quests(game: &Game, values: &[(&str, i32)]) {
    for (name, value) in values {
        game.fight(&format!(
            "me:set_quest('U12_20.KilmareshQuest.{name}', {value})"
        ));
    }
}

fn expect(game: &Game, name: &str, value: i64) {
    let now = game.number(&format!("me:quest('U12_20.KilmareshQuest.{name}')"));
    assert_eq!(now, value, "{name}");
}

#[test]
#[ignore = "needs the content and the map"]
fn urmahlullu_has_five_forms() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    quests(&game, &[("First.Title", 1), ("Third.Recovering", 0)]);
    game.fight("begin('Urmahlullu the Immaculate', 2)");
    for (form, left) in [
        ("Urmahlullu the Immaculate", 80),
        ("Wildness of Urmahlullu", 60),
        ("Urmahlullu the Tamed", 40),
        ("Wisdom of Urmahlullu", 20),
    ] {
        // One blow, as strong as it may be, does not take it past a form.
        game.hit(form, 100, HOLY);
        game.pass(1);
        game.fight(&format!("none('{form}')"));
        let next = game.number("math.floor(world.boss_room_of('Urmahlullu the Immaculate').fight.boss:health() / 5120 + 0.5)");
        assert_eq!(next, left, "after {form}");
    }
    game.hit("Urmahlullu the Weakened", 100, HOLY);
    game.fight("none('Urmahlullu the Weakened') assert(me:carries(31263) == 1) assert(team[2]:carries(31263) == 0)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_wanted_are_faced_alone() {
    let game = begin();
    let (complaints, _guard) = Complaints::listen();
    for (boss, portal, member) in [
        ("Neferi the Spy", "33886, 31477, 6", 2),
        ("Sister Hetai", "33883, 31467, 9", 3),
        ("Amenef the Burning", "33819, 31773, 10", 4),
    ] {
        game.fight(&format!(
            "local one = team[{member}] one:teleport(at({portal})) only('{boss}')
            local room = world.boss_room_of('{boss}')
            assert(room.region:contains(one:position())) assert(one:boss_wait_left('{boss}') > 35000)
            team[5]:teleport(at({portal})) assert(not room.region:contains(team[5]:position()))
            only('{boss}'):hurt(1000000) none('{boss}')"
        ));
    }
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_riddles_of_the_crypt() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    quests(&game, &[("Fourteen.Remains", 2)]);

    // The key of the cage is found once and serves once.
    let cage = Position::new(33_835, 31_666, 8);
    let chest = Position::new(33_768, 31_623, 8);
    game.stand_beside(chest);
    game.use_at(chest, 2469, UseOn::Itself { window: 1 });
    game.fight("assert(me:carries(31379) == 1)");
    game.stand_beside(cage);
    game.use_at(cage, 5287, UseOn::Itself { window: 1 });
    assert!(game.types_at(cage).contains(&5287));
    game.work_on(31_379, cage, 5287);
    assert!(game.types_at(cage).contains(&5288));
    expect(&game, "Fourteen.Remains", 4);

    // The vocations.
    game.fight(
        "local right = ({ 4, 2, 1, 3 })[(me:vocation() - 1) % 4 + 1]
        for column = 1, 4 do
            me:teleport(at(33827 + 2 * column, 31642, 9))
            local there = column == right and at(33832, 31635, 9) or at(33846, 31638, 7)
            assert(me:position() == there, column .. ' ' .. tostring(me:position()))
        end
        me:teleport(at(33832, 31635, 9))",
    );
    // The basins go on and off, and the portal of how many burn leads on.
    let mut seen = [false; 4];
    for _ in 0..240 {
        if seen == [true; 4] {
            break;
        }
        stand(&mut game, 1);
        let lit = game.number(
            "(function() local lit = 0 for x = 33830, 33834, 2 do
                local tile = world.tile(at(x, 31628, 9)) assert(tile:item(171) or tile:item(2114))
                if tile:item(171) then lit = lit + 1 end end return lit end)()",
        );
        seen[usize::try_from(lit).unwrap()] = true;
        game.fight(&format!(
            "for column = 0, 3 do me:teleport(at(33829 + 2 * column, 31630, 9))
                assert((me:position() == at(33832, 31619, 9)) == (column == {lit}), column)
            end me:teleport(at(33832, 31635, 9))"
        ));
    }
    assert_eq!(seen, [true; 4]);

    // The mummies walk over the stripes.
    game.fight("me:teleport(at(33832, 31619, 9))");
    let mut passed = 0;
    for turn in 0..80 {
        stand(&mut game, 1);
        game.fight("me:teleport(at(33832, 31619, 9)) assert(#world.creatures_named('Mummy') == 2)");
        passed += game.number(&format!(
            "(function() local on = false
            for _, one in ipairs(world.creatures_named('Mummy')) do
                assert(one:position().y >= 31623 and one:position().y <= 31626)
                local from = 33825 + 4 * {column}
                if one:position().x == from or one:position().x == from + 1 then on = true end
            end
            me:teleport(at(33829 + 2 * {column}, 31620, 9))
            assert((me:position() == at(33826, 31613, 9)) == on)
            me:teleport(at(33832, 31619, 9))
            return on and 1 or 0 end)()",
            column = turn % 4
        ));
    }
    assert!(passed > 5 && passed < 75, "{passed}");

    // The path: each line has one safe floor, as the signs tell.
    for _ in 0..15 {
        game.fight("me:teleport(at(33832, 31613, 9))");
        stand(&mut game, 5);
        game.fight(
            "local signs = { [31317] = 1, [31318] = 2, [31319] = 3, [31320] = 4 }
            for line = 1, 4 do
                local column
                for _, type_id in ipairs(world.tile(at(33827 + 2 * line, 31616, 9)):types()) do column = column or signs[type_id] end
                for other = 1, 4 do
                    local place = at(33827 + 2 * other, 31614 - 2 * line, 9)
                    me:teleport(place)
                    assert((me:position() == place) == (other == column), line .. ' ' .. other)
                end
            end",
        );
    }

    // The grave: one side tells, the other burns.
    game.fight("me:teleport(at(33811, 31599, 9))");
    let grave = Position::new(33_811, 31_598, 9);
    game.use_at(grave, 31_668, UseOn::Itself { window: 1 });
    expect(&game, "Fourteen.Remains", 5);
    game.fight("me:set_health(me:max_health())");
    let most = game.number("me:max_health()");
    game.use_at(
        Position::new(33_812, 31_598, 9),
        31_669,
        UseOn::Itself { window: 1 },
    );
    let left = game.number("me:health()");
    assert!(
        (most * 45 / 100..=most * 55 / 100).contains(&left),
        "{left} of {most}"
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_board_and_the_labyrinth() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let board = "(function()
        local kinds = { [31300] = 1, [31312] = 1, [31298] = 2, [31311] = 2, [31299] = 3, [31313] = 3, [31301] = 4, [31314] = 4 }
        local counts = { 0, 0, 0, 0 }
        for _, first in ipairs({ 33787, 33794 }) do for x = first, first + 3 do for y = 31616, 31623 do
            for _, type_id in ipairs(world.tile(at(x, y, 9)):types()) do
                if kinds[type_id] then counts[kinds[type_id]] = counts[kinds[type_id]] + 1 end
            end
        end end end
        assert(counts[1] + counts[2] + counts[3] + counts[4] == 64)
        local most = 1 for index = 2, 4 do if counts[index] > counts[most] then most = index end end
        return most end)()";
    let mut seen = [false; 5];
    for _ in 0..15 {
        game.fight("me:teleport(at(33792, 31615, 9))");
        stand(&mut game, 6);
        let most = game.number(board);
        seen[usize::try_from(most).unwrap()] = true;
        game.fight(&format!(
            "for index, y in ipairs({{ 31617, 31618, 31620, 31621 }}) do me:teleport(at(33792, y, 9))
                assert((me:position() == at(33792, 31629, 9)) == (index == {most}), index)
            end"
        ));
    }
    assert!(seen.iter().filter(|one| **one).count() >= 3);

    // The labyrinth: a way that uses each passage once exists, and a second
    // step on one asks to start over.
    game.fight(
        "local all = {}
        for y = 31660, 31672 do for x = 33799, 33819 do
            local place = at(x, y, 9)
            if world.tile(place) and world.tile(place):item(425) then all[#all + 1] = place end
        end end
        assert(#all == 22)
        me:teleport(all[1]) me:teleport(all[2]) me:teleport(all[1])
        for index = 3, 22 do me:teleport(all[index]) end
        assert(me:quest('U12_20.KilmareshQuest.Tomb.Labyrinth') == 0)
        me:teleport(at(33795, 31665, 9))",
    );
    let lever = Position::new(33_794, 31_665, 9);
    game.use_at(lever, 9110, UseOn::Itself { window: 1 });
    game.fight(
        "for y = 31660, 31672 do for x = 33799, 33819 do
            local place = at(x, y, 9)
            if world.tile(place) and world.tile(place):item(425) then me:teleport(place) end
        end end
        assert(me:quest('U12_20.KilmareshQuest.Tomb.Labyrinth') == 1)",
    );
    // The door below asks for the Lich Knights too.
    let door = Position::new(33_812, 31_655, 9);
    game.fight("me:forget_quest('U12_20.GraveDanger.Questline') me:teleport(at(33812, 31656, 9))");
    game.use_at(door, 9558, UseOn::Itself { window: 1 });
    game.fight("assert(me:position() == at(33812, 31656, 9)) me:set_quest('U12_20.GraveDanger.Questline', 1)");
    game.use_at(door, 9558, UseOn::Itself { window: 1 });
    game.fight("assert(me:position() == at(33812, 31655, 9))");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn the_statues_the_ingredients_and_the_omens() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    quests(
        &game,
        &[
            ("Sixth.Favor", 5),
            ("Sixth.BlessedStatues", 0),
            ("Set.Ritual", 1),
            ("Nine.Owl", 1),
            ("Eighth.Yonan", 2),
            ("Eighth.Tefrit", 2),
            ("Eighth.Narsai", 2),
            ("Eighth.Shimun", 1),
        ],
    );
    for (x, y, kind) in [
        (33_854, 31_521, 31_162),
        (33_879, 31_545, 31_162),
        (33_891, 31_504, 31_161),
        (33_853, 31_464, 31_162),
        (33_874, 31_433, 31_161),
    ] {
        game.stand_beside(Position::new(x, y, 9));
        for _ in 0..2 {
            game.work_on(31_414, Position::new(x, y, 9), kind);
        }
    }
    expect(&game, "Sixth.Favor", 10);

    for (place, kind, gives) in [
        (Position::new(33_872, 31_446, 8), 1994, 31_327),
        (Position::new(33_896, 31_477, 7), 2471, 31_328),
    ] {
        game.stand_beside(place);
        for _ in 0..2 {
            game.use_at(place, kind, UseOn::Itself { window: 1 });
        }
        assert_eq!(game.number(&format!("me:carries({gives})")), 1);
    }

    // What grows gives without end; a web and the pick need their time.
    let field = Position::new(33_846, 31_638, 7);
    game.stand_beside(field);
    for (tool, target, gives, times, given) in [
        (31_327, 30_426, 31_325, 3, 3),
        (31_327, 30_422, 31_336, 1, 0),
        (31_327, 12_750, 31_339, 3, 1),
        (31_613, 30_438, 31_333, 5, 3),
        (31_334, 31_377, 31_335, 2, 2),
        (31_331, 31_376, 31_332, 2, 2),
        (31_328, 31_376, 31_329, 2, 2),
    ] {
        game.lay(target, 1, field);
        for _ in 0..times {
            game.work_on(tool, field, target);
        }
        assert_eq!(
            game.number(&format!("me:carries({gives})")),
            given,
            "{gives}"
        );
        game.fight(&format!(
            "world.tile(at(33846, 31638, 7)):item({target}):remove()"
        ));
    }

    game.fight("me:cure('roots') me:teleport(at(33818, 31460, 7))");
    expect(&game, "Nine.Owl", 2);
    for (place, kind, quest) in [
        (Position::new(33_862, 31_616, 7), 30_407, "Tem.Bleeds"),
        (Position::new(33_865, 31_442, 9), 31_432, "Eleven.Basin"),
    ] {
        game.stand_beside(place);
        game.use_at(place, kind, UseOn::Itself { window: 1 });
        expect(&game, quest, 1);
    }
    game.fight(
        "assert(me:carries(31431) == 1)
                me:teleport(at(33846, 31639, 7))
        assert(world.monster('Sun-Marked Goanna', at(33846, 31640, 7)))",
    );
    game.hit("Sun-Marked Goanna", 200, PHYSICAL);
    game.fight("none('Sun-Marked Goanna')");
    expect(&game, "Omens.Goanna", 1);

    // The door of the lyre.
    let door = Position::new(33_793, 31_474, 9);
    quests(&game, &[("Thirteen.Lyre", 1)]);
    game.fight("me:teleport(at(33793, 31475, 9))");
    game.use_at(door, 9558, UseOn::Itself { window: 1 });
    game.fight("assert(me:position() == at(33793, 31475, 9))");
    quests(&game, &[("Thirteen.Lyre", 2)]);
    game.use_at(door, 9558, UseOn::Itself { window: 1 });
    game.fight("assert(me:position() == at(33793, 31474, 9)) me:teleport(at(33793, 31472, 9))");
    let bag = Position::new(33_792, 31_472, 9);
    game.use_at(bag, 2853, UseOn::Itself { window: 1 });
    game.fight("assert(me:carries(31447) == 1)");
    quiet(&complaints);
}
