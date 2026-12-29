// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! What a player is told about its charms, imbuements and tiers, and about
//! what favors it.
#![allow(
    clippy::unwrap_used,
    clippy::indexing_slicing,
    clippy::field_reassign_with_default
)]

use std::sync::Arc;

use kinetix_core::{Attribute, Attributes, Day, Element, ItemPlace, Position, StoredItem};
use kinetix_data::{
    festivals, imbuements,
    items::{Extra, ItemType, ItemTypes, Layer, Wear},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Affliction, Ailment, Aim, Beast, Blow, BonusKind, Charm, CharmRule, Creature, CreatureId,
    CreatureKind, Drop, GameEvent, Heeds, MonsterKind, OwnCharm, Player, Power, PowerUse, Skill,
    Strike, Tally, TierPower, Trigger, WaitKind, Work, World,
};

const GRASS: u16 = 1;
const SWORD: u16 = 2;
const ARMOR: u16 = 3;
const HELMET: u16 = 4;
const LEGS: u16 = 5;
const CORPSE: u16 = 6;
const MEAT: u16 = 7;
const CUPCAKE: u16 = 8;
const POTION: u16 = 9;

const RACE: u16 = 21;

const ITEMS: &str = r#"<items>
<item id="2" name="sword"><attribute key="weaponType" value="sword"/><attribute key="attack" value="50"/>
  <attribute key="imbuementslot" value="3"><attribute key="critical hit" value="3"/></attribute></item>
<item id="3" name="armor"><attribute key="imbuementslot" value="3"><attribute key="life leech" value="3"/></attribute></item>
<item id="4" name="helmet"><attribute key="imbuementslot" value="3"><attribute key="mana leech" value="3"/></attribute></item>
<item id="7" name="meat"><attribute key="primarytype" value="creature products"/></item><item id="8" name="lemon cupcake"/><item id="9" name="charm upgrade"/>
</items>"#;

const STRIKE: u16 = 1;
const VAMPIRISM: u16 = 2;
const VOID: u16 = 3;
const SCORCH: u16 = 4;
const SHROUD: u16 = 5;
const VIBRANCY: u16 = 6;

const LIST: &str = r#"
strength = [{ number = 3, name = "Powerful", price = 1, removal_price = 1, seconds = 72000 }]
imbuement = [
  { name = "Strike", strength = 3, category = "critical hit", icon = 1, effect = { critical = { damage = 4000, chance = 9500 } } },
  { name = "Vampirism", strength = 3, category = "life leech", icon = 1, effect = { life_leech = 3000 } },
  { name = "Void", strength = 3, category = "mana leech", icon = 1, effect = { mana_leech = 1000 } },
  { name = "Scorch", strength = 3, category = "elemental damage", icon = 1, effect = { damage = { element = "fire", percent = 50 } } },
  { name = "Lich Shroud", strength = 3, category = "elemental protection death", icon = 1, effect = { protection = { element = "death", percent = 10 } } },
  { name = "Vibrancy", strength = 3, category = "vibrancy", icon = 1, effect = { paralysis = 100 } },
]"#;

