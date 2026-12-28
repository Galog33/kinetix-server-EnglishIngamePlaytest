// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The Rotten Blood: the pool, the charges, the taints of Bakragore and the
//! five fights.

use super::*;

fn begin() -> Game {
    let mut game = start();
    stand(&mut game, 1);
    game
}

fn spot(x: i64, y: i64, z: i64) -> Position {
    Position::new(
        x.try_into().unwrap(),
        y.try_into().unwrap(),
        z.try_into().unwrap(),
    )
}

fn use_it(game: &mut Game, at: Position) {
    game.stand_beside(at);
    let kind = *game.types_at(at).last().unwrap();
    game.use_at(at, kind, UseOn::Itself { window: 1 });
}

/// The boss falls, and someone of the team did it.
fn falls(game: &Game, boss: &str, member: u32) {
    game.fight(&format!(
        "local boss = only([[{boss}]]) boss:credit(team[{member}], 100) boss:hurt(100000000) none([[{boss}]])"
    ));
}

/// Gives the taints of so many of the four to someone of the team.
fn taint(game: &Game, member: u32, count: u32, last: bool) {
    game.fight(&format!(
        "local names, bosses = {{ 'Murcion', 'Chagorz', 'Ichgahal', 'Vemiath' }}, {{}}
        for index = 1, {count} do bosses[index] = names[index] end
        team[{member}]:set_data('rotten_blood.taints', {{ bosses = bosses, final = {last} or nil, changed = time() }})"
    ));
}

fn taints_of(game: &Game, member: u32) -> i64 {
    game.number(&format!(
        "#(team[{member}]:data('rotten_blood.taints') or {{ bosses = {{}} }}).bosses"
    ))
}

fn is_marked(game: &Game, member: u32) -> bool {
    game.number(&format!(
        "(team[{member}]:data('rotten_blood.taints') or {{}}).final and 1 or 0"
    )) == 1
}

fn charges(game: &Game, area: &str) -> i64 {
    game.number(&format!("me:data('rotten_blood.charges.{area}') or 0"))
}

