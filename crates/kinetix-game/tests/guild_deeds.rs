// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The life of a guild: it is founded, finds members, loses them and ends.
#![allow(
    clippy::unwrap_used,
    clippy::indexing_slicing,
    clippy::field_reassign_with_default
)]

use std::collections::BTreeMap;

use kinetix_core::{
    Data, EventPlan, GoalKind, GuildBook, GuildChange, GuildDeed, GuildMember, GuildNews,
    GuildNewsKind, GuildPerson, GuildRank, GuildRecord, Position, RankGoal, WarEnd, WarTerms,
};
use kinetix_data::{
    guilds::GuildRules,
    items::{ItemType, ItemTypes, Layer},
    map::BaseMap,
    otbm::{RawItem, RawTile},
};
use kinetix_game::{
    Affliction, Ailment, Creature, CreatureId, CreatureKind, GameEvent, GuildProblem, Player, World,
};

const NOW: u64 = 1_800_000_000;
const DAY: u64 = 24 * 60 * 60;

fn at(x: u16) -> Position {
    Position::new(100 + x, 100, 7)
}

fn rules() -> GuildRules {
    GuildRules::read(include_str!("../../../data/systems/guilds/guilds.toml")).unwrap()
}

/// A world where the time is some days later.
fn world(days: u64) -> World {
    let mut types = ItemTypes::default();
    let ground = ItemType {
        layer: Layer::Ground,
        ground_speed: 150,
        ..ItemType::default()
    };
    types.insert(1, ground);
    let tiles: Vec<_> = (0..60)
        .map(|x| RawTile {
            position: at(x),
            items: vec![RawItem {
                type_id: 1,
                details: None,
            }],
            ..RawTile::default()
        })
        .collect();
    let map = BaseMap::from_tiles(&tiles, &types).unwrap();
    let mut world = World::new(map, types);
    world.set_epoch(NOW + days * DAY);
    world.guild_rules = Some(rules());
    world
}

/// Each one with its own account and premium time.
fn player(world: &mut World, character: u16, name: &str) -> CreatureId {
    enter(
        world,
        character,
        (character.into(), 1_000 + u32::from(character)),
        name,
    )
}

fn enter(world: &mut World, x: u16, (character, account): (u32, u32), name: &str) -> CreatureId {
    let mut player = Player::default();
    player.level = 50;
    player.experience = kinetix_game::experience_for_level(50);
    player.vocation = 4;
    player.character = character;
    player.account = account;
    player.premium_until = u32::MAX;
    let mut creature = Creature::new(name, at(x), 500);
    creature.kind = CreatureKind::Player(Box::new(player));
    let id = world.add_creature(creature);
    world.set_bank(id, 5_000);
    id
}

fn change(world: &mut World, id: CreatureId, change: impl FnOnce(&mut Player)) {
    change(world.creature_mut(id).unwrap().player_mut().unwrap());
}

fn found(name: &str) -> GuildDeed {
    GuildDeed::Found {
        name: name.into(),
        motto: "Hail!".into(),
        description: "We hunt.".into(),
        emblem: 0x0105_4F03,
    }
}

fn apply(guild: u32) -> GuildDeed {
    GuildDeed::Apply {
        guild,
        message: "Take me".into(),
    }
}

/// A guild with ranks 3, 2 and 1 more than ten times its number. Members go
/// from one more than a hundred times its number: the leader, four vice
/// leaders and one more.
fn record(id: u32, name: &str, bank: u64) -> GuildRecord {
    let rank = |level: u8| GuildRank {
        id: id * 10 + u32::from(level),
        name: format!("Level {level}").into(),
        level,
        goal: None,
    };
    let members = (1..=6).map(|index| {
        let level = match index {
            1 => 3,
            6 => 1,
            _ => 2,
        };
        let member = GuildMember {
            who: GuildPerson {
                name: format!("{name} {index}").into(),
                account: id * 100 + index,
                premium_until: u64::from(u32::MAX),
                vocation: 4,
                experience: 4_200,
                achievement_points: 0,
            },
            rank: id * 10 + level,
            joined_at: NOW - u64::from(100 - index) * DAY,
            ..GuildMember::default()
        };
        (id * 100 + index, member)
    });
    GuildRecord {
        id,
        name: name.into(),
        bank,
        is_active: true,
        takes_applications: true,
        ranks: vec![rank(3), rank(2), rank(1)],
        members: members.collect(),
        ..GuildRecord::default()
    }
}

fn load(world: &mut World, guilds: Vec<GuildRecord>) {
    world.load_guilds(GuildBook {
        guilds,
        ..GuildBook::default()
    });
    world.review_guilds();
    world.take_guild_changes();
    world.take_events();
}

/// The member with this number, who comes to the world.
fn member(world: &mut World, character: u32) -> CreatureId {
    let guild = world.guild_of_character(character).unwrap();
    let who = guild.members[&character].who.clone();
    let place = u16::try_from(world.players().count()).unwrap();
    enter(world, place, (character, who.account), &who.name)
}

fn news(changes: &[GuildChange]) -> Vec<(u32, &GuildNews)> {
    let news = changes.iter().filter_map(|change| match change {
        GuildChange::News { guild, news } => Some((*guild, &**news)),
        _ => None,
    });
    news.collect()
}

fn kinds(changes: &[GuildChange]) -> Vec<GuildNewsKind> {
    news(changes).iter().map(|(_, news)| news.kind).collect()
}

