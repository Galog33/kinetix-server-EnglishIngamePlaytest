// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The scripts of Canary on the real map. Needs its folder:
//!
//! `cargo test --release -p kinetix-lua --test datapack -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing)]

mod common;

use std::{
    collections::{BTreeMap, BTreeSet},
    fs,
};

use common::{Game, own_scripts};
use kinetix_core::{Attribute, Data, Position};
use kinetix_data::{items::ItemTypes, map::BaseMap};
use kinetix_game::{UseOn, World};
use kinetix_lua::Folders;

const ITSELF: UseOn = UseOn::Itself { window: 0 };
const BACKPACK: u16 = 2854;

#[test]
#[ignore = "needs the content and the map"]
fn ranged_weapons_and_special_ammunition_load_from_the_real_assets() {
    use kinetix_data::gear::{Ammunition, Arm};

    let (game, report) = Game::on_the_real_map();
    assert!(
        report
            .broken
            .iter()
            .all(|error| !error.contains("weapons/"))
    );
    let world = game.world.borrow();
    let types = world.item_types();
    for (id, breaks) in [
        (1781, 3),
        (3277, 3),
        (3287, 10),
        (3298, 7),
        (3347, 6),
        (7366, 9),
        (7367, 1),
        (7368, 33),
        (7378, 3),
        (17110, 3),
        (21158, 18),
        (25735, 40),
        (25759, 30),
    ] {
        let gear = types.gear(id).unwrap();
        assert_eq!(gear.arm, Arm::Thrown, "{}", types.name(id));
        assert_eq!(gear.break_chance, breaks, "{}", types.name(id));
        assert!(!gear.remove_count);
        assert!(types.get(id).unwrap().stackable());
    }
    for id in [2992, 53855] {
        let gear = types.gear(id).unwrap();
        assert_eq!(gear.arm, Arm::Thrown);
        assert!(gear.remove_count);
    }
    for id in [
        761, 762, 763, 774, 3447, 3448, 3449, 7364, 7365, 14251, 15793, 16143, 21470, 22119, 25757,
        35901,
    ] {
        assert_eq!(
            types.gear(id).unwrap().arm,
            Arm::Ammunition(Ammunition::Arrow)
        );
        assert!(types.get(id).unwrap().stackable());
    }
    for id in [3446, 3450, 6528, 7363, 14252, 16141, 16142, 25758, 35902] {
        assert_eq!(
            types.gear(id).unwrap().arm,
            Arm::Ammunition(Ammunition::Bolt)
        );
        assert!(types.get(id).unwrap().stackable());
    }
    for variants in [[3449, 22119], [25757, 35901]] {
        let original = &world.special_attacks[&variants[0]];
        let other = &world.special_attacks[&variants[1]];
        assert!(original.area.is_some());
        assert_eq!(original.area, other.area);
        assert_eq!(original.effect, other.effect);
        assert!(original.needs_honor && other.needs_honor);
    }
    for id in [3448, 7366] {
        assert!(!world.special_attacks[&id].afflictions.is_empty());
    }
    use kinetix_core::{Direction, Element};
    for (id, missile, level, physical, element, effect) in [
        (53168, 64, 50, 27, None, 35),
        (53169, 65, 125, 0, Some((Element::Fire, 21)), 37),
        (53170, 66, 125, 0, Some((Element::Earth, 21)), 55),
        (53171, 67, 125, 0, Some((Element::Ice, 21)), 44),
        (53172, 68, 125, 0, Some((Element::Energy, 21)), 38),
    ] {
        let gear = types.gear(id).unwrap();
        assert_eq!(gear.arm, Arm::Ammunition(Ammunition::Arrow));
        assert_eq!(
            (gear.attack, gear.element, gear.level, gear.missile),
            (physical, element, level, missile)
        );
        assert_eq!(gear.max_hit_chance, 100);
        assert!(gear.remove_count && types.get(id).unwrap().stackable());
        assert_eq!(types.get(id).unwrap().weight, 80);
        let special = &world.special_attacks[&id];
        let area = special.area.as_ref().unwrap();
        assert_eq!(area.facing(Direction::North).count(), 13);
        assert_eq!(special.effect, effect);
        assert!(special.needs_honor);
    }
    for (id, capacity, level, weight, bonus) in [
        (55494, 8, 150, 1750, 0),
        (55495, 8, 150, 1750, 4),
        (55496, 8, 150, 1750, 8),
        (55497, 8, 150, 1750, 12),
        (55498, 8, 150, 1750, 20),
        (55750, 6, 0, 1850, 0),
    ] {
        let kind = types.get(id).unwrap();
        assert!(kind.quiver && kind.is_container());
        assert_eq!((kind.capacity, kind.weight), (capacity, weight));
        let gear = types.gear(id).unwrap();
        assert_eq!(gear.level, level);
        assert!(gear.vocations.allow(3) && gear.vocations.allow(7) && !gear.vocations.allow(4));
        let augment = types
            .notes(id)
            .into_iter()
            .flat_map(|notes| &notes.augments)
            .find(|augment| augment.spell.as_ref() == "ethereal spear");
        assert_eq!(
            augment.and_then(|augment| augment.amount).unwrap_or(0),
            bonus * 100
        );
    }
    for (id, attack, hit, level) in [(51760, 0, 1, 0), (52332, 8, 5, 450)] {
        let gear = types.gear(id).unwrap();
        assert_eq!(gear.arm, Arm::Launcher(Ammunition::Arrow));
        assert_eq!(
            (gear.attack, gear.hit_chance, gear.level, gear.range),
            (attack, hit, level, 6)
        );
    }
    drop(world);
    use kinetix_core::{ItemPlace, StoredItem};
    use kinetix_game::slot;
    let mut world = game.world.borrow_mut();
    let player = game.player;
    world
        .creature_mut(player)
        .unwrap()
        .player_mut()
        .unwrap()
        .level = 150;
    world.set_vocation(player, 3);
    let stored = |id, place, type_id, count| StoredItem {
        id,
        place,
        type_id,
        count,
        attributes: None,
    };
    world.equip(
        player,
        vec![
            stored(9_000_001, ItemPlace::Body(slot::LEFT_HAND), 51760, 1),
            stored(9_000_002, ItemPlace::Body(slot::RIGHT_HAND), 55498, 1),
            stored(9_000_003, ItemPlace::Inside(9_000_002), 53169, 20),
        ],
    );
    let facts = world.weapon_facts(player);
    assert_eq!(facts.attack, 21);
    assert_eq!(facts.element, Some((Element::Fire, 21)));
    assert_eq!(
        world.equipment_spell_augment(player, "Ethereal Spear", "base damage"),
        2000
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn equipment_15_40_uses_real_gear_proficiency_imbuements_and_forge_rules() {
    use kinetix_core::{Attributes, Element, ItemPlace, StoredItem};
    use kinetix_data::gear::{Ammunition, Arm, FightSkill};
    use kinetix_game::{Imbuing, TierPower, slot};
    let content = common::content();
    let (game, report) = Game::on_a_day("otservbr.otbm", Position::new(32369, 32241, 7), |world| {
        world.proficiencies = kinetix_data::proficiency::Proficiencies::read(
            &fs::read(content.join("items/proficiencies.json")).unwrap(),
        )
        .unwrap();
        world.imbuements = kinetix_data::imbuements::read(
            &fs::read_to_string(content.join("items/imbuements.toml")).unwrap(),
        )
        .unwrap();
        world.imbuements_need_quests = false;
    });
    assert!(
        report
            .broken
            .iter()
            .all(|error| !error.contains("spells/") && !error.contains("cledwyn")),
        "{:?}",
        report.broken
    );
    let mut world = game.world.borrow_mut();
    let types = world.item_types();
    for (id, arm, attack, defense, level, weight, class, slots) in [
        (51666, Arm::Melee(FightSkill::Sword), 14, 12, 0, 3510, 1, 2),
        (51119, Arm::Melee(FightSkill::Fist), 12, 8, 0, 1800, 1, 0),
        (
            52332,
            Arm::Launcher(Ammunition::Arrow),
            8,
            0,
            450,
            4400,
            4,
            3,
        ),
        (52333, Arm::Melee(FightSkill::Axe), 58, 33, 450, 8000, 4, 3),
        (52334, Arm::Melee(FightSkill::Club), 58, 33, 450, 8500, 4, 3),
        (52335, Arm::Melee(FightSkill::Fist), 45, 20, 450, 6800, 4, 3),
        (52336, Arm::Wand, 0, 0, 450, 2000, 4, 2),
        (52337, Arm::Wand, 0, 0, 450, 2000, 4, 2),
        (
            52338,
            Arm::Melee(FightSkill::Sword),
            58,
            33,
            450,
            8000,
            4,
            3,
        ),
    ] {
        let gear = types.gear(id).unwrap();
        let kind = types.get(id).unwrap();
        assert_eq!(
            (
                gear.arm,
                gear.attack,
                gear.defense,
                gear.level,
                kind.weight,
                kind.classification,
                world.places_to_imbue(id)
            ),
            (arm, attack, defense, level, weight, class, slots),
            "{id}"
        );
        assert!(!world.weapon_levels(id).is_empty(), "{id} proficiency");
        assert_eq!(TierPower::of(types, id), Some(TierPower::Onslaught));
    }
    for id in [52336, 52337] {
        let gear = types.gear(id).unwrap();
        assert_eq!(
            (gear.damage, gear.range, gear.element),
            ((85, 135), 7, Some((Element::Physical, 0)))
        );
    }
    assert_eq!(types.name(50166), "light jo staff");
    for (id, armor, level, class, imbues, power) in [
        (52348, 8, 350, 4, 2, Some(TierPower::Momentum)),
        (52349, 10, 350, 4, 2, Some(TierPower::Ruse)),
        (52350, 17, 350, 4, 2, Some(TierPower::Ruse)),
        (52351, 10, 350, 4, 0, Some(TierPower::Transcendence)),
        (52352, 2, 350, 4, 1, Some(TierPower::Amplification)),
        (52353, 2, 350, 4, 1, Some(TierPower::Amplification)),
        (52354, 2, 350, 4, 1, Some(TierPower::Amplification)),
        (52732, 1, 0, 0, 0, None),
    ] {
        assert_eq!(
            (
                types.gear(id).unwrap().armor,
                types.gear(id).unwrap().level,
                types.get(id).unwrap().classification,
                world.places_to_imbue(id)
            ),
            (armor, level, class, imbues),
            "{id}"
        );
        assert_eq!(TierPower::of(types, id), power);
    }
    for (id, defense) in [
        (52355, 34),
        (52356, 34),
        (52357, 52),
        (52649, 54),
        (55504, 50),
        (55505, 30),
        (55506, 30),
    ] {
        assert_eq!(types.gear(id).unwrap().defense, defense);
        assert_eq!(types.get(id).unwrap().classification, 0);
        assert_eq!(world.places_to_imbue(id), 1);
        assert_eq!(TierPower::of(types, id), None);
    }
    for (base, charged) in [
        (54510, 53197),
        (54511, 53199),
        (54512, 53201),
        (54513, 53203),
        (54514, 53205),
    ] {
        assert_eq!(types.worn_form(charged), charged + 1);
        assert_eq!(types.kept_form(charged + 1), charged);
        assert_eq!(types.decay(charged + 1).unwrap().seconds, 10800);
        assert_eq!(types.decay(charged + 1).unwrap().into, Some(base));
        assert_eq!(types.gear(base).unwrap().level, 270);
        assert_eq!(types.gear(charged + 1).unwrap().level, 270);
    }
    for id in [55236, 55242, 55244, 55555] {
        assert_eq!(types.worn_form(id), id + 1);
        assert_eq!(types.kept_form(id + 1), id);
        assert_eq!(types.gear(id + 1).unwrap().map_part, 547);
        assert_eq!(types.decay(id + 1).unwrap().seconds, 3600);
        assert_eq!(types.decay(id + 1).unwrap().into, None);
    }
    for (id, capacity, weight, imbuements) in [
        (49160, 1, 150, 1),
        (53074, 22, 1800, 1),
        (53192, 24, 1500, 1),
        (55894, 12, 800, 0),
        (55895, 12, 800, 0),
        (55896, 12, 800, 0),
        (56183, 24, 2000, 1),
    ] {
        let kind = types.get(id).unwrap();
        assert!(kind.is_container(), "{id}");
        assert_eq!(
            (kind.capacity, kind.weight, world.places_to_imbue(id)),
            (capacity, weight, imbuements),
            "{id}"
        );
    }
    let player = game.player;
    let person = world.creature_mut(player).unwrap().player_mut().unwrap();
    person.level = 450;
    person.premium_until = u32::MAX;
    world.set_vocation(player, 3);
    let item = |id, place, type_id, tier| {
        let mut attributes = Attributes::default();
        if tier > 0 {
            attributes.set(Attributes::TIER, Attribute::Number(tier));
        }
        StoredItem {
            id,
            place,
            type_id,
            count: 1,
            attributes: (tier > 0).then_some(Box::new(attributes)),
        }
    };
    world.equip(
        player,
        vec![
            item(9_000_001, ItemPlace::Body(slot::LEFT_HAND), 52332, 2),
            item(9_000_002, ItemPlace::Body(slot::RIGHT_HAND), 55498, 0),
            item(9_000_003, ItemPlace::Body(4), 52350, 2),
            item(9_000_004, ItemPlace::Body(8), 52352, 3),
            item(9_000_005, ItemPlace::Body(3), BACKPACK, 0),
            item(9_000_006, ItemPlace::Inside(9_000_005), 52333, 0),
            item(9_000_007, ItemPlace::Inside(9_000_005), 55504, 0),
            item(9_000_008, ItemPlace::Body(9), 55236, 0),
            item(9_000_009, ItemPlace::Body(2), 53199, 0),
            item(9_000_010, ItemPlace::Body(slot::EXTRA), 51271, 0),
        ],
    );
    assert_eq!(world.tier_chance(player, TierPower::Onslaught), (105, 115));
    assert!(world.tier_chance(player, TierPower::Ruse).0 > 0);
    assert_eq!(
        world.tier_chance(player, TierPower::Amplification),
        (910, 910)
    );
    assert_eq!(
        world.equipment_spell_augment(player, "Divine Grenade", "critical hit chance"),
        100
    );
    assert_eq!(
        world.equipment_spell_augment(player, "Divine Grenade", "critical extra damage"),
        800
    );
    assert_eq!(
        world.equipment_spell_augment(player, "Ethereal Spear", "base damage"),
        2000
    );
    assert_eq!(
        world.equipment_spell_augment(player, "Summon Paladin Familiar", "cooldown"),
        300000
    );
    assert!(
        world
            .altered_spells(player)
            .iter()
            .any(|change| change.spell == 195 && change.kind == 1 && change.by == -300000)
    );
    assert_eq!(
        world.edge_sources(player)[1].life_leech,
        0,
        "Gullet item outside the region"
    );
    assert_eq!(world.worn(player, 2).unwrap().type_id, 53200);
    assert_eq!(world.resistance(player, Element::Fire), 14);
    let choices = world.imbuements_for(
        player,
        Imbuing::Item(world.worn_handle(player, slot::LEFT_HAND).unwrap()),
    );
    assert!(
        choices
            .iter()
            .any(|imbue| imbue.category == 0 && imbue.strength == 3)
    );
    assert!(
        choices
            .iter()
            .any(|imbue| imbue.category == 3 && imbue.strength == 3)
    );
    assert!(!choices.iter().any(|imbue| imbue.category == 14));
    let stock = world.forge_stock(player);
    assert!(
        stock
            .iter()
            .any(|item| item.type_id == 52333 && item.class == 4 && item.tier == 0)
    );
    assert!(!stock.iter().any(|item| item.type_id == 55504));
}

#[test]
#[ignore = "needs the content and the map"]
fn cledwyn_recharges_flamingo_amulets_for_five_silver_tokens() {
    let (mut game, report) = Game::on_the_real_map();
    assert!(report.broken.iter().all(|error| !error.contains("cledwyn")));
    let place = game.free_beside(game.position()).unwrap();
    {
        let mut world = game.world.borrow_mut();
        world.create_npc("Cledwyn", place).unwrap();
        world.give(game.player, BACKPACK, 1).unwrap();
        world.give(game.player, 54510, 1).unwrap();
        world.give(game.player, 22516, 5).unwrap();
    }
    for words in ["hi", "enchant", "flamingo amulet of valor", "yes"] {
        game.world
            .borrow_mut()
            .address(game.player, words, words != "hi");
        game.engine.settle(game.now);
        game.live(4000);
        let answers: Vec<_> = game
            .events()
            .into_iter()
            .filter_map(|event| match event {
                kinetix_game::GameEvent::Answered { text, .. } => Some(text),
                _ => None,
            })
            .collect();
        assert!(!answers.is_empty(), "Cledwyn did not answer {words}");
    }
    assert_eq!(game.carried(54510), 0);
    assert_eq!(game.carried(22516), 0);
    // The returned amulet may be immediately equipped (its active client ID).
    assert_eq!(
        game.carried(53197) + game.carried(53198),
        1,
        "{:?}",
        game.world.borrow().belongings(game.player)
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn bursa_obscura_exchanges_require_confirmation_and_exact_payment() {
    const TENTACLE: u16 = 11666;
    const BURSA: u16 = 49160;
    let (mut game, report) = Game::on_the_real_map();
    assert!(report.broken.iter().all(|error| !error.contains("malunga")
        && !error.contains("dread_guardian")
        && !error.contains("devovorgas_essence")));
    game.world
        .borrow_mut()
        .give(game.player, BACKPACK, 1)
        .unwrap();
    for (index, name) in ["Malunga", "Dread Guardian"].into_iter().enumerate() {
        let place = game.free_beside(game.position()).unwrap();
        let npc = game.world.borrow_mut().create_npc(name, place).unwrap();
        game.world
            .borrow_mut()
            .give(game.player, TENTACLE, 54)
            .unwrap();
        for (words, expected) in [
            ("hi", None),
            ("bursa obscura", Some("55 tentacle pieces")),
            ("no", Some("change your mind")),
            ("bursa", Some("55 tentacle pieces")),
            ("yes", Some("need 55 tentacle pieces")),
        ] {
            game.world
                .borrow_mut()
                .address(game.player, words, words != "hi");
            game.engine.settle(game.now);
            game.live(4000);
            let answers: Vec<_> = game
                .events()
                .into_iter()
                .filter_map(|event| match event {
                    kinetix_game::GameEvent::Answered { text, .. } => Some(text),
                    _ => None,
                })
                .collect();
            assert!(!answers.is_empty(), "{name}: {words}");
            if let Some(expected) = expected {
                assert!(
                    answers.iter().any(|text| text.contains(expected)),
                    "{name}: {answers:?}"
                );
            }
            assert_eq!(game.carried(TENTACLE), 54);
            assert_eq!(game.carried(BURSA), index as u32);
        }
        game.world
            .borrow_mut()
            .give(game.player, TENTACLE, 1)
            .unwrap();
        for words in ["bursa obscura", "yes", "yes"] {
            game.world.borrow_mut().address(game.player, words, true);
            game.engine.settle(game.now);
            game.live(4000);
        }
        assert_eq!(game.carried(TENTACLE), 0);
        assert_eq!(game.carried(BURSA), index as u32 + 1);
        game.world.borrow_mut().remove_creature(npc).unwrap();
        game.engine.settle(game.now);
        game.events();
    }
    let world = game.world.borrow();
    let plans = world.item_types().get(52781).unwrap();
    assert!(plans.takeable);
    assert!(
        world
            .monster_kind("Adlerauge")
            .unwrap()
            .loot
            .iter()
            .any(|drop| drop.type_id == 52781)
    );
}

#[test]
#[ignore = "needs the content and the map"]
fn gerimor_claims_monk_quest_rewards_once_and_requires_room() {
    let (mut game, report) = Game::on_the_real_map();
    assert!(report.broken.iter().all(|error| !error.contains("gerimor")));
    let place = game.free_beside(game.position()).unwrap();
    let player = game.player;
    {
        let mut world = game.world.borrow_mut();
        world.create_npc("Gerimor", place).unwrap();
        world.set_vocation(player, 9);
        world.give(player, BACKPACK, 1).unwrap();
        world
            .creature_mut(player)
            .unwrap()
            .player_mut()
            .unwrap()
            .capacity = 0;
    }
    game.run("world.players()[1]:set_quest('U11_40.CultsOfTibia.FinalBoss.Mission', 2)");
    for words in ["hi", "missions", "yes"] {
        game.world
            .borrow_mut()
            .address(player, words, words != "hi");
        game.engine.settle(game.now);
        game.live(5000);
    }
    assert_eq!(game.carried(50313), 0);
    assert_eq!(game.carried(26186), 0);
    game.run("assert(world.players()[1]:quest('U11_40.CultsOfTibia.FinalBoss.Mission') == 2)");
    game.world
        .borrow_mut()
        .creature_mut(player)
        .unwrap()
        .player_mut()
        .unwrap()
        .capacity = 100_000_000;
    for words in ["yes", "missions", "yes"] {
        game.world.borrow_mut().address(player, words, true);
        game.engine.settle(game.now);
        game.live(5000);
    }
    assert_eq!(game.carried(50313), 1);
    assert_eq!(game.carried(26186), 1);
    game.run("assert(world.players()[1]:quest('U11_40.CultsOfTibia.FinalBoss.Mission') == 3)");
}

/// Position of the first door of a type with nothing special about it.
fn plain_door(game: &Game, type_id: u16) -> Position {
    let world = game.world.borrow();
    let mut places = (32_000..33_200)
        .flat_map(|x| (31_600..32_400).map(move |y| Position::new(x, y, 7)))
        .filter(|&at| world.marks_at(at).any(|marks| marks.type_id == type_id));
    places.next().unwrap()
}

#[test]
#[ignore = "needs the content and the map"]
fn levers_chests_doors_and_depots_work() {
    let (mut game, report) = Game::on_the_real_map();
    assert!(report.broken.len() < 5, "{:#?}", report.broken);
    assert!(report.ready > 900, "{}", report.ready);
    game.run(&format!("assert(world.players()[1]:give({BACKPACK}))"));
    game.told();

    dawnport_lever(&mut game);
    sewer_lever(&mut game);
    chest(&mut game);
    door(&mut game);
    depot(&game);
}

/// Whoever steps in front of a locker is told what is in the depot.
fn depot(game: &Game) {
    const COIN: u16 = 3_031;
    let before_locker = Position::new(32_332, 31_778, 5);
    let mut world = game.world.borrow_mut();
    world.equip(game.player, Vec::new());
    let inside = world.depot_box(game.player, 1).unwrap();
    for (type_id, count) in [(BACKPACK, 1), (COIN, 100), (COIN, 40)] {
        let item = world.create_item(type_id, count).unwrap();
        world.put_inside(inside, item).unwrap();
    }
    assert!(world.add_stashed(game.player, 3_030, 7));
    drop(world);
    game.place(before_locker);
    let told = game.told();
    let text = "Your depot contains 141 items using 3 out of 2000 available slots. \
                Your stash contains 7 items.";
    let times = told.iter().filter(|it| *it == text).count();
    assert_eq!(times, 1, "{told:?}");
}

fn dawnport_lever(game: &mut Game) {
    let (lever, bridge) = (
        Position::new(32_107, 31_901, 7),
        Position::new(32_106, 31_903, 7),
    );
    game.place(Position::new(32_107, 31_902, 7));
    assert!(game.types_at(bridge).contains(&4_598));
    game.use_at(lever, 9_125, ITSELF);
    assert!(game.types_at(bridge).contains(&5_769), "the bridge is up");
    assert!(game.types_at(lever).contains(&21_290));
    game.wait(8_000);
    game.use_at(lever, 9_125, ITSELF);
    assert!(game.types_at(bridge).contains(&4_598), "and down again");
}

fn sewer_lever(game: &mut Game) {
    let lever = Position::new(32_098, 32_204, 8);
    let bridge = Position::new(32_100, 32_205, 8);
    let start = game.types_at(bridge);
    game.place(Position::new(32_098, 32_205, 8));
    let (left, right) = (2_772, 2_773);
    let first = if game.types_at(lever).contains(&left) {
        left
    } else {
        right
    };
    game.use_at(lever, first, ITSELF);
    assert_ne!(game.types_at(bridge), start);
    game.use_at(lever, left + right - first, ITSELF);
    assert_eq!(game.types_at(bridge)[0], start[0]);
}

/// A chest with a bag, a key and cookies; it gives them once.
fn chest(game: &mut Game) {
    let (key, cookie) = (2_970, 3_598);
    let chest = Position::new(32_648, 31_905, 3);
    let beside = (0..9).map(|n| Position::new(chest.x + n % 3 - 1, chest.y + n / 3 - 1, 3));
    let free = |&at: &Position| {
        let world = game.world.borrow();
        world.traits(at).has_ground() && !world.traits(at).blocks()
    };
    let mut beside = beside;
    let beside = beside.find(free).unwrap();
    game.place(beside);
    game.told();
    game.use_at(chest, 2_472, ITSELF);
    let told = game.told();
    assert!(told[0].starts_with("You have found a bag"), "{told:?}");
    game.use_at(chest, 2_472, ITSELF);
    assert_eq!(game.told(), ["The chest is empty."]);
    let world = game.world.borrow();
    assert_eq!(world.count_carried(game.player, cookie, None), 27);
    assert_eq!(world.count_carried(game.player, key, None), 1);
    let player = world.creature(game.player).unwrap().player().unwrap();
    let mut done = player.data.names("storage.");
    assert!(done.any(|name| player.data.get(name) == Some(&Data::Whole(1))));
}

fn door(game: &mut Game) {
    let at = plain_door(game, 1_629);
    game.place(at);
    let mark = |game: &Game, id: i64| {
        let mut world = game.world.borrow_mut();
        let index = usize::from(game_index(&world, at, 1_629));
        let door = world.point_at(at, index).unwrap();
        let door = world.hold(&door).unwrap();
        world.set_attribute(door, "action_id", Some(Attribute::Number(id)));
    };
    mark(game, 1_001);
    game.told();
    game.use_at(at, 1_629, ITSELF);
    assert_eq!(game.told(), ["It is locked."]);
    mark(game, 0);
    game.use_at(at, 1_629, ITSELF);
    assert!(game.types_at(at).contains(&1_630), "open");
    game.use_at(at, 1_630, ITSELF);
    assert!(game.types_at(at).contains(&1_629), "closed");
    assert_ne!(game.position(), at, "with no one inside");
}

fn game_index(world: &World, at: Position, type_id: u16) -> u8 {
    let index = world
        .marks_at(at)
        .position(|marks| marks.type_id == type_id);
    u8::try_from(index.unwrap()).unwrap()
}

/// Not a test: lists what the scripts of Canary still ask for.
#[test]
#[ignore = "needs the content and the map"]
fn what_scripts_wait_for() {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let world = World::new(BaseMap::default(), types);
    let game = Game::new(world, Position::new(32_369, 32_241, 7));
    let folders = Folders {
        own: own_scripts(),
        ported: Some(content),
    };
    let report = game.engine.load(&folders).unwrap();
    for reason in report.broken.iter().chain(&report.waiting) {
        println!("{reason}");
    }
    println!("{:?}\n{:?}", report.missing, report.unheard);
}

/// Names told as `kind("Name"` at the start of a line, in every file below.
fn told_as(kind: &str, folder: &std::path::Path, names: &mut Vec<String>) {
    let start = format!("{kind}(\"");
    for entry in fs::read_dir(folder).unwrap() {
        let path = entry.unwrap().path();
        if path.is_dir() {
            told_as(kind, &path, names);
        } else if path.extension().is_some_and(|it| it == "lua") {
            let text = fs::read_to_string(&path).unwrap();
            let told = text.lines().filter_map(|line| {
                let (_, rest) = line.split_once(&start)?;
                rest.split_once('"').map(|(name, _)| name.to_owned())
            });
            names.extend(told);
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn monsters_drop_what_can_be_taken_and_call_who_exists() {
    // What the right item is was not found yet; the last is never opened.
    const KNOWN: [(&str, u16); 3] = [
        ("Zamulosh", 22_555),
        ("Thawing Dragon Lord", 7_741),
        ("Mechanical Fighter", 4_849),
    ];
    let (game, _) = Game::on_the_real_map();
    let world = game.world.borrow();
    let mut names = Vec::new();
    told_as("monster", &own_scripts().join("monsters"), &mut names);
    assert!(names.len() > 1_700, "{}", names.len());

    let mut wrong = Vec::new();
    for name in &names {
        let Some(kind) = world.monster_kind(name) else {
            wrong.push(format!("{name} is not there"));
            continue;
        };
        for drop in &kind.loot {
            let taken = world.item_types().get(drop.type_id);
            let known = KNOWN.contains(&(name.as_str(), drop.type_id));
            if !known && !taken.is_some_and(|it| it.takeable) {
                wrong.push(format!("{name} drops {}, never taken", drop.type_id));
            }
        }
        for calling in &kind.callings {
            if world.monster_kind(&calling.name).is_none() {
                wrong.push(format!("{name} calls {}, unknown", calling.name));
            }
        }
    }
    assert!(wrong.is_empty(), "{wrong:#?}");
}

#[test]
#[ignore = "needs the content and the map"]
fn nobody_gets_rich_between_two_shops() {
    const GOLD: u16 = 3_031;
    let (game, _) = Game::on_the_real_map();
    let world = game.world.borrow();
    let mut names = Vec::new();
    told_as("npc", &own_scripts().join("npcs"), &mut names);
    let kinds = names.iter().filter_map(|name| world.npc_kind(name));
    let goods: Vec<_> = kinds
        // Gives things away to who tries the server; it stands nowhere.
        .filter(|kind| kind.currency == GOLD && &*kind.name != "Test Server")
        .flat_map(|kind| kind.goods.iter().map(move |good| (&kind.name, good)))
        .collect();
    assert!(goods.len() > 11_000, "{}", goods.len());

    let mut best = std::collections::HashMap::new();
    for (buyer, good) in goods.iter().filter(|(_, good)| good.offer > 0) {
        let most = best.entry(good.type_id).or_insert((good.offer, *buyer));
        if good.offer > most.0 {
            *most = (good.offer, *buyer);
        }
    }
    let mut wrong = Vec::new();
    for (seller, good) in goods.iter().filter(|(_, good)| good.price > 0) {
        if let Some((offer, buyer)) = best.get(&good.type_id)
            && *offer > good.price
        {
            let (item, price) = (good.type_id, good.price);
            wrong.push(format!("{item}: {price} at {seller}, {offer} at {buyer}"));
        }
    }
    assert!(wrong.is_empty(), "{wrong:#?}");
}

/// The prices of what each NPC trades: what players pay and what they get.
type Shops = BTreeMap<String, BTreeMap<u16, [BTreeSet<u32>; 2]>>;

fn note_prices(shops: &mut Shops, name: &str, type_id: u16, prices: [u32; 2]) {
    let shop = shops.entry(name.to_lowercase()).or_default();
    let known = shop.entry(type_id).or_default();
    for (known, price) in known.iter_mut().zip(prices) {
        if price > 0 {
            known.insert(price);
        }
    }
}

#[test]
#[ignore = "needs the content and the map"]
fn shops_are_as_the_official_client_tells() {
    // They trade by talking, without a window. Cillia stands nowhere.
    const TALKERS: [&str; 6] = ["cillia", "hjaern", "jorge", "lucius", "minzy", "ruprecht"];
    // The client does not tell of them: the first ones are from the wiki, the
    // rest are ours and stand nowhere.
    const UNTOLD: [&str; 13] = [
        "andrew lyze",
        "buddel",
        "elgar",
        "archery",
        "archery rook",
        "battlemart",
        "canary",
        "imbuement assistant",
        "rashid of island",
        "runtel blackspark",
        "test server",
        "the lootmonger",
        "zuma magehide",
    ];
    // Official NPCs that are not here yet.
    const MISSING: usize = 28;

    let (game, _) = Game::on_the_real_map();
    let world = game.world.borrow();
    let mut names = Vec::new();
    told_as("npc", &own_scripts().join("npcs"), &mut names);
    let mut ours = Shops::new();
    // Some have one name in several places, and the client knows only that.
    let mut everyone = BTreeSet::new();
    for kind in names.iter().filter_map(|name| world.npc_kind(name)) {
        everyone.insert(kind.name.to_lowercase());
        for good in kind.goods.iter() {
            let prices = [good.price, good.offer];
            note_prices(&mut ours, &kind.name, good.type_id, prices);
            // Kevin makes mail cheaper with the first rank he gives.
            if let (3503 | 3505, Some((_, rank))) = (good.type_id, &good.needs) {
                assert_eq!(*rank, 1, "{}", kind.name);
            }
        }
    }
    let file = fs::read(common::content().join("items/appearances.dat")).unwrap();
    let mut official = Shops::new();
    for sale in kinetix_data::sales::read(&file).unwrap() {
        note_prices(
            &mut official,
            &sale.npc,
            sale.type_id,
            [sale.price, sale.offer],
        );
    }

    let mut wrong = Vec::new();
    let mut missing = 0;
    for (name, goods) in &official {
        if TALKERS.contains(&name.as_str()) {
            continue;
        }
        if !everyone.contains(name) {
            missing += 1;
            continue;
        }
        let shop = ours.remove(name).unwrap_or_default();
        let types: BTreeSet<_> = goods.keys().chain(shop.keys()).collect();
        for type_id in types {
            let (told, has) = (goods.get(type_id), shop.get(type_id));
            if told != has {
                wrong.push(format!("{name}, {type_id}: {has:?} and not {told:?}"));
            }
        }
    }
    let untold = ours.keys().filter(|name| !UNTOLD.contains(&name.as_str()));
    wrong.extend(untold.map(|name| format!("{name} is no trader")));
    assert!(wrong.is_empty(), "{wrong:#?}");
    assert!(missing <= MISSING, "{missing}");
}

/// Which creatures the bestiary holds and which of them can be a prey, as the
/// official client 15.40 lists them. Kept as one number, for the list itself is
/// not ours to share.
#[test]
#[ignore = "needs the content and the map"]
fn the_bestiary_holds_what_the_official_client_lists() {
    const BEASTS: usize = 845;
    const PREYS: usize = 641;
    const SUM: u32 = 158119353;

    let (game, _) = Game::on_the_real_map();
    let world = game.world.borrow();
    let beasts: Vec<_> = (0..=u16::MAX)
        .filter_map(|race| world.beast(race).map(|kind| (race, kind.preyable)))
        .collect();
    let sum = beasts.iter().fold(0_u32, |sum, &(race, preyable)| {
        let part = u32::from(race) * 2 + u32::from(preyable);
        sum.wrapping_mul(31).wrapping_add(part)
    });
    let preys = beasts.iter().filter(|(_, preyable)| *preyable).count();
    assert_eq!((beasts.len(), preys, sum), (BEASTS, PREYS, SUM));
}

/// An item that promises to make better a spell nobody knows does nothing.
#[test]
#[ignore = "needs the content and the map"]
fn items_make_better_spells_that_exist() {
    let content = common::content();
    let read = |path: &str| fs::read(content.join(path)).unwrap();
    let mut types = ItemTypes::from_appearances(&read("items/appearances.dat")).unwrap();
    types.apply_xml(&read("items/items.xml")).unwrap();
    let (game, _) = Game::on_the_real_map();
    let world = game.world.borrow();
    let (mut count, mut wrong) = (0, BTreeSet::new());
    for notes in (1..=u16::MAX).filter_map(|id| types.notes(id)) {
        for augment in &notes.augments {
            count += 1;
            let known = kinetix_data::proficiency::Augment::named(&augment.what).is_some();
            if augment.amount.is_some() && (!known || world.spell_named(&augment.spell).is_none()) {
                wrong.insert((augment.spell.clone(), augment.what.clone()));
            }
        }
    }
    assert!(count > 100, "{count}");
    assert!(wrong.is_empty(), "{wrong:#?}");
}