#[test]
#[ignore = "needs the content and the map"]
fn rotten_blood_ways_ask_for_blood_and_charges() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // The pool throws out whoever gave nothing.
    let pool = "me:teleport(at(32953, 32399, 9)) me:teleport(at(32953, 32398, 9))";
    game.fight(&format!(
        "me:set_health(me:max_health()) {pool}
        assert(me:position():distance(at(32955, 32398, 9)) <= 1, tostring(me:position()))
        near(me, 80)"
    ));
    let plate = game.number("(function() for x = 32940, 32965 do for y = 32385, 32410 do local tile = world.tile(at(x, y, 9))
        if tile and tile:item(43891) then return x * 100000 + y end end end return 0 end)()");
    assert!(plate > 0, "there is no plate");
    let plate = spot(plate / 100_000, plate % 100_000, 9);
    let offer = |game: &mut Game| {
        game.stand_beside(plate);
        game.use_at(plate, 43_891, UseOn::Itself { window: 1 });
    };
    offer(&mut game);
    was_told(&game, "Perhaps the inquisition knows more");
    game.fight("me:set_data('rotten_blood.access', 1)");
    offer(&mut game);
    was_told(&game, "Find the keeper of the sanguine tears");
    game.fight("me:give(32594, 2)");
    offer(&mut game);
    was_told(&game, "to seal this trade");
    offer(&mut game);
    was_told(&game, "Your sacrifice has been accepted");
    offer(&mut game);
    was_told(&game, "Go forth and bedew your root");
    game.fight(&format!(
        "assert(me:carries(32594) == 0) {pool} assert(me:position() == at(34070, 31975, 14), tostring(me:position()))
        me:teleport(at(34070, 31974, 14)) assert(me:position() == at(32955, 32398, 9), tostring(me:position()))"
    ));

    // Beyond it the Bloodshade comes first.
    let roots = Position::new(34_092, 31_978, 14);
    use_it(&mut game, roots);
    was_told(&game, "You should pay respect to the Bloodshade");
    game.fight("me:set_data('rotten_blood.access', 5)");
    use_it(&mut game, roots);
    game.fight("assert(me:position() == at(33842, 31651, 13), tostring(me:position()))");

    // One charge every twenty seconds, fifteen from each reservoir.
    stand(&mut game, 60);
    let by_itself = charges(&game, "roots");
    assert!((2..=3).contains(&by_itself), "{by_itself}");
    let reservoirs = [
        (33_839, 31_728, 14),
        (33_864, 31_739, 14),
        (33_904, 31_729, 14),
        (33_923, 31_712, 14),
        (33_902, 31_697, 14),
    ];
    for (x, y, z) in reservoirs {
        let at = Position::new(x, y, z);
        use_it(&mut game, at);
        use_it(&mut game, at);
    }
    was_told(&game, "You have to wait a while");
    let all = charges(&game, "roots");
    assert!((77..=80).contains(&all), "{all}");
    let murcion = Position::new(33_905, 31_693, 15);
    use_it(&mut game, murcion);
    was_told(&game, "You need 100 rotten charges to face Murcion");
    game.fight("me:set_data('rotten_blood.charges.roots', 99) me:teleport(at(33842, 31651, 13))");
    stand(&mut game, 21);
    was_told(&game, "You are fully charged. Murcion can be faced now.");
    use_it(&mut game, murcion);
    game.fight("assert(me:position() == at(32971, 32368, 15), tostring(me:position()))");

    // An obelisk breaks for a while.
    game.fight(
        "me:teleport(at(34101, 31830, 14))
        local found
        for x = 33985, 34140 do for y = 31808, 31935 do for z = 13, 15 do
            local tile = world.tile(at(x, y, z))
            for kind = 43792, 43800, 2 do if tile and tile:item(kind) then found = { x, y, z, kind } end end
        end end end
        world.set_data('test.obelisk', found)",
    );
    let part =
        |game: &Game, index: u32| game.number(&format!("world.data('test.obelisk')[{index}]"));
    let obelisk = spot(part(&game, 1), part(&game, 2), part(&game, 3));
    let kind = u16::try_from(part(&game, 4)).unwrap();
    game.stand_beside(obelisk);
    let before = charges(&game, "core");
    game.use_at(obelisk, kind, UseOn::Itself { window: 1 });
    assert_eq!(charges(&game, "core"), before + 15);
    assert!(game.types_at(obelisk).contains(&(kind + 1)));
    game.pass(11);
    assert!(game.types_at(obelisk).contains(&kind));

    // The last door asks for the four taints.
    let last = Position::new(34_106, 32_054, 13);
    use_it(&mut game, last);
    was_told(&game, "You still need to defeat");
    taint(&game, 1, 4, false);
    use_it(&mut game, last);
    game.fight("assert(me:position() == at(33071, 32403, 15), tostring(me:position()))");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rotten_blood_taints_make_it_worse() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.world.borrow_mut().choose_luck(7);
    let hurt = |game: &mut Game| {
        game.fight("me:set_health(me:max_health() - 1000)");
        let before = game.number("me:health()");
        game.engine
            .run_old(
                "a blow",
                "local player = Player('Tester')
                monster = monster or Game.createMonster('Rat', player:getPosition(), true, true)
                monster:setMaxHealth(1000000) monster:addHealth(1000000)
                doTargetCombatHealth(monster, player, COMBAT_LIFEDRAIN, -200, -200, 0, ORIGIN_MELEE)",
            )
            .unwrap();
        game.engine.settle(game.now);
        before - game.number("me:health()")
    };
    let inside = "me:teleport(at(34092, 31979, 14)) me:teleport(at(33842, 31651, 13))";
    for (count, last, wanted) in [
        (3, false, 200),
        (4, false, 228),
        (3, true, 200),
        (4, true, 242),
    ] {
        taint(&game, 1, count, last);
        game.fight(inside);
        let took = hurt(&mut game);
        assert!(took.abs_diff(wanted) <= 2, "{count} {last}: {took}");
    }

    // A Bloodjaw rises from some of those that fall.
    taint(&game, 2, 4, true);
    game.fight("team[2]:teleport(at(33842, 31651, 13))");
    let fallen = game.number(
        "(function() for _ = 1, 150 do
            local one = world.monster('Bloated Man-Maggot', me:position()) one:credit(team[2], 100) one:hurt(one:health())
        end return 1 end)()",
    );
    assert_eq!(fallen, 1);
    game.fight("me:set_immune(true)");
    game.pass(1);
    let risen = game.number("#world.creatures_named('Bloodjaw')");
    assert!((4..=30).contains(&risen), "{risen}");
    game.fight("for _, one in ipairs(world.creatures_named('Bloodjaw')) do one:vanish() end");

    // Those far away change places with it now and then.
    game.fight(
        "for _ = 1, 6 do world.monster('Bloated Man-Maggot', me:position():offset(4, 0)) end
        me:teleport(at(33842, 31651, 13)) world.set_data('test.moved', 0)
        me:when('steps', function() world.set_data('test.moved', world.data('test.moved') + 1) end)",
    );
    for second in 0..90 {
        game.pass(1);
        assert!(game.number("me:max_health()") > 4_000, "{second}");
    }
    assert!(game.number("world.data('test.moved')") > 0);
    // Outside nothing of it works.
    game.fight("me:when('steps', nil) me:set_immune(false) me:teleport(at(32955, 32398, 9))");
    assert!(hurt(&mut game).abs_diff(200) <= 2);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rotten_blood_murcion_and_ichgahal() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // What Murcion leaves behind hurts, and cures him.
    game.fight(
        "me:set_data('rotten_blood.charges.roots', 100)
        begin('Murcion', 1) assert(me:data('rotten_blood.charges.roots') == nil)
        me:set_immune(true)
        local boss = only('Murcion') boss:teleport(at(33009, 32363, 15)) boss:teleport(at(33009, 32364, 15))
        assert(world.tile(at(33009, 32363, 15)):item(42851))
        assert(#world.creatures_named('Elder Bloodjaw') == 2)",
    );
    game.fight(
        "local boss = only('Murcion') boss:hurt(100000) local before = boss:health()
        boss:teleport(at(33009, 32363, 15)) assert(boss:health() - before >= 15000, boss:health() - before)
        me:set_immune(false) me:set_health(me:max_health())
        local mould = world.tile(at(33009, 32364, 15)):item(42851) assert(mould)
        me:teleport(at(33009, 32364, 15)) near(me, 87.5, 2)",
    );
    stand(&mut game, 30);
    let mushrooms = game.number("#world.creatures_named('Mushroom')");
    assert!((1..=8).contains(&mushrooms), "{mushrooms}");
    // A mushroom bursts for whoever gets near.
    game.fight("me:set_immune(true) world.boss_room_of('Murcion'):bring('Mushroom', me:position():offset(1, 0))");
    let before = game.number("#world.creatures_named('Mushroom')");
    game.pass(3);
    assert!(game.number("#world.creatures_named('Mushroom')") <= before);
    falls(&game, "Murcion", 1);
    game.pass(1);
    assert_eq!(taints_of(&game, 1), 1);

    // Spores ripen under whoever steps on them.
    game.fight(
        "begin('Ichgahal', 2) local boss = only('Ichgahal')
        boss:teleport(at(33008, 32334, 15)) boss:teleport(at(33008, 32335, 15))
        assert(world.tile(at(33008, 32334, 15)):item(43294))",
    );
    game.pass(5);
    game.fight(
        "local room = world.boss_room_of('Ichgahal') local found
        for _, track in pairs(room.tracks) do if track.item:exists() and track.item:type() == 43295 then found = track end end
        assert(found, 'no funghi') local place = found.item:position()
        team[2]:teleport(place) assert(found.item:type() == 43296, found.item:type())",
    );
    falls(&game, "Ichgahal", 2);
    game.pass(1);
    assert_eq!(taints_of(&game, 2), 1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rotten_blood_chagorz_and_vemiath() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.fight("begin('Chagorz', 1)");
    // The energy grows, and each step lets some of it out.
    stand(&mut game, 5);
    game.fight(
        "local room = world.boss_room_of('Chagorz') local has = room.energy[me:name()]
        assert(has and has >= 6 and has <= 12, has)
        local here = me:position() local there = me:free_place(here, 1, true)
        me:teleport(there) assert(room.energy[me:name()] == has - 1)
        assert(world.tile(here):item(43927))",
    );
    // A pillar chains whoever stands beside it.
    game.fight(
        "local room = world.boss_room_of('Chagorz')
        for _, one in ipairs(world.creatures_named('Pillar of Dark Energy')) do one:vanish() end
        room:bring('Pillar of Dark Energy', me:free_place(me:position(), 1))",
    );
    stand(&mut game, 3);
    game.fight("local room = world.boss_room_of('Chagorz') assert((room.stacks[me:name()] or 0) >= 8, room.stacks[me:name()])");
    // The charge: an Elder Bloodjaw on it cleans the place.
    stand(&mut game, 82);
    game.fight(
        "local room = world.boss_room_of('Chagorz') assert(room.charge, 'no charge')
        me:teleport(room.at:offset(2, 0))
        local jaw = world.creatures_named('Elder Bloodjaw')[1] jaw:teleport(room.at)
        assert(room.pure and not room.charge and room.energy[me:name()] == 0)",
    );
    game.pass(1);
    game.fight("none('Elder Bloodjaw') only('Chagorz')");
    stand(&mut game, 16);
    game.fight("assert(not world.boss_room_of('Chagorz').pure and #world.creatures_named('Elder Bloodjaw') == 2)");
    // The next one explodes.
    stand(&mut game, 60);
    game.fight("for _, jaw in ipairs(world.creatures_named('Elder Bloodjaw')) do jaw:vanish() end");
    stand(&mut game, 24);
    let told = game.told().join(" ");
    for text in [
        "The rotten charge is going to explode!",
        "THE ROTTEN CHARGE WILL EXPLODE SOON!",
    ] {
        assert!(told.contains(text), "{told}");
    }
    falls(&game, "Chagorz", 1);
    game.pass(1);
    assert_eq!(taints_of(&game, 1), 1);

    game.fight("begin('Vemiath', 2)");
    stand(&mut game, 5);
    game.fight(
        "local who = team[2] local here = who:position() who:teleport(who:free_place(here, 1, true))
        assert(world.tile(here):item(43589))",
    );
    falls(&game, "Vemiath", 2);
    game.pass(1);
    assert_eq!(taints_of(&game, 2), 1);
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn rotten_blood_bakragore_and_his_burden() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    let devourer = Position::new(33_076, 32_389, 15);
    let extractor = Position::new(33_074, 32_390, 15);
    // The essence goes in, is given, taken back and given again.
    game.fight("me:give(43501, 1)");
    game.fight("me:set_data('rotten_blood.essences', { Murcion = true }) me:take(43501, 1)");
    use_it(&mut game, devourer);
    was_told(&game, "You still need to defeat");
    taint(&game, 1, 4, true);
    use_it(&mut game, devourer);
    was_told(
        &game,
        "The difficulty of the upcoming battle has increased!",
    );
    assert!(game.types_at(devourer).contains(&43_498));
    use_it(&mut game, extractor);
    assert!(game.types_at(devourer).contains(&43_497));
    game.fight("assert(me:carries(43501) == 1 and not me:data('rotten_blood.essences')) me:take(43501, 1) me:set_data('rotten_blood.essences', { Murcion = true })");
    use_it(&mut game, devourer);
    // Whoever leaves takes it along.
    game.fight("me:teleport(at(34106, 32052, 13))");
    game.pass(1);
    assert!(game.types_at(devourer).contains(&43_497));
    game.fight("assert(me:data('rotten_blood.essences').Murcion)");
    use_it(&mut game, devourer);

    game.fight(
        "begin('Bakragore', 1)
        only('Echo Of Murcion') assert(#world.creatures_named('Elder Bloodjaw') == 4)
        assert(not me:data('rotten_blood.essences'))
        me:set_immune(true)",
    );
    assert!(game.types_at(devourer).contains(&43_497));
    game.fight("only('Echo Of Murcion'):hurt(100000000)");
    stand(&mut game, 12);
    game.fight("none('Echo Of Murcion') assert(#world.creatures_named('Elder Bloodjaw') == 5)");
    stand(&mut game, 5);
    let pillars = game.number("#world.creatures_named('Pillar of Dark Energy')");
    let mushrooms = game.number("#world.creatures_named('Mushroom')");
    assert!(
        (1..=4).contains(&pillars) && mushrooms <= 4,
        "{pillars} {mushrooms}"
    );
    falls(&game, "Bakragore", 1);
    game.pass(1);
    assert_eq!(taints_of(&game, 1), 0);
    assert!(is_marked(&game, 1));
    game.fight("assert(me:data('rotten_blood.won'))");

    // Who loses to him loses two of the four.
    taint(&game, 2, 4, false);
    game.fight("begin('Bakragore', 2) me:teleport(at(34106, 32052, 13)) team[2]:teleport(at(34106, 32052, 13))");
    game.pass(8);
    game.fight("none('Bakragore')");
    assert_eq!(taints_of(&game, 2), 2);
    quiet(&complaints);
}