#[test]
fn a_guild_is_founded_with_what_it_takes() {
    let mut world = world(0);
    let ana = player(&mut world, 1, "Ana");
    let refused = |world: &mut World, name: &str| world.do_guild_deed(ana, found(name));
    for (name, why) in [
        ("Ab", GuildProblem::NameLength),
        (&*"A".repeat(30), GuildProblem::NameLength),
        ("knights", GuildProblem::NameLetters),
        ("Red 7", GuildProblem::NameLetters),
        ("Red  Rose", GuildProblem::NameLetters),
        ("Red'", GuildProblem::NameLetters),
        ("Red-Rose", GuildProblem::NameLetters),
        ("R\u{e9}d", GuildProblem::NameLetters),
        ("A\nB C", GuildProblem::NameLetters),
    ] {
        assert_eq!(refused(&mut world, name), Err(why), "{name:?}");
    }
    let mut dear = rules();
    (dear.minimum_level, dear.cost) = (51, 5_001);
    world.guild_rules = Some(dear);
    assert_eq!(refused(&mut world, "Red"), Err(GuildProblem::LowLevel));
    change(&mut world, ana, |player| player.level = 51);
    assert_eq!(refused(&mut world, "Red"), Err(GuildProblem::NotEnoughGold));
    change(&mut world, ana, |player| player.premium_until = 0);
    assert_eq!(refused(&mut world, "Red"), Err(GuildProblem::Premium));
    change(&mut world, ana, |player| player.premium_until = u32::MAX);
    world.set_bank(ana, 5_002);
    world.afflict(
        ana,
        &Affliction::simple(Ailment::InFight, Some(60_000)),
        None,
    );
    assert_eq!(refused(&mut world, "Red"), Err(GuildProblem::Fighting));
    world.cure(ana, Ailment::InFight);
    dear.enabled = false;
    world.guild_rules = Some(dear);
    assert_eq!(refused(&mut world, "Red"), Err(GuildProblem::Disabled));
    assert!(!world.has_guild_changes() && world.bank(ana) == 5_002);

    dear.enabled = true;
    world.guild_rules = Some(dear);
    // Twenty patterns, the colors of outfits and up to 63 symbols.
    let painted = |world: &mut World, name: &str, look: u32| {
        let mut deed = found(name);
        if let GuildDeed::Found { emblem, .. } = &mut deed {
            *emblem = look;
        }
        world.do_guild_deed(ana, deed)
    };
    for look in [
        0x0005_4F03,
        0x1505_4F03,
        0x1485_4F03,
        0x1405_8503,
        0x1405_4F40,
    ] {
        let refused = painted(&mut world, "Red", look);
        assert_eq!(refused, Err(GuildProblem::NotAllowed), "{look:#x}");
    }
    painted(&mut world, " Red Rose ", 0x1484_843F).unwrap();
    let guild = world.guild_of(ana).unwrap();
    assert_eq!((&*guild.name, &*guild.motto), ("Red Rose", "Hail!"));
    assert_eq!(guild.emblem, 0x1484_843F);
    assert_eq!((guild.is_active, guild.ends_at), (false, NOW + 3 * DAY));
    let names: Vec<_> = guild.ranks.iter().map(|rank| &*rank.name).collect();
    assert_eq!(names, ["Leader", "Vice Leader", "Member"]);
    assert_eq!(guild.level_of(1), Some(3));
    assert_eq!(world.bank(ana), 1);
    assert_eq!(world.data.get("guilds.last"), Some(&Data::Whole(1)));
    let events = world.take_events();
    assert!(events.contains(&GameEvent::GuildJoined { id: ana, guild: 1 }));
    // Whoever paid is saved along with it.
    assert!(world.take_traders().contains(&ana));
    let changes = world.take_guild_changes();
    assert!(matches!(&changes[0], GuildChange::Founded(guild) if guild.members.len() == 1));
    assert_eq!(kinds(&changes), [GuildNewsKind::Founded]);
    let twice = world.do_guild_deed(ana, found("Blue"));
    assert_eq!(twice, Err(GuildProblem::HasGuild));

    let bia = player(&mut world, 2, "Bia");
    change(&mut world, bia, |player| player.level = 51);
    world.set_bank(bia, 9_000);
    let same = world.do_guild_deed(bia, found("RED ROSE"));
    assert_eq!(same, Err(GuildProblem::NameTaken));
    // One leader or vice leader for each account.
    let own = world.creature(ana).unwrap().player().unwrap().account;
    change(&mut world, bia, |player| player.account = own);
    let same = world.do_guild_deed(bia, found("Blue"));
    assert_eq!(same, Err(GuildProblem::HasOffice));
}

#[test]
fn numbers_of_guilds_are_never_used_again() {
    let mut world = world(0);
    let ana = player(&mut world, 1, "Ana");
    for number in 1..=2 {
        world.do_guild_deed(ana, found("Red Rose")).unwrap();
        assert_eq!(world.guild_number(ana), Some(number));
        world
            .do_guild_deed(ana, GuildDeed::Disband("red rose".into()))
            .unwrap();
    }
    world.load_guilds(GuildBook::default());
    world.do_guild_deed(ana, found("Red Rose")).unwrap();
    assert_eq!(world.guild_number(ana), Some(3));
}

#[test]
fn who_was_invited_may_join() {
    let mut world = world(0);
    load(
        &mut world,
        vec![record(1, "Knights", 0), record(2, "Mages", 0)],
    );
    let vice = member(&mut world, 102);
    let last = member(&mut world, 106);
    let davi = player(&mut world, 40, "Davi");
    let who = world.person(davi).unwrap();
    let invite = |world: &mut World, by| world.invite_to_guild(by, 40, who.clone());
    assert_eq!(invite(&mut world, last), Err(GuildProblem::NotAllowed));
    assert_eq!(invite(&mut world, davi), Err(GuildProblem::NoGuild));
    let join = |world: &mut World| world.do_guild_deed(davi, GuildDeed::Join(1));
    assert_eq!(join(&mut world), Err(GuildProblem::NotAllowed));
    invite(&mut world, vice).unwrap();
    assert_eq!(invite(&mut world, vice), Err(GuildProblem::AlreadyInvited));
    assert_eq!(world.invitations_of(40).count(), 1);
    let (guilds, people) = world.take_guild_stir();
    assert!(guilds.contains(&1) && people.contains(&40));
    // It is taken back, or not wanted.
    world.do_guild_deed(vice, GuildDeed::Uninvite(40)).unwrap();
    assert_eq!(join(&mut world), Err(GuildProblem::NotAllowed));
    invite(&mut world, vice).unwrap();
    world.do_guild_deed(davi, GuildDeed::Decline(1)).unwrap();
    assert_eq!(join(&mut world), Err(GuildProblem::NotAllowed));
    invite(&mut world, vice).unwrap();
    let there = world.invite_to_guild(vice, 201, who.clone());
    assert_eq!(there, Err(GuildProblem::OtherHasGuild));

    world.afflict(
        davi,
        &Affliction::simple(Ailment::InFight, Some(60_000)),
        None,
    );
    assert_eq!(join(&mut world), Err(GuildProblem::Fighting));
    world.cure(davi, Ailment::InFight);
    let mut small = rules();
    small.maximum_members = 6;
    world.guild_rules = Some(small);
    assert_eq!(join(&mut world), Err(GuildProblem::Full));
    world.guild_rules = Some(rules());
    // Joining one ends what it waited for elsewhere.
    world.do_guild_deed(davi, apply(2)).unwrap();
    assert!(world.has_applied(40));
    join(&mut world).unwrap();
    assert!(!world.has_applied(40) && world.invitations_of(40).next().is_none());
    assert_eq!(world.guild_rank(davi).unwrap().level, 1);
    assert_eq!(join(&mut world), Err(GuildProblem::HasGuild));
}

