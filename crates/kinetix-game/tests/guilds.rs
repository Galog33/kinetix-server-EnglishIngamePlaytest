// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Guilds: who is a mate or an enemy, the bank, and wars.
#![allow(clippy::unwrap_used, clippy::field_reassign_with_default)]

use kinetix_core::{
    Element, GuildBook, GuildChange, GuildRank, GuildRecord, GuildWar, Position, WarEnd,
};
use kinetix_data::{
    guilds::GuildRules,
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Affliction, Ailment, Aim, Blow, Channel, Creature, CreatureId, CreatureKind, Emblem, GameEvent,
    GuildProblem, Origin, Player, Realm, Refusal, Strike, World,
};

fn at(x: u16, y: u16) -> Position {
    Position::new(100 + x, 100 + y, 7)
}

fn world() -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let tiles: Vec<_> = (0..50 * 50)
        .map(|n| RawTile {
            position: at(n % 50, n / 50),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let map = BaseMap::from_tiles(&tiles, &types).unwrap();
    let mut world = World::new(map, types);
    world.set_time(1_000_000);
    world
}

fn player(world: &mut World, name: &str, (level, vocation): (u32, u8), at: Position) -> CreatureId {
    let mut player = Player::default();
    player.level = level;
    player.experience = kinetix_game::experience_for_level(level);
    player.vocation = vocation;
    player.stamina_minutes = 30 * 60;
    player.character = name.bytes().map(u32::from).sum();
    let mut creature = Creature::new(name, at, 500);
    creature.kind = CreatureKind::Player(Box::new(player));
    world.add_creature(creature)
}

#[test]
fn advertising_messages_are_shared_only_with_eligible_players() {
    let mut world = world();
    let beginner = player(&mut world, "Beginner", (8, 0), at(4, 4));
    let knight = player(&mut world, "Knight", (20, 4), at(5, 5));
    let tutor = player(&mut world, "Tutor", (20, 4), at(6, 6));
    world
        .creature_mut(tutor)
        .unwrap()
        .player_mut()
        .unwrap()
        .rank = 4;
    for (channel, allowed, forbidden) in [
        (Channel::Advertising, knight, beginner),
        (Channel::BeginnersAdvertising, beginner, knight),
    ] {
        assert!(world.may_join(allowed, channel));
        assert!(!world.may_join(forbidden, channel));
        assert!(world.share_channel(allowed, tutor, channel));
        assert!(!world.share_channel(allowed, forbidden, channel));
        assert!(!world.share_channel(forbidden, allowed, channel));
        assert!(!world.share_channel(forbidden, forbidden, channel));
    }
}

fn guild(id: u32, name: &str, bank: u64) -> GuildRecord {
    let rank = |level: u8| GuildRank {
        id: id * 10 + u32::from(level),
        name: format!("Level {level}").into(),
        level,
        goal: None,
    };
    GuildRecord {
        id,
        name: name.into(),
        bank,
        ranks: vec![rank(3), rank(2), rank(1)],
        ..GuildRecord::default()
    }
}

/// Ana leads the Knights, where Bia is; Caio leads the Mages. Davi has none.
fn four(wars: Vec<GuildWar>) -> (World, [CreatureId; 4]) {
    let mut world = world();
    let mut rules = rules();
    rules.premium = false;
    rules.one_office_per_account = false;
    world.guild_rules = Some(rules);
    world.load_guilds(GuildBook {
        guilds: vec![guild(1, "Knights", 500), guild(2, "Mages", 0)],
        wars,
        ..GuildBook::default()
    });
    let people = [
        ("Ana", Some((1, 13))),
        ("Bia", Some((1, 11))),
        ("Caio", Some((2, 23))),
        ("Davi", None),
    ];
    let mut x = 4;
    let people = people.map(|(name, place)| {
        x += 1;
        let id = player(&mut world, name, (60, 4), at(x, 5));
        if let Some((guild, rank)) = place {
            world.join_guild(id, guild, rank).unwrap();
        }
        id
    });
    // As it would be just after the server opened.
    changes(&mut world);
    world.take_events();
    (world, people)
}

/// Those that the server comes with.
fn rules() -> GuildRules {
    GuildRules::read(include_str!("../../../data/systems/guilds/guilds.toml")).unwrap()
}

/// What changed, but for what the members read about it and whether the guild
/// has all it needs.
fn changes(world: &mut World) -> Vec<GuildChange> {
    let mut changes = world.take_guild_changes();
    changes.retain(|change| {
        !matches!(
            change,
            GuildChange::News { .. } | GuildChange::Standing { .. }
        )
    });
    changes
}

fn war(kill_limit: u32) -> GuildWar {
    GuildWar {
        id: 7,
        guilds: [2, 1],
        kill_limit,
        ..GuildWar::default()
    }
}

fn kill(world: &mut World, killer: CreatureId, victim: CreatureId) {
    let hurt = [(Element::Pure, 100_000), (Element::Pure, 0)];
    world.finish_wound(victim, hurt, Some(killer), kinetix_game::Mark::default());
    world.bury(victim);
    world.take_fallen();
}

fn news(world: &mut World, id: CreatureId) -> Vec<String> {
    let events = world.take_events().into_iter();
    let texts = events.filter_map(|event| match event {
        GameEvent::Told { id: to, text, .. } if to == id => Some(text.to_string()),
        _ => None,
    });
    texts.collect()
}

#[test]
fn emblems_tell_mates_enemies_and_others() {
    let (world, [ana, bia, caio, davi]) = four(Vec::new());
    assert_eq!(world.emblem_seen(ana, bia), Emblem::Member);
    assert_eq!(world.emblem_seen(ana, ana), Emblem::Member);
    assert_eq!(world.emblem_seen(ana, caio), Emblem::Other);
    assert_eq!(world.emblem_seen(davi, caio), Emblem::Other);
    assert_eq!(world.emblem_seen(caio, davi), Emblem::None);
    let (world, [ana, bia, caio, davi]) = four(vec![war(0)]);
    assert_eq!(world.emblem_seen(ana, bia), Emblem::Ally);
    assert_eq!(world.emblem_seen(ana, caio), Emblem::Enemy);
    assert_eq!(world.emblem_seen(davi, caio), Emblem::Neutral);
}

#[test]
fn a_war_that_reached_its_time_is_over() {
    let mut over = war(0);
    over.ends_at = 1;
    let (mut world, [ana, _, caio, _]) = four(vec![over]);
    world.set_time(1_800_000_000_000);
    assert_eq!(world.emblem_seen(ana, caio), Emblem::Other);
}

#[test]
fn only_mates_share_the_channel_named_after_the_guild() {
    let (world, [ana, bia, caio, davi]) = four(Vec::new());
    assert_eq!(world.channel_name(bia, Channel::Guild), "Knights");
    assert!(world.may_join(ana, Channel::Guild) && !world.may_join(davi, Channel::Guild));
    assert!(world.share_channel(ana, bia, Channel::Guild));
    assert!(!world.share_channel(ana, caio, Channel::Guild));
}

#[test]
fn only_who_answers_for_the_guild_writes_its_message() {
    let (mut world, [ana, bia, _, davi]) = four(Vec::new());
    for nobody in [bia, davi] {
        assert_eq!(world.write_motto(nobody, "Mine"), Err(Refusal::NotPossible));
    }
    let long = format!("  To\u{7} war {}", "é".repeat(400));
    world.write_motto(ana, &long).unwrap();
    let motto = &world.guild(1).unwrap().motto;
    assert!(motto.starts_with("To war") && motto.chars().count() <= 255);
    assert!(motto.len() <= 1020);
    assert_eq!(changes(&mut world).len(), 1);
    assert!(!world.has_guild_changes());
}

#[test]
fn gold_never_appears_or_vanishes_in_the_bank_of_the_guild() {
    let (mut world, [ana, bia, caio, davi]) = four(Vec::new());
    world.set_bank(bia, 100);
    assert_eq!(world.give_to_guild(bia, 101), Err(Refusal::NotEnoughMoney));
    assert_eq!(world.give_to_guild(davi, 0), Err(Refusal::NotPossible));
    world.give_to_guild(bia, 100).unwrap();
    assert_eq!((world.bank(bia), world.guild(1).unwrap().bank), (0, 600));
    assert_eq!(world.take_from_guild(bia, 1), Err(Refusal::NotPossible));
    assert_eq!(world.take_from_guild(caio, 1), Err(Refusal::NotEnoughMoney));
    assert_eq!(
        world.take_from_guild(ana, 601),
        Err(Refusal::NotEnoughMoney)
    );
    world.take_from_guild(ana, 50).unwrap();
    assert_eq!(world.send_to_guild(ana, 1, 10), Err(Refusal::NotPossible));
    assert_eq!(world.send_to_guild(ana, 9, 10), Err(Refusal::NotPossible));
    assert_eq!(world.send_to_guild(bia, 2, 10), Err(Refusal::NotPossible));
    assert_eq!(
        world.send_to_guild(caio, 1, 1),
        Err(Refusal::NotEnoughMoney)
    );
    world.send_to_guild(ana, 2, 300).unwrap();
    let banks = [1, 2].map(|guild| world.guild(guild).unwrap().bank);
    assert_eq!((world.bank(ana), banks), (50, [250, 300]));
    // Whoever moved gold is saved with the guilds.
    let traders = world.take_traders();
    assert!(traders.contains(&ana) && traders.contains(&bia));
    let bank = |guild, gold| GuildChange::Bank { guild, gold };
    assert_eq!(changes(&mut world), [bank(1, 250), bank(2, 300)]);
}

#[test]
fn killing_a_mate_or_an_enemy_in_war_is_no_murder() {
    let (mut world, [ana, bia, caio, davi]) = four(vec![war(0)]);
    for (victim, murders) in [(bia, 0), (caio, 0), (davi, 1)] {
        kill(&mut world, ana, victim);
        let killer = world.creature(ana).unwrap().player().unwrap();
        assert_eq!(killer.kills.len(), murders);
    }
}

#[test]
fn a_war_counts_its_dead_until_someone_wins() {
    let (mut world, [ana, bia, caio, davi]) = four(vec![war(1)]);
    kill(&mut world, ana, davi);
    assert!(!world.has_guild_changes());
    world.take_events();
    kill(&mut world, caio, bia);
    let told = news(&mut world, ana);
    let score =
        "Guild member Bia was killed by Caio of the Mages. The new score is 0:1 frags (limit 1).";
    let won = "Mages has won the war against Knights.";
    assert_eq!(told, [score, won]);
    let changed = changes(&mut world);
    assert!(matches!(
        changed[..],
        [
            GuildChange::Kill { war: 7, by: 2, .. },
            GuildChange::WarOver {
                war: 7,
                winner: Some(2),
                how: WarEnd::Kills,
                prize: 0,
                ..
            }
        ]
    ));
    assert_eq!(world.emblem_seen(ana, caio), Emblem::Other);
}

fn hurt(world: &mut World, by: CreatureId, id: CreatureId) {
    let hurt = [(Element::Pure, 10), (Element::Pure, 0)];
    world.finish_wound(id, hurt, Some(by), kinetix_game::Mark::default());
}

fn kills_in(world: &mut World) -> usize {
    let changes = changes(world).into_iter();
    changes
        .filter(|change| matches!(change, GuildChange::Kill { .. }))
        .count()
}

/// Passes time as the server does, with everything that was due.
fn live(world: &mut World, seconds: u64) {
    let end = world.now() + seconds * 1000;
    while let Some(when) = world.next_due_at().filter(|&when| when <= end) {
        assert!(world.take_due(when));
    }
    world.set_time(end);
}

#[test]
fn each_side_reads_a_death_in_its_own_way() {
    let (mut world, [ana, bia, caio, davi]) = four(vec![war(1000)]);
    hurt(&mut world, bia, caio);
    world.take_events();
    kill(&mut world, ana, caio);
    let events = world.take_events();
    let told = |who| {
        let texts = events.iter().filter_map(move |event| match event {
            GameEvent::Told { id, text, .. } if *id == who => Some(text.to_string()),
            _ => None,
        });
        texts
            .filter(|text| text.contains("killed by"))
            .collect::<Vec<_>>()
    };
    let ours = "Opponent Caio of the Mages was killed by Ana and Bia. \
        The new score is 1:0 frags (limit 1000).";
    assert_eq!(
        (told(ana), told(bia)),
        (vec![ours.into()], vec![ours.into()])
    );
    let theirs = "Guild member Caio was killed by Ana and Bia of the Knights. \
        The new score is 0:1 frags (limit 1000).";
    assert_eq!(told(caio), [theirs]);
    assert!(told(davi).is_empty());
}

#[test]
fn a_death_someone_else_took_part_in_does_not_count() {
    let (mut world, [ana, bia, caio, davi]) = four(vec![war(1)]);
    hurt(&mut world, davi, caio);
    world.take_events();
    kill(&mut world, ana, caio);
    let told = news(&mut world, ana);
    let text = "Opponent Caio of the Mages was killed by Ana and Davi. The kill doesn't count.";
    assert!(told.iter().any(|told| told == text), "{told:?}");
    assert_eq!(kills_in(&mut world), 0);
    assert!(world.are_at_war(ana, caio));
    // A mate of the victim spoils nothing, and neither does the blow of a
    // monster after those of an enemy.
    hurt(&mut world, ana, bia);
    hurt(&mut world, caio, bia);
    let rat = world.add_creature(Creature::new("Rat", at(9, 9), 100));
    kill(&mut world, rat, bia);
    assert_eq!(kills_in(&mut world), 1);
}

#[test]
fn the_same_enemy_counts_five_times_a_day() {
    let mut known = war(0);
    let (world, _) = four(Vec::new());
    let unix = world.unix_time();
    // One is from before the server opened, and one is of the day before.
    known.fallen = vec![("Bia".into(), unix), ("Caio".into(), unix)];
    let (mut world, [ana, bia, caio, _]) = four(vec![known]);
    for counts in [1, 1, 1, 1, 0, 0] {
        kill(&mut world, caio, bia);
        assert_eq!(kills_in(&mut world), counts);
    }
    kill(&mut world, caio, ana);
    assert_eq!(kills_in(&mut world), 1, "another one still does");
    live(&mut world, 24 * 60 * 60 + 1);
    kill(&mut world, caio, bia);
    assert_eq!(kills_in(&mut world), 1);
}

#[test]
fn time_ends_a_war_and_who_killed_more_wins() {
    for (kills, winner, text) in [
        ([3, 1], Some(2), "Mages has won the war against Knights."),
        ([1, 3], Some(1), "Knights has won the war against Mages."),
        (
            [2, 2],
            None,
            "The war between Mages and Knights has ended in a draw.",
        ),
    ] {
        let mut known = war(0);
        known.kills = kills;
        let (world, _) = four(Vec::new());
        known.ends_at = world.unix_time() + 60;
        let again = known.clone();
        let (mut world, [ana, _, caio, davi]) = four(vec![known]);
        world.start_days();
        live(&mut world, 30);
        assert!(world.are_at_war(ana, caio));
        world.take_events();
        live(&mut world, 60);
        let events = world.take_events();
        let heard = |who| {
            let mut events = events.iter();
            events.any(|it| matches!(it, GameEvent::Told { id, text: told, .. } if *id == who && **told == *text))
        };
        assert!(heard(ana) && heard(caio) && !heard(davi), "{text}");
        let redrawn = events
            .iter()
            .filter(|event| matches!(event, GameEvent::EmblemsChanged { .. }));
        assert_eq!(redrawn.count(), 2);
        let ended = again.ends_at;
        let over = GuildChange::WarOver {
            war: 7,
            at: ended,
            winner,
            how: WarEnd::Time,
            prize: 0,
        };
        assert_eq!(changes(&mut world), [over]);
        assert!(!world.are_at_war(ana, caio));
    }
}

#[test]
fn enemies_find_each_other_where_players_choose_who_may() {
    let (mut world, [ana, _, caio, davi]) = four(vec![war(0)]);
    world.realm = Realm::Optional;
    assert!(world.may_find(ana, caio) && world.may_find(caio, ana));
    assert!(!world.may_find(davi, caio));
    let (mut world, [ana, _, caio, _]) = four(Vec::new());
    world.realm = Realm::Optional;
    assert!(!world.may_find(ana, caio));
}

#[test]
fn who_is_out_of_a_war_does_not_heal_who_was_just_hurt_in_it() {
    let (mut world, [ana, bia, caio, davi]) = four(vec![war(0)]);
    let healed = |world: &mut World, by| {
        world.set_health(bia, 100);
        world.heal(bia, 50, by, Origin::Spell);
        world.creature(bia).unwrap().health() > 100
    };
    hurt(&mut world, davi, bia);
    assert!(healed(&mut world, Some(davi)), "it was no enemy");
    hurt(&mut world, caio, bia);
    assert!(!healed(&mut world, Some(davi)) && !world.may_help(davi, bia));
    for by in [None, Some(ana), Some(bia), Some(caio)] {
        assert!(healed(&mut world, by), "{by:?}");
    }
    assert!(world.may_help(davi, ana), "nobody hurt this one");
    // A spell of who is out of it does not cure either.
    let slow = Affliction::simple(Ailment::Paralyze, Some(60_000));
    let cure = Strike {
        blow: Blow {
            cures: vec![Ailment::Paralyze],
            aggressive: false,
            ..Blow::default()
        },
        ..Strike::default()
    };
    for (by, still) in [(davi, true), (ana, false)] {
        world.afflict(bia, &slow, None);
        world.strike(Some(by), Aim::Creature(bia), &cure);
        assert_eq!(world.has_condition(bia, Ailment::Paralyze), still);
    }
    live(&mut world, 59);
    assert!(!healed(&mut world, Some(davi)));
    live(&mut world, 1);
    assert!(healed(&mut world, Some(davi)));
}

/// The number each of the four has in the database.
fn number_of(name: &str) -> u32 {
    name.bytes().map(u32::from).sum()
}

#[test]
fn who_is_away_still_belongs_to_its_guild() {
    let (mut world, [_, bia, ..]) = four(Vec::new());
    let bia_number = number_of("Bia");
    assert_eq!(world.guild(1).unwrap().members.len(), 2);
    let creature = world.creature_mut(bia).unwrap();
    creature.player_mut().unwrap().experience = 777_000_000;
    world.remove_creature(bia).unwrap();
    let guild = world.guild_of_character(bia_number).unwrap();
    let member = &guild.members[&bia_number];
    assert_eq!((guild.id, member.who.experience), (1, 777_000_000));
    assert_eq!(world.guild_members(1).count(), 1);
    // It is changed while it is away, and comes back to that.
    let ana = world.player_of(number_of("Ana")).unwrap();
    world.give_rank(ana, bia_number, 12).unwrap();
    let bia = player(&mut world, "Bia", (61, 4), at(6, 5));
    assert_eq!(world.guild_rank(bia).unwrap().level, 2);
    assert!(world.are_mates(ana, bia));
    world.dismiss_from_guild(bia_number).unwrap();
    assert!(world.guild_of(bia).is_none() && !world.are_mates(ana, bia));
    let changed = changes(&mut world);
    assert!(matches!(
        changed[..],
        [
            GuildChange::Member { rank: 12, .. },
            GuildChange::Left { guild: 1, .. }
        ]
    ));
}

#[test]
fn nobody_is_in_two_guilds_nor_leads_along_with_another() {
    let (mut world, [ana, bia, _, davi]) = four(Vec::new());
    for (id, guild, rank) in [
        (bia, 2, 21),
        (bia, 1, 12),
        (davi, 9, 11),
        (davi, 1, 21),
        (davi, 1, 13),
    ] {
        assert!(world.join_guild(id, guild, rank).is_err());
    }
    // The leader stays until another leads.
    assert!(world.dismiss_from_guild(number_of("Ana")).is_err());
    assert!(world.dismiss_from_guild(number_of("Davi")).is_err());
    assert!(!world.has_guild_changes());
    world.join_guild(davi, 1, 11).unwrap();
    assert!(world.are_mates(davi, ana));
    let events = world.take_events();
    assert!(events.contains(&GameEvent::GuildJoined { id: davi, guild: 1 }));
}

#[test]
fn ranks_are_given_only_by_who_is_above_and_below_the_own() {
    let (mut world, [ana, bia, caio, davi]) = four(Vec::new());
    world.join_guild(davi, 1, 11).unwrap();
    let [a, b, c, d] = ["Ana", "Bia", "Caio", "Davi"].map(number_of);
    assert_eq!(world.give_rank(bia, d, 11), Err(GuildProblem::NotAllowed));
    assert!(world.give_rank(ana, b, 13).is_err(), "to its own place");
    assert!(world.give_rank(ana, a, 11).is_err(), "itself");
    assert!(world.give_rank(ana, c, 21).is_err(), "of another guild");
    assert!(world.give_rank(caio, b, 21).is_err());
    assert!(
        world.give_rank(ana, b, 21).is_err(),
        "rank of another guild"
    );
    world.give_rank(ana, b, 12).unwrap();
    // A vice leader has power over members, but makes no other vice leader.
    let low = world.add_rank(ana, "Recruit").unwrap();
    assert!(world.give_rank(bia, d, 12).is_err());
    world.give_rank(bia, d, low).unwrap();
    assert!(world.give_rank(bia, a, 11).is_err());
    assert_eq!(world.guild_rank(davi).unwrap().id, low);
}

#[test]
fn a_leader_orders_the_ranks() {
    let (mut world, [ana, bia, ..]) = four(Vec::new());
    let ids = |world: &World| {
        let ranks = world.guild(1).unwrap().ranks.iter();
        ranks.map(|rank| rank.id).collect::<Vec<_>>()
    };
    assert!(world.add_rank(bia, "Mine").is_err());
    for wrong in ["", "  ", "a\tb", &"x".repeat(31)] {
        assert!(world.add_rank(ana, wrong).is_err(), "{wrong:?}");
    }
    let new = world.add_rank(ana, " Elite ").unwrap();
    // Numbers are not shared with ranks of other guilds.
    assert_eq!((new, ids(&world)), (24, vec![13, 12, 11, 24]));
    assert_eq!(&*world.guild(1).unwrap().ranks[3].name, "Elite");
    // Members never go above the vice leaders.
    assert!(world.move_rank(ana, new, 1).is_err());
    assert!(world.move_rank(ana, new, 4).is_err());
    assert!(world.move_rank(ana, 21, 0).is_err());
    world.move_rank(ana, new, 2).unwrap();
    assert_eq!(ids(&world), [13, 12, 24, 11]);
    world.rename_rank(ana, new, "ELITE").unwrap();
    // Two may have the same name, says the manual.
    world.rename_rank(ana, new, "Level 1").unwrap();
    // Used, or the last of its level.
    assert!(world.remove_rank(ana, 11).is_err());
    assert!(world.remove_rank(ana, 12).is_err());
    world.remove_rank(ana, new).unwrap();
    assert_eq!(ids(&world), [13, 12, 11]);
    for number in 0..17 {
        world.add_rank(ana, &format!("Rank {number}")).unwrap();
    }
    assert!(world.add_rank(ana, "One more").is_err());
    changes(&mut world);
    // Nothing is saved for what stays as it was.
    world.move_rank(ana, 13, 0).unwrap();
    assert!(!world.has_guild_changes());
}

#[test]
fn the_owner_says_how_many_deaths_of_one_enemy_count() {
    let (mut world, [ana, _, caio, _]) = four(vec![war(0)]);
    let text = include_str!("../../../data/systems/guilds/guilds.toml");
    let text = text.replace("kills_of_same_victim = 5", "kills_of_same_victim = 1");
    world.guild_rules = Some(GuildRules::read(&text).unwrap());
    kill(&mut world, ana, caio);
    kill(&mut world, ana, caio);
    let changed = changes(&mut world);
    assert_eq!(changed.len(), 1, "{changed:?}");
}