fn world() -> World {
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    let plain = ItemType {
        takeable: true,
        ..ItemType::default()
    };
    let wear = |slot| ItemType {
        wear: Some(Wear::Slot(slot)),
        classification: 4,
        ..plain
    };
    let holder = ItemType {
        extra: Extra::Container,
        capacity: 10,
        ..plain
    };
    let mut types = ItemTypes::default();
    for (id, kind) in [
        (GRASS, ground),
        (SWORD, wear(6)),
        (ARMOR, wear(4)),
        (HELMET, wear(1)),
        (LEGS, wear(7)),
        (CORPSE, holder),
        (MEAT, plain),
        (CUPCAKE, plain),
        (POTION, plain),
    ] {
        types.insert(id, kind);
    }
    types.apply_xml(ITEMS.as_bytes()).unwrap();
    let tiles: Vec<_> = (0..20 * 20)
        .map(|n| RawTile {
            position: Position::new(100 + n % 20, 100 + n / 20, 7),
            items: vec![RawItem {
                type_id: GRASS,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let map = BaseMap::from_tiles(&tiles, &types).unwrap();
    let mut world = World::new(map, types);
    world.imbuements = imbuements::read(LIST).unwrap();
    world.choose_luck(3);
    world.set_epoch(1_798_000_000);
    world.set_time(10_000);
    let mut beast = MonsterKind {
        name: "Beast".into(),
        max_health: 100_000,
        ..MonsterKind::default()
    };
    beast.beast = Some(Box::new(Beast {
        race: RACE,
        steps: [1, 2, 3],
        ..Beast::default()
    }));
    world.define_monster(beast);
    // Every charm that is asked about works, unless a test says otherwise.
    for charm in Charm::ALL {
        let mut rule = world.charm_rules.of(charm);
        rule.strength = [10_000; 3];
        world.charm_rules.set(charm, rule);
    }
    world
}

/// What is worn: type, slot, tier and imbuements.
type Worn<'a> = (u16, u8, i64, &'a [u16]);

fn hero(world: &mut World, worn: &[Worn<'_>], charms: &[Charm]) -> CreatureId {
    let mut player = Player::default();
    player.level = 100;
    player.vocation = 4;
    player.max_mana = 100_000;
    player.mana = 50_000;
    player.stamina_minutes = 2000;
    player.skills = [Skill {
        level: 100,
        tries: 0,
    }; 7];
    let known = Tally {
        kills: 9,
        ..Tally::default()
    };
    player.hunts.tallies.insert(RACE, known);
    for &charm in charms {
        player.hunts.charms[charm as usize] = OwnCharm {
            tier: 1,
            race: RACE,
        };
    }
    let mut creature = Creature::new("Ana", Position::new(105, 105, 7), 100_000);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    let items = (1..)
        .zip(worn)
        .map(|(number, &(type_id, slot, tier, powers))| {
            let mut attributes = Attributes::default();
            if tier > 0 {
                attributes.set(Attributes::TIER, Attribute::Number(tier));
            }
            for (place, &power) in Attributes::IMBUEMENTS.iter().zip(powers) {
                let packed = i64::from(power) << 32 | 72_000;
                attributes.set(*place, Attribute::Number(packed));
            }
            StoredItem {
                id: number,
                place: ItemPlace::Body(slot),
                type_id,
                count: 1,
                attributes: Some(Box::new(attributes)),
            }
        });
    world.equip(id, items.collect());
    id
}

fn beast(world: &mut World) -> CreatureId {
    let place = Position::new(106, 105, 7);
    world.create_monster("Beast", place, None, true).unwrap()
}

fn hit(world: &mut World, (by, target): (CreatureId, CreatureId), element: Element, amount: u32) {
    let strike = Strike {
        blow: Blow {
            element,
            amount: Some((amount, amount)),
            ..Blow::default()
        },
        ..Strike::default()
    };
    world.strike(Some(by), Aim::Creature(target), &strike);
}

/// Goes on with what scripts are asked about, as they would, and buries.
fn answer(world: &mut World) {
    while let Some(trigger) = world.take_trigger() {
        match trigger {
            Trigger::Hurt {
                id,
                by,
                parts,
                mark,
                ..
            } => world.go_on_hurting(id, parts, by, mark),
            Trigger::Death { id, .. } => {
                world.bury(id);
            }
            _ => {}
        }
    }
}

/// Lets some seconds pass, and adds up what the player is told.
fn told(world: &mut World, id: CreatureId, seconds: u64) -> Vec<PowerUse> {
    let end = world.now() + seconds * 1000;
    let mut found: Vec<PowerUse> = Vec::new();
    loop {
        answer(world);
        for event in world.take_events() {
            let GameEvent::PowersUsed { id: whose, uses } = event else {
                continue;
            };
            assert_eq!(whose, id);
            for new in uses {
                match found.iter_mut().find(|it| it.power == new.power) {
                    Some(known) => {
                        known.times += new.times;
                        known.amount += new.amount;
                    }
                    None => found.push(new),
                }
            }
        }
        match world.next_due_at().filter(|&due| due <= end) {
            Some(due) => assert!(world.take_due(due)),
            None => {
                world.set_time(end);
                return found;
            }
        }
    }
}

fn of(told: &[PowerUse], power: Power) -> Option<(u32, u64)> {
    let mut found = told.iter().filter(|it| it.power == power);
    let first = found.next().map(|it| (it.times, it.amount));
    assert!(found.next().is_none(), "{power:?} twice");
    first
}

fn health(world: &World, id: CreatureId) -> u32 {
    world.creature(id).unwrap().health()
}

#[test]
fn charms_that_hurt_tell_the_damage_they_did() {
    let mut world = world();
    let id = hero(&mut world, &[], &[Charm::Wound, Charm::Cripple]);
    let target = beast(&mut world);
    for _ in 0..3 {
        hit(&mut world, (id, target), Element::Fire, 10);
    }
    let told = told(&mut world, id, 1);
    // Twice the level, which is less than a part of its health.
    assert_eq!(of(&told, Power::Charm(Charm::Wound)), Some((3, 600)));
    assert_eq!(of(&told, Power::Charm(Charm::Cripple)), Some((3, 0)));
    assert_eq!(told.len(), 2);
}

#[test]
fn it_is_told_once_and_only_when_there_is_something_new() {
    let mut world = world();
    let id = hero(&mut world, &[], &[Charm::Zap]);
    let target = beast(&mut world);
    hit(&mut world, (id, target), Element::Fire, 10);
    assert_eq!(told(&mut world, id, 1).len(), 1);
    assert!(told(&mut world, id, 5).is_empty());
    // Nothing is told of who has nothing, nor of monsters.
    hit(&mut world, (target, id), Element::Fire, 10);
    assert!(told(&mut world, id, 2).is_empty());
}

#[test]
fn charms_that_answer_a_hit() {
    for (major, minor, expected) in [
        (Charm::Dodge, Charm::Numb, [(1, 40), (1, 0)]),
        (Charm::Parry, Charm::AdrenalineBurst, [(1, 40), (1, 0)]),
        (Charm::Parry, Charm::Cleanse, [(1, 40), (1, 0)]),
    ] {
        let mut world = world();
        let id = hero(&mut world, &[], &[major, minor]);
        let from = beast(&mut world);
        let poison = Affliction {
            work: Work::Damage {
                dose: kinetix_game::Dose::Rounds(vec![1; 9]),
                every_ms: 60_000,
                delayed: true,
            },
            ..Affliction::simple(Ailment::Poison, None)
        };
        if minor == Charm::Cleanse {
            assert!(world.afflict(id, &poison, None));
        }
        hit(&mut world, (from, id), Element::Death, 40);
        let told = told(&mut world, id, 1);
        let both = [major, minor].map(|charm| of(&told, Power::Charm(charm)));
        assert_eq!(both, expected.map(Some), "{major:?} and {minor:?}");
    }
}

#[test]
fn charms_that_make_critical_hits() {
    let mut world = world();
    let weapon = (SWORD, 6, 0, &[STRIKE][..]);
    let id = hero(&mut world, &[weapon], &[Charm::SavageBlow]);
    let target = beast(&mut world);
    for _ in 0..10 {
        hit(&mut world, (id, target), Element::Fire, 100);
    }
    // Its own chance and that of the imbuement leave no other hit.
    let told = told(&mut world, id, 1);
    assert_eq!(of(&told, Power::Charm(Charm::SavageBlow)), Some((10, 0)));
    assert_eq!(of(&told, Power::Imbuement(STRIKE)), Some((10, 0)));

    let mut world = self::world();
    let id = hero(&mut world, &[], &[Charm::LowBlow]);
    let target = beast(&mut world);
    for _ in 0..200 {
        hit(&mut world, (id, target), Element::Fire, 100);
    }
    let told = self::told(&mut world, id, 1);
    let (times, amount) = of(&told, Power::Charm(Charm::LowBlow)).unwrap();
    // Those that were critical by themselves, some 5%, are not its doing.
    assert!((170..200).contains(&times), "{times}");
    assert_eq!((amount, told.len()), (0, 1));
}

#[test]
fn what_a_blow_gives_back_is_shared() {
    // Scripts ask about what every player suffers and heals.
    for asks in [false, true] {
        let mut world = world();
        let worn = [(ARMOR, 4, 0, &[VAMPIRISM][..]), (HELMET, 1, 0, &[VOID])];
        let id = hero(&mut world, &worn, &[Charm::VampiricEmbrace]);
        world.heed(id, Heeds::HURT, asks);
        let mut rule = world.charm_rules.of(Charm::VampiricEmbrace);
        rule.strength = [1000; 3];
        let vampire: CharmRule = rule;
        world.charm_rules.set(Charm::VampiricEmbrace, vampire);
        let target = beast(&mut world);
        let powers = [
            Power::Imbuement(VAMPIRISM),
            Power::Charm(Charm::VampiricEmbrace),
        ];
        // Nothing is given to who misses nothing.
        hit(&mut world, (id, target), Element::Fire, 100);
        let uses = told(&mut world, id, 1);
        assert_eq!(powers.map(|it| of(&uses, it)), [None, None]);

        hit(&mut world, (target, id), Element::Fire, 9_000);
        answer(&mut world);
        told(&mut world, id, 1);
        let (before, prey) = (health(&world, id), health(&world, target));
        hit(&mut world, (id, target), Element::Fire, 1_000);
        answer(&mut world);
        let dealt = prey - health(&world, target);
        let given = u64::from(health(&world, id) - before);
        assert_eq!(given, u64::from(dealt) * 4 / 10);
        let uses = told(&mut world, id, 1);
        assert_eq!(
            powers.map(|it| of(&uses, it)),
            [Some((1, given * 3 / 4)), Some((1, given / 4))]
        );
        assert_eq!(
            of(&uses, Power::Imbuement(VOID)),
            Some((1, u64::from(dealt) / 10))
        );

        // No more is noted than there was room for.
        let missing = 100_000 - health(&world, id);
        world.heal(id, missing - 8, None, kinetix_game::Origin::Script);
        for _ in 0..3 {
            hit(&mut world, (id, target), Element::Fire, 1_000);
        }
        let uses = told(&mut world, id, 1);
        assert_eq!(
            powers.map(|it| of(&uses, it)),
            [Some((1, 6)), Some((1, 2))],
            "asks: {asks}"
        );
    }
}

#[test]
fn mana_that_was_to_be_lost_is_won() {
    let mut world = world();
    let id = hero(&mut world, &[], &[Charm::VoidInversion]);
    let from = beast(&mut world);
    hit(&mut world, (from, id), Element::ManaDrain, 70);
    let mana = world.creature(id).unwrap().player().unwrap().mana;
    let won = u64::from(mana - 50_000);
    // What defends it takes its part first.
    assert!((60..=70).contains(&won), "{won}");
    let told = told(&mut world, id, 1);
    let inverted = of(&told, Power::Charm(Charm::VoidInversion));
    assert_eq!(inverted, Some((1, won)));
}

#[test]
fn protections_tell_what_they_stopped() {
    let mut world = world();
    let id = hero(&mut world, &[(ARMOR, 4, 0, &[SHROUD, VIBRANCY])], &[]);
    let from = beast(&mut world);
    hit(&mut world, (from, id), Element::Death, 1_000);
    hit(&mut world, (from, id), Element::Fire, 1_000);
    let slow = Affliction {
        work: Work::Speed {
            low: (-0.5, 0.0),
            high: (-0.5, 0.0),
        },
        ..Affliction::simple(Ailment::Paralyze, Some(5_000))
    };
    assert!(!world.afflict(id, &slow, Some(from)));
    let told = told(&mut world, id, 1);
    // Critical or not, it stopped a tenth of what came.
    let (times, stopped) = of(&told, Power::Imbuement(SHROUD)).unwrap();
    assert!(times == 1 && (95..=150).contains(&stopped), "{stopped}");
    assert_eq!(of(&told, Power::Imbuement(VIBRANCY)), Some((1, 0)));
    assert_eq!(told.len(), 2);
}

#[test]
fn an_element_put_on_a_weapon_tells_its_part_of_the_damage() {
    let mut world = world();
    let id = hero(&mut world, &[(SWORD, 6, 0, &[SCORCH])], &[]);
    let target = beast(&mut world);
    world.attack(id, Some(target));
    let mut fire = 0;
    let mut whole = 0;
    let end = world.now() + 20_000;
    let mut uses = Vec::new();
    while let Some(due) = world.next_due_at().filter(|&due| due <= end) {
        world.take_due(due);
        answer(&mut world);
        for event in world.take_events() {
            match event {
                GameEvent::Struck(dealt) if dealt.victim.id == target => {
                    whole += 1;
                    fire += u64::from(dealt.amounts[1].0);
                }
                GameEvent::PowersUsed { uses: new, .. } => uses.extend(new),
                _ => {}
            }
        }
    }
    let amount: u64 = uses.iter().map(|it| it.amount).sum();
    let times: u32 = uses.iter().map(|it| it.times).sum();
    assert!(uses.iter().all(|it| it.power == Power::Imbuement(SCORCH)));
    assert!(times > 5 && times <= whole, "{times} of {whole}");
    assert!(
        amount > 0 && amount.abs_diff(fire) * 10 <= fire,
        "{amount} of {fire}"
    );
}

#[test]
fn tiers_are_told_apart() {
    let mut world = world();
    let worn = [
        (SWORD, 6, 10, &[][..]),
        (ARMOR, 4, 10, &[]),
        (HELMET, 1, 10, &[]),
        (LEGS, 7, 10, &[]),
    ];
    let id = hero(&mut world, &worn, &[]);
    let target = beast(&mut world);
    let mut said = [0; 3];
    let mut found: Vec<PowerUse> = Vec::new();
    for _ in 0..600 {
        hit(&mut world, (id, target), Element::Fire, 1);
        hit(&mut world, (target, id), Element::Fire, 1);
        let end = world.now() + 1000;
        while let Some(due) = world.next_due_at().filter(|&due| due <= end) {
            world.take_due(due);
        }
        world.set_time(end);
        for event in world.take_events() {
            match event {
                GameEvent::Told { text, .. } => {
                    for (what, count) in [
                        "You dodged an attack.",
                        "Momentum was triggered.",
                        "Transcendence was triggered.",
                    ]
                    .iter()
                    .zip(&mut said)
                    {
                        *count += u32::from(*what == &*text);
                    }
                }
                GameEvent::PowersUsed { uses, .. } => found.extend(uses),
                _ => {}
            }
        }
    }
    let times = |tier| {
        let of = found.iter().filter(|it| it.power == Power::Tier(tier));
        of.map(|it| it.times).sum::<u32>()
    };
    let counted = [
        times(TierPower::Ruse),
        times(TierPower::Momentum),
        times(TierPower::Transcendence),
    ];
    assert_eq!(counted, said);
    assert!(said.iter().all(|&it| it > 0), "{said:?}");
    let onslaughts = times(TierPower::Onslaught);
    assert!((30..85).contains(&onslaughts), "{onslaughts}");
}

#[test]
fn gut_and_carnage_count_when_a_monster_dies() {
    let mut world = world();
    let mut prey = MonsterKind {
        name: "Prey".into(),
        max_health: 100,
        corpse: CORPSE,
        ..MonsterKind::default()
    };
    prey.beast = Some(Box::new(Beast {
        race: RACE,
        steps: [1, 2, 3],
        ..Beast::default()
    }));
    prey.loot = vec![Drop {
        type_id: MEAT,
        chance: Drop::ALWAYS / 2,
        count: (1, 1),
        inside: Vec::new(),
        action_id: 0,
        text: None,
        unique: false,
    }];
    world.define_monster(prey);
    let id = hero(&mut world, &[], &[Charm::Gut, Charm::Carnage]);
    let near = {
        let place = Position::new(107, 105, 7);
        world.create_monster("Beast", place, None, true).unwrap()
    };
    let before = health(&world, near);
    let mut uses = Vec::new();
    for _ in 0..40 {
        let place = Position::new(106, 105, 7);
        let prey = world.create_monster("Prey", place, None, true).unwrap();
        hit(&mut world, (id, prey), Element::Fire, 1);
        assert!(told(&mut world, id, 0).is_empty(), "nothing before it dies");
        hit(&mut world, (id, prey), Element::Fire, 5_000);
        uses.extend(told(&mut world, id, 1));
    }
    let sum = |charm| {
        let of = uses.iter().filter(|it| it.power == Power::Charm(charm));
        of.fold((0, 0), |sum, it| (sum.0 + it.times, sum.1 + it.amount))
    };
    let (bursts, damage) = sum(Charm::Carnage);
    assert_eq!(bursts, 40);
    assert_eq!(damage, u64::from(before - health(&world, near)));
    // Only a product is found more often, and only sometimes thanks to it.
    let (guts, _) = sum(Charm::Gut);
    assert!((8..=32).contains(&guts), "{guts}");
}

const YEAR: &str = r#"
[[event]]
name = "Double Loot"
loot = 200
days = [["2026-12-18", "2026-12-21"]]
[[event]]
name = "Happy Evening"
hours = ["18:00", "24:00"]
days = [["2026-12-20", "2026-12-20"]]
[[event]]
name = "Later"
days = [["2027-01-01", "2027-01-02"]]
"#;

#[test]
fn what_favors_a_player_is_listed_with_its_time() {
    const HOUR: u32 = 3600;
    let day = Day::read("2026-12-20").unwrap();
    let mut world = world();
    let id = hero(&mut world, &[], &[]);
    world.festivals = Arc::new(festivals::read(YEAR).unwrap());
    world.set_server_save(day.at(10, 0, 0).unix());
    world.set_epoch(day.at(19, 0, 0).unix() - world.now() / 1000);
    let list = |world: &World| {
        let known = world.bonuses(id).into_iter();
        known
            .map(|it| (it.kind, it.name.to_owned(), it.item, it.left, it.whole))
            .collect::<Vec<_>>()
    };
    let event = |name: &str, left, whole| (BonusKind::Event, name.to_owned(), 0, left, whole);
    let events = [
        event("Double Loot", 15 * HOUR, 72 * HOUR),
        event("Happy Evening", 5 * HOUR, 6 * HOUR),
    ];
    assert_eq!(list(&world), events);

    world.take_events();
    let now = i64::try_from(world.unix_time()).unwrap();
    let mut wait = |name: &str, kind, item, seconds: u32| {
        let ends = kinetix_core::Data::Whole(now + i64::from(seconds));
        let player = world.creature_mut(id).unwrap().player_mut().unwrap();
        player.data.set(&format!("exhaustion.{name}"), Some(ends));
        world.show_wait(id, name, (kind, item), seconds);
    };
    wait("lemon", WaitKind::Food, CUPCAKE, 600);
    wait("concoction.9", WaitKind::Potion, POTION, 86_400);
    let drink = Affliction {
        variant: POTION.into(),
        ..Affliction::simple(Ailment::Concoction, Some(3_600_000))
    };
    assert!(world.afflict(id, &drink, None));
    world.show_concoction(id, POTION, HOUR);
    let changed = GameEvent::BonusesChanged { id };
    let events_now = world.take_events();
    assert_eq!(events_now.iter().filter(|&it| *it == changed).count(), 1);

    told(&mut world, id, 60);
    let line = |kind, name: &str, item, left, whole| (kind, name.to_owned(), item, left, whole);
    let (cupcake, potion) = ("lemon cupcake", "charm upgrade");
    let (food, drinks) = (WaitKind::Food, WaitKind::Potion);
    let known = list(&world);
    assert_eq!(
        known[2..],
        [
            line(BonusKind::Potion, potion, POTION, 3540, HOUR),
            line(BonusKind::Wait(drinks), potion, POTION, 86_340, 86_400),
            line(BonusKind::Wait(food), cupcake, CUPCAKE, 540, 600),
        ]
    );
    // What ended is not there any more, though what was kept still is.
    told(&mut world, id, 5 * u64::from(HOUR));
    let kinds: Vec<_> = list(&world).into_iter().map(|it| it.0).collect();
    assert_eq!(kinds, [BonusKind::Event, BonusKind::Wait(drinks)]);
    // Scripts may count from a second later; it is never more than all of it.
    let ends = i64::try_from(world.unix_time()).unwrap() + 601;
    let player = world.creature_mut(id).unwrap().player_mut().unwrap();
    let ends = Some(kinetix_core::Data::Whole(ends));
    player.data.set("exhaustion.lemon", ends);
    let last = list(&world).pop().unwrap();
    assert_eq!((last.3, last.4), (600, 600));
    // Who is not a player has none.
    let other = beast(&mut world);
    assert!(world.bonuses(other).is_empty());
}