#[test]
fn applications_are_answered_once_and_refusals_last() {
    let mut world = world(0);
    load(&mut world, vec![record(1, "Knights", 0)]);
    let vice = member(&mut world, 102);
    let davi = player(&mut world, 40, "Davi");
    let eva = player(&mut world, 41, "Eva");
    world.do_guild_deed(davi, apply(1)).unwrap();
    world.do_guild_deed(eva, apply(1)).unwrap();
    assert_eq!(
        world.do_guild_deed(davi, apply(1)),
        Err(GuildProblem::AlreadyApplied)
    );
    assert_eq!(
        world.do_guild_deed(davi, apply(9)),
        Err(GuildProblem::NoSuchGuild)
    );
    let answer = |accepts, character| GuildDeed::Answer { character, accepts };
    assert_eq!(
        world.do_guild_deed(davi, answer(true, 40)),
        Err(GuildProblem::NoGuild)
    );
    world.do_guild_deed(vice, answer(false, 40)).unwrap();
    assert_eq!(
        world.do_guild_deed(vice, answer(true, 40)),
        Err(GuildProblem::NotAllowed)
    );
    assert_eq!(
        world.do_guild_deed(davi, apply(1)),
        Err(GuildProblem::AppliedTooSoon)
    );
    // Nor by taking it back first.
    assert_eq!(
        world.do_guild_deed(davi, GuildDeed::Unapply(1)),
        Err(GuildProblem::NotAllowed)
    );
    assert!(!world.has_applied(40) && world.has_applied(41));
    // Closed for new ones, but not for those that wait.
    world
        .do_guild_deed(vice, GuildDeed::TakeApplications(false))
        .unwrap();
    let fox = player(&mut world, 42, "Fox");
    assert_eq!(
        world.do_guild_deed(fox, apply(1)),
        Err(GuildProblem::NoApplications)
    );
    // Also for who is not here any more.
    world.remove_creature(eva).unwrap();
    world.do_guild_deed(vice, answer(true, 41)).unwrap();
    assert_eq!(world.guild_of_character(41).unwrap().id, 1);

    let guilds: Vec<_> = world.guilds().cloned().collect();
    for (days, left) in [(29, 1), (30, 0)] {
        let mut world = self::world(days);
        load(&mut world, guilds.clone());
        assert_eq!(world.applications_of(40).count(), left, "{days}");
    }
}

#[test]
fn a_character_waits_for_few_guilds() {
    let mut world = world(0);
    load(
        &mut world,
        (1..=11)
            .map(|id| record(id, &format!("G{id}"), 0))
            .collect(),
    );
    let davi = player(&mut world, 40, "Davi");
    for guild in 1..=10 {
        world.do_guild_deed(davi, apply(guild)).unwrap();
    }
    assert_eq!(
        world.do_guild_deed(davi, apply(11)),
        Err(GuildProblem::TooMany)
    );
    world.do_guild_deed(davi, GuildDeed::Unapply(3)).unwrap();
    world.do_guild_deed(davi, apply(11)).unwrap();
}

#[test]
fn members_are_excluded_from_above_and_leave_in_peace() {
    let mut world = world(0);
    load(&mut world, vec![record(1, "Knights", 0)]);
    let [leader, vice, last] = [101, 102, 106].map(|it| member(&mut world, it));
    let exclude = |world: &mut World, by, whom| world.do_guild_deed(by, GuildDeed::Exclude(whom));
    for (by, whom) in [
        (last, 106),
        (last, 102),
        (vice, 101),
        (vice, 103),
        (vice, 102),
        (leader, 101),
    ] {
        assert_eq!(exclude(&mut world, by, whom), Err(GuildProblem::NotAllowed));
    }
    let title = |text: &str| GuildDeed::GiveTitle {
        character: 106,
        title: text.into(),
    };
    assert_eq!(
        world.do_guild_deed(vice, title("Fox")),
        Err(GuildProblem::NotAllowed)
    );
    world
        .do_guild_deed(leader, title(" Fox\nof the north "))
        .unwrap();
    assert_eq!(&*world.guild_seat(last).unwrap().nick, "Fox of the north");

    let fight = Affliction::simple(Ailment::InFight, Some(60_000));
    world.afflict(last, &fight, None);
    assert_eq!(
        exclude(&mut world, vice, 106),
        Err(GuildProblem::OtherFighting)
    );
    assert_eq!(
        world.do_guild_deed(last, GuildDeed::Leave),
        Err(GuildProblem::Fighting)
    );
    world.cure(last, Ailment::InFight);
    exclude(&mut world, vice, 106).unwrap();
    assert!(world.guild_of(last).is_none());
    assert_eq!(
        world.do_guild_deed(leader, GuildDeed::Leave),
        Err(GuildProblem::IsLeader)
    );
    world.do_guild_deed(vice, GuildDeed::Leave).unwrap();
    // Now it lacks a vice leader.
    assert_eq!(world.guild(1).unwrap().ends_at, NOW + 14 * DAY);
}

