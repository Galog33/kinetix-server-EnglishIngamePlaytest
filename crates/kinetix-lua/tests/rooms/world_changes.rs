// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The mage in his tower in Zao and the one below Edron.

use super::*;

const HELPERS: &str = "local B = ''
    local function q(name, value, who) who = who or me if value then who:set_quest(B .. name, value) else return who:quest(B .. name) end end
    local function told(value, name, who) assert(q(name, nil, who) == value, name .. ' ' .. q(name, nil, who)) end
    local function is(x, y, z, who) who = who or me assert(who:position() == at(x, y, z), tostring(who:position()) .. ' is not ' .. tostring(at(x, y, z))) end
    local function go(x, y, z, who) (who or me):teleport(at(x, y, z)) end
    local function has(kind, x, y, z) return world.tile(at(x, y, z)):item(kind) ~= nil end
    local function count(name) return #world.creatures_named(name) end
    local function there(name, amount) assert(count(name) == amount, count(name) .. ' of ' .. name) end
    local function carries(kind, amount) assert(me:carries(kind) == amount, kind .. ' x' .. me:carries(kind)) end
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

#[test]
#[ignore = "needs the content and the map"]
fn mages_tower_opens_and_falls() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    game.pass(1);
    step(
        &game,
        "there('Energized Raging Mage', 0) assert(not has(10840, 33143, 31527, 2), 'portal') world.set_data('mages_tower.yielothax', nil)",
    );
    game.wait(8 * 3_600_000);
    step(&game, "there('Energized Raging Mage', 1) assert(has(10840, 33143, 31527, 2), 'portal')
        go(33141, 31530, 2) go(33142, 31531, 2, team[2]) go(33143, 31527, 2, team[3]) is(32942, 31594, 8, team[3]) go(33142, 31529, 3, team[3])");
    game.hit("Energized Raging Mage", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "fall('Energized Raging Mage') there('Energized Raging Mage', 1) there('Raging Mage', 0) world.set_data('mages_tower.yielothax', 1999) world.monster('Yielothax', at(33144, 31531, 2))",
    );
    game.hit("Yielothax", 100, "COMBAT_PHYSICALDAMAGE");
    step(&game, "assert(world.data('mages_tower.yielothax') == 2000) assert(me:data('quests.mages_tower.yielothax') == 1, 'mine') me:set_data('quests.mages_tower.yielothax', 250) fall('Energized Raging Mage') there('Energized Raging Mage', 0) there('Raging Mage', 1) is(33142, 31529, 3, team[2])
        go(33142, 31531, 2, team[3]) assert(team[3]:position().z == 3) is(33141, 31530, 2)");
    game.hit("Raging Mage", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "assert(me:data('quests.mages_tower.yielothax') == nil) fall('Raging Mage') there('Raging Mage', 0)",
    );
    game.pass(301);
    step(&game, "assert(not has(10840, 33143, 31527, 2), 'closed')");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn masters_voice_waves() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    // Nearly all of the slime is gone already, all but one piece.
    step(
        &game,
        "local kept me:hand(12077) for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do local piece = tile and tile:item(kind) if piece then me:set_data('test.slime', (me:data('test.slime') or 0) + 1) end end end end math.random = function(one, two) return two and one or 1 end",
    );
    let slime = game.number("me:data('test.slime')");
    assert!(slime > 300, "{slime} pieces");
    for _ in 0..slime {
        step(
            &game,
            "for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do if tile and tile:item(kind) then go(x, y, 9) me:set_data('test.kind', kind) return end end end end",
        );
        let here = game.position();
        let kind = game.number("me:data('test.kind')").try_into().unwrap();
        game.later(6);
        game.use_with(12_077, here, kind);
    }
    // Who did not help is out, and does not get in while they fight.
    step(
        &game,
        "local region = world.region({ areas = { { 33300, 31840, 33375, 31925, 9 } } })
        assert(region:contains(me:position()), 'the one who gobbled')
        team[2]:teleport(at(33313, 31850, 9)) assert(team[2]:position() == at(33313, 31846, 8), tostring(team[2]:position()))
        assert(world.tile(at(33313, 31846, 8)):is_free(), 'hallway')",
    );
    for wave in 1..=20 {
        step(
            &game,
            &format!(
                "local many = count('Diamond Servant') assert(many > 20, many .. ' servants in wave {wave}') fall('Diamond Servant')"
            ),
        );
    }
    step(
        &game,
        "there('Diamond Servant', 0) there('Mad Mage', 1) fall('Mad Mage')",
    );
    game.pass(2);
    step(
        &game,
        "local again = 0 for x = 33300, 33375 do for y = 31840, 31925 do local tile = world.tile(at(x, y, 9)) for kind = 12059, 12063 do if tile and tile:item(kind) then again = again + 1 end end end end assert(again == me:data('test.slime'), again)",
    );
    quiet(&complaints);
}

/// Everything that is counted, and what the next day makes of it.
const CHANGES: &str = "local changes = include('world_changes')
    local function set(name, value) changes.counter(name).set(value) end
    local function get(name) return changes.counter(name).get() end
    local function born(name, w, n, e, s, floor, last) local many = 0
        for _, one in ipairs(world.creatures_named(name)) do local p = one:position()
            if p.x >= w and p.x <= e and p.y >= n and p.y <= s and p.z >= floor and p.z <= (last or floor) then many = many + 1 end end return many end
    local function some(name, ...) assert(born(name, ...) > 0, 'no ' .. name) end
    local function none(name, ...) assert(born(name, ...) == 0, born(name, ...) .. ' of ' .. name) end ";

/// Those who are born in a part of the map, which the other tests leave empty.
fn people(game: &Game, from: (u16, u16, u8), to: (u16, u16, u8)) {
    let file =
        std::fs::read_to_string(common::content().join("world/otservbr-monster.xml")).unwrap();
    let mut spawns = kinetix_data::spawns::read(&file).unwrap();
    spawns.retain(|it| {
        let at = it.position;
        (from.0..=to.0).contains(&at.x)
            && (from.1..=to.1).contains(&at.y)
            && (from.2..=to.2).contains(&at.z)
    });
    let (born, unknown) = game.world.borrow_mut().populate(&spawns);
    assert!(born > 0 && unknown.is_empty(), "{born} born, {unknown:?}");
}

/// The world as it is a day later, with what was counted until then.
fn next_day(game: &mut Game, counted: &str) {
    step(game, &format!("{CHANGES}{counted}"));
    game.later(24 * 3_600);
    game.wait(24 * 3_600_000);
    game.pass(3);
}

#[test]
#[ignore = "needs the content and the map"]
fn demons_of_the_war_call_their_leaders() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    people(&game, (33_200, 31_895, 12), (33_320, 31_965, 13));
    let west = "33200, 31895, 33243, 31965, 12, 13";
    let east = "33244, 31895, 33320, 31965, 12, 13";
    step(
        &game,
        &format!("{CHANGES} none('Shaburak Lord', {west}) none('Askarak Lord', {east})"),
    );
    next_day(&mut game, "set('demon_war.askarak', 99)");
    step(&game, &format!("{CHANGES} none('Shaburak Lord', {west})"));
    next_day(&mut game, "set('demon_war.askarak', 150)");
    step(
        &game,
        &format!(
            "{CHANGES} some('Shaburak Lord', {west}) none('Shaburak Prince', {west}) none('Askarak Lord', {east}) assert(get('demon_war.askarak') == 0)"
        ),
    );
    next_day(&mut game, "set('demon_war.askarak', 150)");
    step(
        &game,
        &format!("{CHANGES} some('Shaburak Prince', {west}) some('Shaburak Demon', {west})"),
    );
    next_day(
        &mut game,
        "set('demon_war.lead', 0) set('demon_war.shaburak', 500)",
    );
    step(
        &game,
        &format!("{CHANGES} some('Askarak Prince', {east}) none('Shaburak Lord', {west})"),
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn serpent_wakes_and_sleeps_again() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    people(&game, (33_330, 31_590, 13), (33_640, 31_890, 15));
    let sea = "33330, 31590, 33640, 31890, 13, 15";
    step(
        &game,
        &format!(
            "{CHANGES} some('Seacrest Serpent', {sea}) none('Renegade Quara Predator', {sea}) set('sea_serpent.slain', 1999)
            local one = world.creatures_named('Seacrest Serpent')[1] go(one:position().x, one:position().y, one:position().z) one:hurt(one:health())"
        ),
    );
    game.pass(3);
    step(
        &game,
        &format!(
            "{CHANGES} assert(get('sea_serpent.awake') == 1) some('Renegade Quara Predator', {sea}) none('Seacrest Serpent', {sea}) none('Quara Predator', {sea})
            set('sea_serpent.renegades', 1999) local one = world.creatures_named('Renegade Quara Pincher')[1] one:hurt(one:health())"
        ),
    );
    game.pass(3);
    step(
        &game,
        &format!(
            "{CHANGES} assert(get('sea_serpent.awake') == 0) some('Seacrest Serpent', {sea}) none('Renegade Quara Predator', {sea})"
        ),
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn tomb_of_horestis_loses_and_regains_its_undead() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    people(&game, (32_900, 32_700, 8), (33_010, 32_820, 12));
    people(&game, (32_980, 32_400, 7), (33_330, 32_700, 7));
    let first = "32900, 32700, 33010, 32820, 8";
    let last = "32900, 32700, 33010, 32820, 12";
    let desert = "32980, 32400, 33330, 32700, 7";
    // One jar: only its floor changes.
    next_day(&mut game, "set('mummys_curse.broken', 1)");
    step(
        &game,
        &format!(
            "{CHANGES} none('Tomb Servant', {first}) some('Grave Robber', {first}) some('Death Priest', {last}) assert(has(12506, 32991, 32721, 8) and has(12511, 32979, 32737, 12), 'jars') there('Horestis', 0)"
        ),
    );
    next_day(&mut game, "set('mummys_curse.broken', 31)");
    step(
        &game,
        &format!(
            "{CHANGES} there('Horestis', 1) assert(not has(1603, 32942, 32754, 12), 'wall') go(32943, 32790, 12) fall('Horestis')"
        ),
    );
    game.pass(2);
    step(
        &game,
        &format!("{CHANGES} assert(get('mummys_curse.desecrated') == 1)"),
    );
    next_day(&mut game, "");
    step(
        &game,
        &format!(
            "{CHANGES} some('Honour Guard', {desert}) none('Death Priest', {last}) some('Stalker', {last}) there('Horestis', 0)"
        ),
    );
    next_day(&mut game, "set('mummys_curse.guards', 100)");
    step(
        &game,
        &format!(
            "{CHANGES} none('Honour Guard', {desert}) some('Death Priest', {last}) some('Tomb Servant', {first}) assert(has(12511, 32991, 32721, 8) and has(1603, 32942, 32754, 12), 'as before')"
        ),
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn deer_leave_and_the_lake_gets_dirty() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    people(&game, (32_200, 31_550, 7), (32_850, 31_960, 7));
    let woods = "32200, 31550, 32850, 31960, 7";
    next_day(&mut game, "");
    step(
        &game,
        &format!(
            "{CHANGES} some('White Deer', {woods}) none('Starving Wolf', {woods}) assert(not has(12558, 32613, 32655, 7), 'clean')"
        ),
    );
    // A corpse thrown into the water of the lake counts.
    let shore = Position::new(32_595, 32_664, 7);
    game.place(shore);
    step(&game, "world.create(3994, 1, me:position())");
    let order = kinetix_game::MoveOrder {
        from: Spot::Tile(shore),
        stack: game.index_of(shore, 3994),
        type_id: 3994,
        to: Spot::Tile(Position::new(32_597, 32_665, 7)),
        count: 1,
    };
    game.world
        .borrow_mut()
        .move_item(game.player, order, game.now);
    game.engine.settle(game.now);
    step(
        &game,
        &format!(
            "{CHANGES} assert(get('twisted_waters.corpses') == 1, get('twisted_waters.corpses'))"
        ),
    );
    next_day(
        &mut game,
        "set('overhunting.deer', 100) set('twisted_waters.corpses', 1000)",
    );
    step(
        &game,
        &format!(
            "{CHANGES} none('White Deer', {woods}) some('Starving Wolf', {woods})
            local dirty, clean = 0, 0
            for x = 32596, 32641 do for y = 32631, 32672 do for _, kind in ipairs(world.tile(at(x, y, 7)) and world.tile(at(x, y, 7)):types() or {{}}) do
                if kind >= 12558 and kind <= 12594 then dirty = dirty + 1 elseif kind >= 4597 and kind <= 4614 then clean = clean + 1 end end end end
            assert(dirty > 400 and clean == 0, dirty .. ' dirty, ' .. clean .. ' clean')
            local wolf = world.creatures_named('Starving Wolf')[1] wolf:teleport(at(32599, 31748, 7)) assert(has(12369, 32599, 31748, 7), 'captured')"
        ),
    );
    next_day(
        &mut game,
        "set('overhunting.wolves', 250) set('twisted_waters.caught', 1000)",
    );
    step(
        &game,
        &format!(
            "{CHANGES} some('White Deer', {woods}) none('Starving Wolf', {woods}) assert(get('twisted_waters.dirty') == 0)"
        ),
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn mini_changes_bring_their_creatures() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:give(2854) local changes = include('mini_changes')
        for name, camp in pairs({ ['Shadow Tomb'] = 5, ['Tarpit Tomb'] = 4, ['Northeast of the Ruins'] = 3 }) do
            for _, one in ipairs(world.creatures_named('Nomad')) do one:vanish() end
            assert(changes.open('nomads', name)) there('Nomad', camp) end
        for _, one in ipairs(world.creatures_named('Nomad')) do one:vanish() end
        assert(changes.open('nomads', 'Ancient Ruins')) there('Nomad', 4)
        for _, one in ipairs(world.creatures_named('Terrified Elephant')) do one:vanish() end
        assert(changes.open('stampede', 'Tiquanda')) there('Terrified Elephant', 16)
        assert(changes.open('poacher_caves', 'Poachers')) go(33201, 32618, 7)",
    );
    let chest = Position::new(33_201, 32_617, 7);
    game.use_at(chest, 2472, UseOn::Itself { window: 1 });
    step(&game, "carries(3032, 3) carries(9057, 1)");
    game.use_at(chest, 2472, UseOn::Itself { window: 1 });
    step(&game, "carries(3032, 3)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn souls_are_freed_and_spears_wake_the_dead() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    people(&game, (32_700, 31_845, 11), (32_760, 31_895, 11));
    step(
        &game,
        "local soul = world.creatures_named('Tainted Soul')[1] go(soul:position().x, soul:position().y, soul:position().z) me:give(22009) me:set_data('quests.tainted_souls', 99)
        for _, one in ipairs(world.creatures_named('Tainted Soul')) do if one ~= soul then one:vanish() end end",
    );
    let soul = game.world.borrow().creatures_named("Tainted Soul")[0];
    game.use_carried(22_009, UseOn::Creature(soul));
    step(
        &game,
        "there('Redeemed Soul', 1) assert(me:data('quests.tainted_souls') == 100)",
    );
    game.pass(3);
    step(&game, "there('Tainted Soul', 0)");
    game.pass(30);
    step(
        &game,
        "there('Redeemed Soul', 0) go(32708, 31860, 11) go(32708, 31859, 11) is(32704, 31819, 12) there('Ekatrix', 1) go(32699, 31819, 12) go(32699, 31820, 12) is(32709, 31861, 11) go(32708, 31859, 11) is(32709, 31861, 11)
        math.random = function(one, two) return two and one or 1 end world.monster('Iks Chuka', at(34000, 31856, 8)) go(34001, 31858, 8)",
    );
    step(
        &game,
        "for _, one in ipairs(world.creatures_named('Iks Chuka')) do if one:position():distance(at(34000, 31856, 8)) < 4 then one:hurt(one:health()) break end end",
    );
    game.pass(1);
    step(&game, "there('Iks Churrascan', 5) fall('Iks Churrascan')");
    game.pass(1);
    step(&game, "there('Iks Ahpututu', 1)");
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn an_isle_is_laid_bare_and_a_volcano_erupts() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "me:give(2854) local changes = include('mini_changes')
        changes.close('down_the_drain') changes.close('fire_from_the_earth')
        for _, one in ipairs(world.creatures_named('Water Elemental')) do one:vanish() end
        assert(changes.open('down_the_drain', 'Outlaw Camp'))
        local isle = world.region({ areas = { { 32575, 32296, 32612, 32330, 7 } } })
        local cave = world.region({ areas = { { 32575, 32296, 32612, 32330, 8 } } })
        assert(#isle:monsters('Water Elemental') == 1, #isle:monsters('Water Elemental'))
        assert(#cave:monsters('Water Elemental') >= 3, #cave:monsters('Water Elemental'))
        -- From the camp to the hole, square by square.
        local open, seen, found = { at(32597, 32303, 7) }, {}, false
        while #open > 0 and not found do
            local here = table.remove(open)
            for _, by in ipairs({ { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } }) do
                local place = here:offset(by[1], by[2])
                local tile = world.tile(place)
                found = found or place == at(32590, 32314, 7)
                if not seen[tostring(place)] and place.x < 32600 and tile and tile:is_free() then
                    seen[tostring(place)] = true
                    open[#open + 1] = place
                end
            end
        end
        assert(found, 'no way to the hole')
        assert(world.tile(at(32590, 32314, 7)):changes_floor())
        go(32590, 32315, 7)",
    );
    game.hit("Water Elemental", 1, "COMBAT_PHYSICALDAMAGE");
    step(
        &game,
        "for _, one in ipairs(world.creatures_named('Water Elemental')) do if #one:hurt_by() > 0 then one:hurt(one:health()) end end
        assert(me:data('achievements.Down the Drain-progress') == 1, me:data('achievements.Down the Drain-progress'))",
    );
    people(&game, (32_044, 32_584, 2), (32_090, 32_625, 7));
    step(
        &game,
        "local changes, volcano = include('mini_changes'), world.region({ areas = { { 32044, 32584, 32090, 32625, 2, 7 } } })
        local function many(name) return #volcano:monsters(name) end
        include('volcano').rest()
        assert(many('Stone Golem') > 20 and many('Dragon') > 3 and many('Diabolic Imp') == 0 and many('Demon') == 0)
        changes.close('fire_from_the_earth') assert(changes.open('fire_from_the_earth', 'Goroma'))
        assert(many('Dragonling') > 0, 'no dragonling') assert(many('Diabolic Imp') > 5, many('Diabolic Imp')) assert(many('Dragon Lord') > 3)
        assert(many('Stone Golem') == 0, 'golems')",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn armenius_takes_some_to_his_cellar() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "local cellar = include('quests/armenius') assert(cellar.fetch(me, true))
        assert(cellar.CELLAR:contains(me:position())) assert(#cellar.CELLAR:monsters('Armenius') == 1)
        assert(not cellar.fetch(me, true))
        local found for _, one in ipairs(me:achievements()) do found = found or (one.name or one) == 'His True Face' end assert(found)
        cellar.CELLAR:monsters('Armenius')[1]:hurt(100000)",
    );
    game.live(1_000);
    step(
        &game,
        "local cellar = include('quests/armenius') assert(me:position() == cellar.OUT, tostring(me:position()))",
    );
    quiet(&complaints);
}

#[test]
#[ignore = "needs the content and the map"]
fn a_bored_witch_makes_up_spiders() {
    let mut game = begin();
    let (complaints, _guard) = Complaints::listen();
    step(
        &game,
        "assert(#world.creatures_named('Wyda') == 0) world.npc('Wyda', at(32722, 31974, 6))
        assert(include('mini_changes').open('bored', 'Wyda'))",
    );
    game.live(2_000);
    step(
        &game,
        "local spiders = {}
        for _, one in ipairs(world.creatures_named('Giant Spider')) do
            local p = one:position()
            if math.abs(p.x - 32719) <= 9 and math.abs(p.y - 31980) <= 9 and one:max_health() == 20 then spiders[#spiders + 1] = p end
        end
        assert(#spiders == 3, #spiders)",
    );
    // Whoever comes by the ladder can walk to each of them, once those that
    // stand in the way are gone.
    game.place(Position::new(32_719, 31_979, 7));
    game.world.borrow_mut().add_speed(game.player, 1_000);
    for left in (1..=3).rev() {
        let around = (32_690..=32_748).flat_map(|x| (31_951..=32_009).map(move |y| (x, y)));
        let spiders: Vec<_> = around
            .flat_map(|(x, y)| {
                let world = game.world.borrow();
                let there: Vec<_> = world.creatures_at(Position::new(x, y, 7)).collect();
                there
            })
            // They walk about, so they may be far from where they came.
            .filter(|&it| {
                let world = game.world.borrow();
                world.creature(it).is_some_and(|it| it.max_health() == 20)
            })
            .collect();
        let reached = spiders.iter().copied().find(|&spider| {
            game.told();
            game.world.borrow_mut().follow(game.player, Some(spider));
            game.live(1_000);
            !game.told().iter().any(|it| it == "There is no way.")
        });
        let reached = reached.unwrap_or_else(|| {
            let world = game.world.borrow();
            let where_is = |&id: &_| {
                world
                    .creature(id)
                    .map(|it| (it.name.to_string(), it.position()))
            };
            let left_at: Vec<_> = spiders.iter().map(where_is).collect();
            let from = world.creature(game.player).unwrap().position();
            panic!("{left} out of reach of {from:?}: {left_at:?}")
        });
        game.world.borrow_mut().remove_creature(reached);
    }
    quiet(&complaints);
}