#[test]
fn a_guild_ends_without_enough_vice_leaders() {
    let mut world = world(0);
    let mut guild = record(1, "Knights", 300);
    guild.members.get_mut(&105).unwrap().who.premium_until = NOW;
    load(&mut world, vec![guild]);
    let guild = world.guild(1).unwrap().clone();
    assert_eq!((guild.is_active, guild.ends_at), (true, NOW + 14 * DAY));
    // The leader and each vice leader hear of it, once a day also if the
    // server opens again.
    assert_eq!(world.take_payments().len(), 5);
    world.review_guilds();
    assert!(world.take_payments().is_empty());
    world.set_epoch(NOW + DAY);
    world.review_guilds();
    assert_eq!(world.take_payments().len(), 5);

    // Another one is found in time.
    let leader = member(&mut world, 101);
    let promote = GuildDeed::GiveRank {
        character: 106,
        rank: 12,
    };
    world.do_guild_deed(leader, promote).unwrap();
    assert_eq!(world.guild(1).unwrap().ends_at, 0);

    for (days, is_there) in [(13, true), (14, false)] {
        let mut world = self::world(days);
        load(&mut world, vec![guild.clone()]);
        assert_eq!(world.guild(1).is_some(), is_there, "{days}");
        // Its gold is lost.
        assert!(world.take_payments().iter().all(|it| it.gold == 0));
    }
    // Who turned guilds off ends none, and time does not run meanwhile.
    let mut world = self::world(20);
    let mut closed = rules();
    closed.enabled = false;
    world.guild_rules = Some(closed);
    world.load_guilds(GuildBook {
        guilds: vec![guild],
        ..GuildBook::default()
    });
    world.review_guilds();
    assert_eq!(world.guild(1).unwrap().ends_at, 0);
}

#[test]
fn vice_leaders_are_fit_for_it() {
    let mut world = world(0);
    let mut first = record(1, "Knights", 0);
    first.members.get_mut(&106).unwrap().who.premium_until = 0;
    load(&mut world, vec![first, record(2, "Mages", 0)]);
    let leader = member(&mut world, 101);
    let promote = |character| GuildDeed::GiveRank {
        character,
        rank: 12,
    };
    let given = world.do_guild_deed(leader, promote(106));
    assert_eq!(given, Err(GuildProblem::OtherPremium));
    let last = member(&mut world, 106);
    change(&mut world, last, |player| player.account = 201);
    let given = world.do_guild_deed(leader, promote(106));
    assert_eq!(given, Err(GuildProblem::OtherHasOffice));
}

#[test]
fn leadership_is_passed_on_with_the_name_of_the_guild() {
    let mut world = world(0);
    load(&mut world, vec![record(1, "Knights", 0)]);
    let [leader, vice] = [101, 102].map(|it| member(&mut world, it));
    let pass = |character, name: &str| GuildDeed::PassLeadership {
        character,
        name: name.into(),
    };
    assert_eq!(
        world.do_guild_deed(vice, pass(102, "Knights")),
        Err(GuildProblem::NotAllowed)
    );
    assert_eq!(
        world.do_guild_deed(leader, pass(102, "Mages")),
        Err(GuildProblem::WrongName)
    );
    assert_eq!(
        world.do_guild_deed(leader, pass(101, "Knights")),
        Err(GuildProblem::NotAllowed)
    );
    world.do_guild_deed(leader, pass(102, "knights ")).unwrap();
    let guild = world.guild(1).unwrap();
    assert_eq!(
        (guild.level_of(101), guild.level_of(102)),
        (Some(2), Some(3))
    );
    assert_eq!(guild.ends_at, 0);
    assert_eq!(world.guild_leaders()[&1].character, 102);
}

/// The leader is deleted in ten days.
fn orphans() -> GuildRecord {
    let mut guild = record(1, "Knights", 0);
    guild.members.get_mut(&101).unwrap().leaves_at = NOW + 10 * DAY;
    guild
}

#[test]
fn vice_leaders_choose_who_leads_after_a_deleted_one() {
    let mut world = world(0);
    load(&mut world, vec![orphans()]);
    let vices = [102, 103, 104, 105].map(|it| member(&mut world, it));
    let last = member(&mut world, 106);
    assert_eq!(world.guild(1).unwrap().ends_at, NOW + 10 * DAY);
    assert_eq!(
        world.do_guild_deed(last, GuildDeed::Vote(102)),
        Err(GuildProblem::NotAllowed)
    );
    assert_eq!(
        world.do_guild_deed(vices[0], GuildDeed::Vote(106)),
        Err(GuildProblem::NotAllowed)
    );
    for (vice, chosen) in [(0, 104), (1, 103), (2, 103)] {
        world
            .do_guild_deed(vices[vice], GuildDeed::Vote(chosen))
            .unwrap();
        assert_eq!(world.guild(1).unwrap().level_of(chosen), Some(2));
    }
    // Two votes each: the one who has been there for longer.
    world.do_guild_deed(vices[3], GuildDeed::Vote(104)).unwrap();
    let guild = world.guild(1).unwrap();
    assert_eq!(
        (guild.level_of(103), guild.level_of(101)),
        (Some(3), Some(1))
    );
    assert!(guild.votes.is_empty());
    assert_eq!(
        guild.ends_at,
        NOW + 14 * DAY,
        "one vice leader is missing now"
    );
}

#[test]
fn an_election_ends_when_the_leader_goes() {
    let mut chosen = orphans();
    chosen.ends_at = NOW + 10 * DAY;
    let silent = chosen.clone();
    chosen.votes = BTreeMap::from([(102, 105)]);
    let mut world = self::world(10);
    load(&mut world, vec![chosen.clone()]);
    let guild = world.guild(1).unwrap();
    assert_eq!((guild.level_of(105), guild.level_of(101)), (Some(3), None));
    // Votes for who has no premium do not count.
    chosen.members.get_mut(&105).unwrap().who.premium_until = 0;
    for guild in [chosen, silent] {
        let mut world = self::world(10);
        load(&mut world, vec![guild]);
        assert!(world.guild(1).is_none());
    }
    // The leader stays after all.
    let mut world = self::world(1);
    let mut stays = record(1, "Knights", 0);
    stays.ends_at = NOW + 10 * DAY;
    stays.votes = BTreeMap::from([(102, 105)]);
    load(&mut world, vec![stays]);
    let guild = world.guild(1).unwrap();
    assert_eq!((guild.ends_at, guild.votes.len()), (0, 0));
}

fn terms(fees: [u64; 2]) -> WarTerms {
    WarTerms {
        days: 30,
        kill_limit: 100,
        fees,
        comment: "For the tower".into(),
    }
}

fn declare(enemy: &str, terms: WarTerms) -> GuildDeed {
    GuildDeed::DeclareWar {
        enemy: enemy.into(),
        terms,
    }
}

/// The Knights, who have 5,000 gold, and the Mages, who have 3,000, with both
/// leaders.
fn rivals() -> (World, [CreatureId; 2]) {
    let mut world = world(0);
    load(
        &mut world,
        vec![record(1, "Knights", 5_000), record(2, "Mages", 3_000)],
    );
    let leaders = [101, 201].map(|it| member(&mut world, it));
    (world, leaders)
}

#[test]
fn both_guilds_agree_on_a_war() {
    let (mut world, [ana, bia]) = rivals();
    let vice = member(&mut world, 102);
    let first = declare("mages", terms([1_000, 600]));
    assert_eq!(
        world.do_guild_deed(vice, first.clone()),
        Err(GuildProblem::NotAllowed)
    );
    for wrong in [
        WarTerms {
            days: 6,
            ..terms([0, 0])
        },
        WarTerms {
            days: 181,
            ..terms([0, 0])
        },
        WarTerms {
            kill_limit: 9,
            ..terms([0, 0])
        },
        WarTerms {
            kill_limit: 1_001,
            ..terms([0, 0])
        },
        terms([0, 2_000_000_001]),
    ] {
        assert_eq!(
            world.do_guild_deed(ana, declare("Mages", wrong)),
            Err(GuildProblem::Terms)
        );
    }
    let nobody = world.do_guild_deed(ana, declare("Knights", terms([0, 0])));
    assert_eq!(nobody, Err(GuildProblem::NoSuchGuild));
    world.do_guild_deed(ana, first.clone()).unwrap();
    assert_eq!(
        world.do_guild_deed(ana, first.clone()),
        Err(GuildProblem::AlreadyAtWar)
    );
    let back = declare("Knights", terms([0, 0]));
    assert_eq!(
        world.do_guild_deed(bia, back),
        Err(GuildProblem::AlreadyAtWar)
    );
    // Who declared one takes nobody in, who did not may go on.
    let davi = player(&mut world, 40, "Davi");
    let who = world.person(davi).unwrap();
    assert_eq!(
        world.invite_to_guild(ana, 40, who.clone()),
        Err(GuildProblem::AtWar)
    );
    world.invite_to_guild(bia, 40, who).unwrap();

    let war = world.war_offers_of(1).next().unwrap().id;
    assert_eq!(
        world.do_guild_deed(ana, GuildDeed::AcceptWar(war)),
        Err(GuildProblem::NotAllowed)
    );
    assert_eq!(
        world.do_guild_deed(bia, GuildDeed::CancelWar(war)),
        Err(GuildProblem::NotAllowed)
    );
    // The Mages want to put less at stake, and now the Knights answer.
    let other = GuildDeed::ChangeTerms {
        war,
        terms: terms([500, 1_000]),
    };
    world.do_guild_deed(bia, other.clone()).unwrap();
    assert_eq!(
        world.war_offers_of(2).next().unwrap().terms.fees,
        [1_000, 500]
    );
    assert_eq!(
        world.do_guild_deed(bia, other),
        Err(GuildProblem::NotAllowed)
    );
    world.do_guild_deed(ana, GuildDeed::AcceptWar(war)).unwrap();
    // Nothing is paid until the server save.
    assert_eq!(world.guild(1).unwrap().bank, 5_000);
    assert!(!world.are_at_war(ana, bia));
    world.review_guilds();
    assert!(world.are_at_war(ana, bia));
    let banks = |world: &World| [1, 2].map(|guild| world.guild(guild).unwrap().bank);
    assert_eq!(banks(&world), [5_000 - 2_000, 3_000 - 1_500]);
    let begun = world.wars_of(1).next().unwrap();
    assert_eq!((begun.ends_at, begun.kill_limit), (NOW + 30 * DAY, 100));

    // Giving up costs all that was at stake.
    world.take_guild_changes();
    let surrender = |name: &str| GuildDeed::Surrender {
        war,
        name: name.into(),
    };
    assert_eq!(
        world.do_guild_deed(bia, surrender("Knights")),
        Err(GuildProblem::WrongName)
    );
    world.do_guild_deed(bia, surrender("Mages")).unwrap();
    assert_eq!(banks(&world), [3_000 + 1_500, 1_500]);
    let changes = world.take_guild_changes();
    let over = GuildChange::WarOver {
        war,
        at: world.unix_time(),
        winner: Some(1),
        how: WarEnd::Surrender,
        prize: 500,
    };
    assert_eq!(changes[0], over);
    let read = news(&changes);
    assert_eq!(
        (read[0].1.kind, read[0].1.gold),
        (GuildNewsKind::WarWon, 1_500)
    );
    assert_eq!(
        (read[1].1.kind, read[1].1.gold),
        (GuildNewsKind::WarLost, 0)
    );
    assert_eq!(
        world.do_guild_deed(bia, surrender("Mages")),
        Err(GuildProblem::NotAllowed)
    );
}

#[test]
fn a_war_waits_for_the_gold_of_both() {
    let (mut world, [ana, bia]) = rivals();
    world
        .do_guild_deed(ana, declare("Mages", terms([0, 2_001])))
        .unwrap();
    let war = world.war_offers_of(1).next().unwrap().id;
    world.do_guild_deed(bia, GuildDeed::AcceptWar(war)).unwrap();
    world.review_guilds();
    assert!(!world.are_at_war(ana, bia));
    assert_eq!(
        world.guild(1).unwrap().bank,
        5_000,
        "nothing is taken meanwhile"
    );
    world.do_guild_deed(bia, GuildDeed::Deposit(1)).unwrap();
    world.review_guilds();
    assert!(world.are_at_war(ana, bia));
    assert_eq!(world.guild(2).unwrap().bank, 0);
}

#[test]
fn a_refused_war_is_not_declared_again_soon() {
    let (mut world, [ana, bia]) = rivals();
    let first = declare("Mages", terms([0, 0]));
    world.do_guild_deed(ana, first.clone()).unwrap();
    let war = world.war_offers_of(1).next().unwrap().id;
    world.do_guild_deed(bia, GuildDeed::RefuseWar(war)).unwrap();
    assert_eq!(
        world.do_guild_deed(ana, first.clone()),
        Err(GuildProblem::Truce)
    );
    let back = declare("Knights", terms([0, 0]));
    assert_eq!(
        world.do_guild_deed(bia, back.clone()),
        Err(GuildProblem::Truce)
    );
    world.set_time(world.now() + 7 * DAY * 1_000);
    world.do_guild_deed(bia, back).unwrap();
    // Taken back it leaves nothing behind.
    let war = world.war_offers_of(1).next().unwrap().id;
    world.do_guild_deed(bia, GuildDeed::CancelWar(war)).unwrap();
    world.do_guild_deed(ana, first).unwrap();
    // Nobody answers.
    world.set_time(world.now() + 7 * DAY * 1_000);
    world.review_guilds();
    assert_eq!(world.war_offers_of(1).count(), 0);
}

#[test]
fn a_guild_has_only_so_many_wars() {
    let mut world = world(0);
    let guilds = (1..=7).map(|id| record(id, &format!("G{id}"), 0));
    let mut guilds: Vec<_> = guilds.collect();
    guilds[6].members.retain(|character, _| *character == 701);
    load(&mut world, guilds);
    let ana = member(&mut world, 101);
    let unready = world.do_guild_deed(ana, declare("G7", terms([0, 0])));
    assert_eq!(unready, Err(GuildProblem::OtherNotReady));
    for enemy in 2..=6 {
        world
            .do_guild_deed(ana, declare(&format!("G{enemy}"), terms([0, 0])))
            .unwrap();
    }
    let zoe = member(&mut world, 201);
    world
        .do_guild_deed(zoe, declare("G3", terms([0, 0])))
        .unwrap();
    let last = declare("G7", terms([0, 0]));
    // Declarations of others do not count until they are accepted.
    assert_eq!(
        world.do_guild_deed(ana, last),
        Err(GuildProblem::OtherNotReady)
    );
    let lia = member(&mut world, 301);
    world
        .do_guild_deed(lia, declare("G4", terms([0, 0])))
        .unwrap();
}

#[test]
fn who_disbands_loses_its_wars() {
    let (mut world, [ana, bia]) = rivals();
    world
        .do_guild_deed(ana, declare("Mages", terms([1_000, 600])))
        .unwrap();
    let war = world.war_offers_of(1).next().unwrap().id;
    world.do_guild_deed(bia, GuildDeed::AcceptWar(war)).unwrap();
    world.review_guilds();
    let before = world.bank(ana);
    world.take_events();
    assert_eq!(
        world.do_guild_deed(ana, GuildDeed::Disband("Mages".into())),
        Err(GuildProblem::WrongName)
    );
    world
        .do_guild_deed(ana, GuildDeed::Disband("Knights".into()))
        .unwrap();
    assert!(world.guild(1).is_none() && world.guild_of(ana).is_none());
    // 600 back, 1,000 won; what was left in the bank is lost.
    assert_eq!(world.guild(2).unwrap().bank, 3_000 - 1_600 + 1_600);
    assert_eq!(world.bank(ana), before);
    let events = world.take_events();
    assert!(events.contains(&GameEvent::GuildLeft { id: ana, guild: 1 }));
    // Nothing is written about it after it is gone.
    let changes = world.take_guild_changes();
    let gone = changes
        .iter()
        .position(|it| *it == GuildChange::Gone { guild: 1 });
    let after = &changes[gone.unwrap() + 1..];
    assert!(news(after).iter().all(|(guild, _)| *guild != 1));
    assert!(
        !after
            .iter()
            .any(|it| matches!(it, GuildChange::Bank { guild: 1, .. }))
    );
}

#[test]
fn a_sold_character_leaves_all_of_it() {
    let mut world = world(0);
    load(
        &mut world,
        vec![record(1, "Knights", 0), record(2, "Mages", 0)],
    );
    let davi = player(&mut world, 40, "Davi");
    world.do_guild_deed(davi, apply(1)).unwrap();
    let who = world.person(davi).unwrap();
    let vice = member(&mut world, 202);
    world.invite_to_guild(vice, 40, who).unwrap();
    world.forget_sold_character(40);
    world.forget_sold_character(106);
    assert!(!world.has_applied(40) && world.invitations_of(40).next().is_none());
    assert!(world.guild_of_character(106).is_none());
}

#[test]
fn wars_and_applications_are_turned_off_alone() {
    let (mut world, [ana, bia]) = rivals();
    let begins = |world: &mut World| {
        let declared = declare("Mages", terms([1_000, 600]));
        world.do_guild_deed(ana, declared)?;
        let war = world.war_offers_of(1).next().unwrap().id;
        world.do_guild_deed(bia, GuildDeed::AcceptWar(war))
    };
    begins(&mut world).unwrap();
    let mut fewer = rules();
    fewer.wars = false;
    fewer.applications = false;
    world.guild_rules = Some(fewer);
    // What was agreed on does not begin, and costs nothing.
    world.review_guilds();
    assert!(world.war_offers_of(1).next().is_none() && !world.are_at_war(ana, bia));
    assert_eq!(
        [1, 2].map(|it| world.guild(it).unwrap().bank),
        [5_000, 3_000]
    );
    assert_eq!(begins(&mut world), Err(GuildProblem::Disabled));
    let davi = player(&mut world, 40, "Davi");
    assert_eq!(
        world.do_guild_deed(davi, apply(1)),
        Err(GuildProblem::Disabled)
    );
    // The rest goes on.
    let who = world.person(davi).unwrap();
    world.invite_to_guild(ana, 40, who).unwrap();

    // One that began is fought to its end.
    world.guild_rules = Some(rules());
    begins(&mut world).unwrap();
    world.review_guilds();
    world.guild_rules = Some(fewer);
    world.review_guilds();
    assert!(world.are_at_war(ana, bia));
}

fn goal(kind: GoalKind, amount: u32) -> Option<RankGoal> {
    Some(RankGoal { kind, amount })
}

/// A guild with three ranks for members, numbered from the lowest: 11, 14 and
/// 15. The last member has been in it for 94 days, at level 15 or so.
fn ladder(goals: [Option<RankGoal>; 3]) -> GuildRecord {
    let mut guild = record(1, "Knights", 0);
    let [low, middle, high] = goals;
    guild.ranks.pop();
    for (id, goal) in [(15, high), (14, middle), (11, low)] {
        guild.ranks.push(GuildRank {
            id,
            name: format!("Rank {id}").into(),
            level: 1,
            goal,
        });
    }
    guild
}

fn rank_after_a_day(guild: GuildRecord) -> u32 {
    let mut world = world(0);
    load(&mut world, vec![guild]);
    world.guild(1).unwrap().members[&106].rank
}

#[test]
fn members_get_the_ranks_they_earned() {
    use GoalKind::{AchievementPoints, Days, Level};
    let level = kinetix_game::level_for_experience(4_200);
    let after = |goals| rank_after_a_day(ladder(goals));
    // Exactly what is asked for is enough, and one more is not there.
    assert_eq!(after([None, goal(Days, 94), None]), 14);
    assert_eq!(after([None, goal(Days, 95), None]), 11);
    assert_eq!(after([None, goal(Level, level), None]), 14);
    assert_eq!(after([None, goal(Level, level + 1), None]), 11);
    assert_eq!(after([None, goal(AchievementPoints, 1), None]), 11);
    // The highest one at once, but not without what the lower ones ask for.
    assert_eq!(after([None, goal(Days, 10), goal(Level, 2)]), 15);
    assert_eq!(after([None, goal(Days, 95), goal(Level, 2)]), 11);
    assert_eq!(after([goal(Days, 95), goal(Days, 1), None]), 11);
    // One that asks for nothing is only given by others.
    assert_eq!(after([None, None, goal(Level, 2)]), 15);
    assert_eq!(after([None, None, None]), 11);

    // Nobody loses a rank for it, and nobody above moves.
    let mut guild = ladder([None, goal(Days, 1), goal(Days, 999)]);
    guild.members.get_mut(&106).unwrap().rank = 15;
    let mut world = world(0);
    load(&mut world, vec![guild]);
    let guild = world.guild(1).unwrap();
    let held = guild.members.values().map(|member| member.rank);
    assert_eq!(held.collect::<Vec<_>>(), [13, 12, 12, 12, 12, 15]);
}

#[test]
fn the_leader_keeps_members_from_being_promoted() {
    let mut world = world(0);
    let days = goal(GoalKind::Days, 1);
    load(&mut world, vec![ladder([None, days, None])]);
    let (leader, vice) = (member(&mut world, 101), member(&mut world, 102));
    let one = member(&mut world, 106);
    let rank = |world: &World| world.guild(1).unwrap().members[&106].rank;
    let hold = |character, is_held| GuildDeed::Hold { character, is_held };
    assert_eq!(rank(&world), 14);
    world.take_guild_changes();
    let no = Err(GuildProblem::NotAllowed);
    assert_eq!(world.do_guild_deed(vice, hold(106, true)), no);
    assert_eq!(world.do_guild_deed(one, hold(106, true)), no);
    assert_eq!(world.do_guild_deed(leader, hold(999, true)), no);
    assert!(world.take_guild_changes().is_empty());

    world.do_guild_deed(leader, hold(106, true)).unwrap();
    // The same once more is nothing new.
    world.do_guild_deed(leader, hold(106, true)).unwrap();
    let changes = world.take_guild_changes();
    assert_eq!(kinds(&changes), [GuildNewsKind::Held]);
    let told = news(&changes)[0].1;
    assert_eq!((&*told.who, &*told.whom), ("Knights 1", "Knights 6"));
    let kept = GuildChange::Member {
        guild: 1,
        character: 106,
        rank: 14,
        nick: "".into(),
        joined_at: world.guild(1).unwrap().members[&106].joined_at,
        is_held: true,
    };
    assert!(changes.contains(&kept), "{changes:?}");

    // Who was demoted by hand stays there, until it is let go.
    let give = |rank| GuildDeed::GiveRank {
        character: 106,
        rank,
    };
    world.do_guild_deed(leader, give(11)).unwrap();
    world.review_guilds();
    assert_eq!(rank(&world), 11);
    // Others may still promote it.
    world.do_guild_deed(leader, give(15)).unwrap();
    world.do_guild_deed(leader, give(11)).unwrap();
    let mut off = rules();
    off.automatic_promotion = false;
    world.guild_rules = Some(off);
    let why = Err(GuildProblem::Disabled);
    assert_eq!(world.do_guild_deed(leader, hold(106, false)), why);
    world.guild_rules = Some(rules());
    world.take_guild_changes();
    world.do_guild_deed(leader, hold(106, false)).unwrap();
    assert_eq!(
        kinds(&world.take_guild_changes()),
        [GuildNewsKind::Released]
    );
    world.review_guilds();
    assert_eq!(rank(&world), 14);
}

#[test]
fn promotions_come_with_the_day_and_can_be_turned_off() {
    let mut world = world(0);
    load(&mut world, vec![ladder([None; 3])]);
    let (leader, vice) = (member(&mut world, 101), member(&mut world, 102));
    let one = member(&mut world, 106);
    let set = |rank, goal| GuildDeed::SetRankGoal { rank, goal };
    let points = goal(GoalKind::AchievementPoints, 5);
    let no = Err(GuildProblem::NotAllowed);
    assert_eq!(world.do_guild_deed(vice, set(14, points)), no);
    // Neither vice leaders nor leaders are made this way.
    assert_eq!(world.do_guild_deed(leader, set(12, points)), no);
    assert_eq!(world.do_guild_deed(leader, set(13, points)), no);
    assert_eq!(world.do_guild_deed(leader, set(99, points)), no);
    for amount in [0, 100_000, u32::MAX] {
        let wrong = set(14, goal(GoalKind::Days, amount));
        let why = Err(GuildProblem::RankGoal);
        assert_eq!(world.do_guild_deed(leader, wrong), why);
    }
    assert!(world.take_guild_changes().is_empty());
    world.do_guild_deed(leader, set(14, points)).unwrap();
    let changes = world.take_guild_changes();
    assert_eq!(kinds(&changes), [GuildNewsKind::RankGoal]);
    assert!(matches!(&changes[0], GuildChange::Ranks { ranks, .. } if ranks[3].goal == points));
    // The same once more is nothing new.
    world.do_guild_deed(leader, set(14, points)).unwrap();
    assert!(world.take_guild_changes().is_empty());

    change(&mut world, one, |player| {
        player.data.set("achievements.points", Some(Data::Whole(5)));
    });
    let mut off = rules();
    off.automatic_promotion = false;
    world.guild_rules = Some(off);
    world.review_guilds();
    assert_eq!(world.guild(1).unwrap().members[&106].rank, 11);
    let why = Err(GuildProblem::Disabled);
    assert_eq!(world.do_guild_deed(leader, set(14, None)), why);
    world.guild_rules = Some(rules());
    world.take_guild_changes();
    world.review_guilds();
    let changes = world.take_guild_changes();
    let told = news(&changes)[0].1;
    assert_eq!(
        (told.kind, &*told.who),
        (GuildNewsKind::Advanced, "Knights 6")
    );
    assert_eq!(&*told.detail, "Rank 14");
    let saved = |change: &GuildChange| {
        matches!(
            change,
            GuildChange::Member {
                character: 106,
                rank: 14,
                ..
            }
        )
    };
    assert!(changes.iter().any(saved));
    // It is remembered for when the player is away.
    world.review_guilds();
    assert!(world.take_guild_changes().is_empty());
}

fn event(title: &str, starts_at: u64, is_public: bool) -> EventPlan {
    EventPlan {
        title: title.into(),
        text: " Bring\nrunes ".into(),
        starts_at,
        is_public,
    }
}

#[test]
fn guilds_announce_change_and_cancel_events() {
    let mut world = world(0);
    load(
        &mut world,
        vec![record(1, "Knights", 0), record(2, "Mages", 0)],
    );
    let (vice, one) = (member(&mut world, 102), member(&mut world, 106));
    let other = member(&mut world, 201);
    let hunt = GuildDeed::Announce(event(" Hunt ", NOW + DAY, false));
    let no = Err(GuildProblem::NotAllowed);
    assert_eq!(world.do_guild_deed(one, hunt.clone()), no);
    for at in [0, NOW, NOW + 180 * DAY + 1, u64::MAX] {
        let wrong = GuildDeed::Announce(event("Hunt", at, false));
        let why = Err(GuildProblem::EventTime);
        assert_eq!(world.do_guild_deed(vice, wrong), why);
    }
    for title in ["", "  ", "a\nb", &"x".repeat(51)] {
        let wrong = GuildDeed::Announce(event(title, NOW + 1, false));
        let why = Err(GuildProblem::EventTitle);
        assert_eq!(world.do_guild_deed(vice, wrong), why);
    }
    assert!(world.take_guild_changes().is_empty());
    world.do_guild_deed(vice, hunt).unwrap();
    let party = GuildDeed::Announce(event("Party", NOW + 60, true));
    world.do_guild_deed(other, party).unwrap();
    let known = &world.guild(1).unwrap().events[0];
    assert_eq!((&*known.title, &*known.text), ("Hunt", "Bring\nrunes"));
    assert_eq!((&*known.by, known.starts_at), ("Knights 2", NOW + DAY));
    let number = known.id;
    // Only what is for everyone is told to everyone.
    let names = |world: &World| {
        let all = world.public_events().into_iter();
        all.map(|(guild, event)| format!("{} {}", guild.id, event.title))
            .collect::<Vec<_>>()
    };
    assert_eq!(names(&world), ["2 Party"]);
    world.take_guild_changes();

    let plan = event("Big hunt", NOW + 30, true);
    let changed = GuildDeed::ChangeEvent {
        event: number,
        plan: plan.clone(),
    };
    // Nobody touches an event of another guild.
    assert_eq!(world.do_guild_deed(other, changed.clone()), no);
    assert_eq!(
        world.do_guild_deed(other, GuildDeed::CancelEvent(number)),
        no
    );
    world.do_guild_deed(vice, changed.clone()).unwrap();
    assert_eq!(names(&world), ["1 Big hunt", "2 Party"]);
    let changes = world.take_guild_changes();
    assert_eq!(kinds(&changes), [GuildNewsKind::EventChanged]);
    world.do_guild_deed(vice, changed).unwrap();
    assert!(world.take_guild_changes().is_empty());
    assert_eq!(world.do_guild_deed(one, GuildDeed::CancelEvent(number)), no);
    let cancel = GuildDeed::CancelEvent(number);
    world.do_guild_deed(vice, cancel.clone()).unwrap();
    assert_eq!(world.do_guild_deed(vice, cancel), no);
    let changes = world.take_guild_changes();
    assert_eq!(
        changes[0],
        GuildChange::EventGone {
            guild: 1,
            event: number
        }
    );
    assert_eq!(kinds(&changes), [GuildNewsKind::EventCancelled]);

    for _ in 0..20 {
        let deed = GuildDeed::Announce(plan.clone());
        world.do_guild_deed(vice, deed).unwrap();
    }
    let deed = GuildDeed::Announce(plan.clone());
    let many = Err(GuildProblem::TooMany);
    assert_eq!(world.do_guild_deed(vice, deed.clone()), many);
    let mut off = rules();
    off.events = false;
    world.guild_rules = Some(off);
    let why = Err(GuildProblem::Disabled);
    assert_eq!(world.do_guild_deed(vice, deed), why);
    assert!(!world.has_guild_events());
}

fn pass(world: &mut World, now: u64) {
    while world.take_due(now) {}
}

#[test]
fn events_are_told_when_they_begin_and_then_forgotten() {
    let mut world = world(0);
    load(&mut world, vec![record(1, "Knights", 0)]);
    let vice = member(&mut world, 102);
    world.start_days();
    let deed = GuildDeed::Announce(event("Hunt", NOW + 60, false));
    let heard = |world: &mut World| {
        let events = world.take_events().into_iter();
        let begins = |event: &GameEvent| format!("{event:?}").contains("begins now: Hunt.");
        events.filter(begins).count()
    };
    world.do_guild_deed(vice, deed).unwrap();
    pass(&mut world, 50_000);
    assert_eq!(heard(&mut world), 0);
    pass(&mut world, 70_000);
    assert_eq!(heard(&mut world), 1);
    pass(&mut world, 200_000);
    assert_eq!(heard(&mut world), 0);
    assert_eq!(world.guild(1).unwrap().events.len(), 1);
    world.take_guild_changes();
    // Its text may change now, but not to when it did not begin.
    let number = world.guild(1).unwrap().events[0].id;
    let mut plan = event("Hunt", NOW + 60, false);
    plan.text = "Hurry".into();
    let deed = |plan: &EventPlan| GuildDeed::ChangeEvent {
        event: number,
        plan: plan.clone(),
    };
    world.do_guild_deed(vice, deed(&plan)).unwrap();
    plan.starts_at += 1;
    let why = Err(GuildProblem::EventTime);
    assert_eq!(world.do_guild_deed(vice, deed(&plan)), why);
    world.take_guild_changes();
    world.set_epoch(NOW + DAY + 60);
    pass(&mut world, 220_000);
    assert!(world.guild(1).unwrap().events.is_empty());
    let changes = world.take_guild_changes();
    assert!(changes.contains(&GuildChange::EventGone {
        guild: 1,
        event: number
    }));
}
