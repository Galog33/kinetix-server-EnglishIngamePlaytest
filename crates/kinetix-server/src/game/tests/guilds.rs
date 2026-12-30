// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window in which guilds are run.

use kinetix_core::{
    EventPlan, GoalKind, GuildDeed, GuildNews, GuildNewsKind, PastWar, RankGoal, WarEnd,
};
use kinetix_data::guilds::GuildRules;
use kinetix_protocol::{ExtendedRequest, GuildRequest, MemberOrder};

use super::*;

const NUMBER: [u8; 2] = [0x32, 233];

/// What was said to the window, message by message.
fn answers(inbox: &mut Receiver<Vec<u8>>) -> Vec<String> {
    let mut bytes = &received(inbox)[..];
    let mut found = Vec::new();
    while let Some(at) = bytes.windows(2).position(|part| part == NUMBER) {
        let length = usize::from(u16::from_le_bytes([bytes[at + 2], bytes[at + 3]]));
        let text = &bytes[at + 4..at + 4 + length];
        found.push(text.iter().map(|&letter| char::from(letter)).collect());
        bytes = &bytes[at + 4 + length..];
    }
    found
}

/// Asks once the last requests are forgotten.
fn ask(game: &mut Game, session: u64, request: GuildRequest) {
    let id = player(game, session);
    if let Some(session) = game.clients.get().by_player.get_mut(&id) {
        session.guild_window.allowance.rest();
    }
    say_guild(game, session, request);
    game.tell_of_guilds();
    game.flush();
}

fn say_guild(game: &mut Game, session: u64, request: GuildRequest) {
    let request = ExtendedRequest::Guild(Box::new(request));
    say(game, session, ClientMessage::Extended(request));
}

fn hello(game: &mut Game, session: u64) {
    say(
        game,
        session,
        ClientMessage::Extended(ExtendedRequest::Hello),
    );
}

fn open_world(game: &Game) {
    let text = include_str!("../../../../../data/systems/guilds/guilds.toml");
    let rules = text.replace("premium = true", "premium = false");
    game.world.borrow_mut().guild_rules = Some(GuildRules::read(&rules).unwrap());
}

fn line<'a>(answer: &'a str, name: &str) -> &'a str {
    let mut lines = answer.lines().skip(1);
    lines
        .find(|line| line.split('\t').next() == Some(name))
        .unwrap_or_else(|| panic!("no {name} in {answer}"))
}

#[tokio::test]
async fn a_guild_is_founded_joined_and_ended_in_the_window() {
    let (mut game, mut requests) = game();
    open_world(&game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    let mut bia = enter((&mut game, &mut requests), 2, character(2, 1022)).await;
    received(&mut ana);
    // Another client would take the answers for something else.
    ask(&mut game, 1, GuildRequest::Own);
    assert!(answers(&mut ana).is_empty());
    hello(&mut game, 1);
    let told = answers(&mut ana);
    assert!(told[0].starts_with("rules\nenabled\t1\n") && told[0].contains("\ncost\t0\n"));
    assert_eq!(told[1..], ["notice\t0\t0\t0"]);
    hello(&mut game, 2);
    answers(&mut bia);

    let found = GuildRequest::Deed(GuildDeed::Found {
        name: "Red Rose".into(),
        motto: "Hail".into(),
        description: "We hunt".into(),
        emblem: 0,
    });
    ask(&mut game, 1, found.clone());
    assert_eq!(answers(&mut ana), ["done\tfound"]);
    ask(&mut game, 1, found);
    assert_eq!(answers(&mut ana), ["problem\tfound\thas-guild"]);
    ask(&mut game, 1, GuildRequest::Open);
    let own = answers(&mut ana).remove(0);
    assert!(own.starts_with("own\nnow\t"));
    assert_eq!(line(&own, "me"), "me\t1\tTester 1\t0\t8\t0");
    let founded = game.world.borrow().guild(1).unwrap().founded_at;
    let ends = founded + 3 * 86_400;
    let guild = format!("guild\t1\tRed Rose\t0\t{founded}\t0\t{ends}\t1\t1\t1");
    assert_eq!(line(&own, "guild"), guild);
    assert_eq!(line(&own, "leader"), "leader\tTester 1");
    assert_eq!(line(&own, "motto"), "motto\tHail");
    let seat = format!("seat\t1\t3\t\t{founded}\t0");
    assert_eq!(line(&own, "seat"), seat);
    assert_eq!(own.matches("\nrank\t").count(), 3);

    // Who is invited hears of it without the window.
    ask(&mut game, 1, GuildRequest::Invite("tester 2".into()));
    assert_eq!(answers(&mut ana), ["done\tinvite", "changed\t1\t1"]);
    assert_eq!(answers(&mut bia), ["notice\t1\t0\t0"]);
    ask(&mut game, 2, GuildRequest::Own);
    let own = answers(&mut bia).remove(0);
    assert!(line(&own, "invitation").starts_with("invitation\t1\tRed Rose\t0\t"));
    ask(&mut game, 2, GuildRequest::Deed(GuildDeed::Join(1)));
    assert_eq!(answers(&mut bia), ["done\tjoin", "notice\t0\t0\t0"]);
    let members = |order, search: &str| GuildRequest::Members {
        guild: 1,
        page: 9,
        order,
        search: search.into(),
    };
    answers(&mut ana);
    ask(&mut game, 1, members(MemberOrder::Rank, ""));
    let list = answers(&mut ana).remove(0);
    let lines: Vec<_> = list.lines().collect();
    assert_eq!((lines[0], lines.len()), ("members\t1\t0\t1\t2", 3));
    assert!(lines[1].starts_with("1\tTester 1\t0\t8\t1\t1\t3\tLeader\t\t"));
    ask(&mut game, 1, members(MemberOrder::Name, "ER 2"));
    let list = answers(&mut ana).remove(0);
    assert!(list.starts_with("members\t1\t0\t1\t1\n2\tTester 2\t"));

    // A member decides nothing.
    let disband = |name: &str| GuildRequest::Deed(GuildDeed::Disband(name.into()));
    ask(&mut game, 2, disband("Red Rose"));
    assert_eq!(answers(&mut bia), ["problem\tdisband\tnot-allowed"]);
    ask(&mut game, 1, GuildRequest::Close);
    ask(&mut game, 1, disband("Red Rose"));
    assert_eq!(answers(&mut ana), ["done\tdisband"]);
    ask(&mut game, 2, GuildRequest::Page(1));
    assert_eq!(answers(&mut bia), ["problem\tpage\tgone"]);
}

#[tokio::test]
async fn who_is_away_is_invited_too() {
    let (mut game, mut requests) = game();
    open_world(&game);
    found_knights(&game);
    let mut leader = enter((&mut game, &mut requests), 1, character(1, 1005)).await;
    hello(&mut game, 1);
    answers(&mut leader);
    let invite = || GuildRequest::Invite(" Tester 9 ".into());
    for (found, answer) in [
        (None, "problem\tinvite\tnobody-named"),
        (Some(9), "done\tinvite"),
        (Some(9), "problem\tinvite\talready-invited"),
        (Some(2), "problem\tinvite\tother-has-guild"),
    ] {
        ask(&mut game, 1, invite());
        assert!(answers(&mut leader).is_empty());
        let reply = loop {
            if let Request::Find { reply, .. } = requests.recv().await.unwrap() {
                break reply;
            }
        };
        let tenant = found.map(|id| Tenant {
            character: id,
            account: id,
            name: format!("Tester {id}").into(),
        });
        reply.send(Ok(tenant.map(known))).unwrap();
        let answer_of = game.seeks.join_next().await.unwrap();
        game.finish_find(answer_of);
        game.flush();
        assert_eq!(answers(&mut leader), [answer]);
    }
    ask(&mut game, 1, GuildRequest::Invitations(0));
    let list = answers(&mut leader).remove(0);
    assert!(list.starts_with("invitations\t0\t1\t1\n9\tTester 9\t4\t8\t0\t"));
    // Not more searches than the database should make for one player.
    for _ in 0..3 {
        ask(&mut game, 1, invite());
    }
    assert!(answers(&mut leader).is_empty());
    ask(&mut game, 1, invite());
    assert_eq!(answers(&mut leader), ["problem\tinvite\tbusy"]);
}

#[tokio::test]
async fn a_guild_reads_what_the_database_remembers() {
    let (mut game, mut requests) = game();
    open_world(&game);
    found_knights(&game);
    let mut leader = enter((&mut game, &mut requests), 1, character(1, 1005)).await;
    let mut other = enter((&mut game, &mut requests), 3, character(3, 1035)).await;
    for (session, inbox) in [(1, &mut leader), (3, &mut other)] {
        hello(&mut game, session);
        answers(inbox);
    }
    while requests.try_recv().is_ok() {}
    game.world.borrow_mut().set_motto(5, "New");
    ask(&mut game, 1, GuildRequest::News(1));
    // One at a time.
    ask(&mut game, 1, GuildRequest::News(1));
    assert_eq!(answers(&mut leader), ["problem\tnews\tbusy"]);
    // What happened before is there when it reads.
    let Ok(Request::Save(save)) = requests.try_recv() else {
        panic!("a save is expected");
    };
    assert_eq!(save.guilds.len(), 1);
    let Ok(Request::GuildNews { guild, page, reply }) = requests.try_recv() else {
        panic!("a question is expected");
    };
    assert_eq!((guild, page), (5, (1, 50)));
    let news = GuildNews {
        at: 70,
        kind: GuildNewsKind::Joined,
        who: "Ana".into(),
        whom: "Bia".into(),
        gold: 0,
        detail: "a\tb".into(),
    };
    reply.send(Ok((vec![news], 51))).unwrap();
    let read = game.memoirs.join_next().await.unwrap();
    game.finish_remembering(read);
    game.flush();
    assert_eq!(
        answers(&mut leader),
        ["news\t1\t2\t51\n70\t2\tAna\tBia\t0\ta\\tb"]
    );

    // Who is in no guild reads of the wars of all, but not their news.
    ask(&mut game, 3, GuildRequest::News(0));
    assert_eq!(answers(&mut other), ["problem\tnews\tgone"]);
    ask(&mut game, 3, GuildRequest::PastWars { guild: 5, page: 0 });
    let Ok(Request::PastWars { reply, .. }) = requests.try_recv() else {
        panic!("a question is expected");
    };
    let war = PastWar {
        id: 8,
        guilds: [6, 5],
        names: ["Mages".into(), "Knights".into()],
        kills: [1, 9],
        started_at: 10,
        ended_at: 20,
        how: WarEnd::Time,
        winner: Some(5),
        prize: 700,
    };
    reply.send(Ok((vec![war], 1))).unwrap();
    let read = game.memoirs.join_next().await.unwrap();
    game.finish_remembering(read);
    game.flush();
    let told = "past-wars\t5\t0\t1\t1\n8\t6\tMages\t9\t1\t10\t20\t2\t1\t700";
    assert_eq!(answers(&mut other), [told]);
}

#[tokio::test]
async fn a_client_does_not_ask_without_end() {
    let (mut game, mut requests) = game();
    open_world(&game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    let mut told = Vec::new();
    for _ in 0..40 {
        say_guild(&mut game, 1, GuildRequest::Own);
        game.flush();
        told.extend(answers(&mut ana));
    }
    assert_eq!(told.len(), 40);
    let refused = told.iter().filter(|it| *it == "problem\town\tbusy");
    assert!((20..=25).contains(&refused.count()));
}

#[tokio::test]
async fn a_server_without_guilds_says_so() {
    let (mut game, mut requests) = game();
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    assert_eq!(answers(&mut ana), ["rules\nenabled\t0"]);
    for request in [
        GuildRequest::Open,
        GuildRequest::News(0),
        GuildRequest::Deed(GuildDeed::Leave),
    ] {
        let verb = request.verb();
        ask(&mut game, 1, request);
        let told = format!("problem\t{verb}\tdisabled");
        assert_eq!(answers(&mut ana), [told]);
    }
}

#[tokio::test]
async fn events_and_goals_are_shown_to_whom_they_are_for() {
    let (mut game, mut requests) = game();
    open_world(&game);
    found_knights(&game);
    let mut leader = enter((&mut game, &mut requests), 1, character(1, 1005)).await;
    let mut other = enter((&mut game, &mut requests), 3, character(3, 1035)).await;
    for (session, inbox) in [(1, &mut leader), (3, &mut other)] {
        hello(&mut game, session);
        let rules = answers(inbox).remove(0);
        let end = "\npromotion\t1\nevents\t1\nmaximum-events\t20\nevent-days\t180";
        assert!(rules.ends_with(end), "{rules}");
    }
    let at = game.world.borrow().unix_time() + 600;
    let announce = |title: &str, is_public| {
        GuildRequest::Deed(GuildDeed::Announce(EventPlan {
            title: title.into(),
            text: "a\nb".into(),
            starts_at: at,
            is_public,
        }))
    };
    for (title, is_public) in [("Hunt", false), ("Party", true)] {
        ask(&mut game, 1, announce(title, is_public));
        assert_eq!(answers(&mut leader), ["done\tannounce"]);
    }
    ask(&mut game, 1, GuildRequest::Events(7));
    let hunt = format!("1\t5\tKnights\t0\t{at}\t0\tHunt\tTester 1\ta\\nb");
    let party = format!("2\t5\tKnights\t0\t{at}\t1\tParty\tTester 1\ta\\nb");
    let all = format!("events\t0\t1\t2\n{hunt}\n{party}");
    assert_eq!(answers(&mut leader), [all]);
    // Others only learn of those for everyone.
    ask(&mut game, 3, GuildRequest::Events(0));
    assert_eq!(answers(&mut other), ["problem\tevents\tgone"]);
    ask(&mut game, 3, GuildRequest::PublicEvents(0));
    let told = format!("public-events\t0\t1\t1\n{party}");
    assert_eq!(answers(&mut other), [told]);

    let rank = {
        let world = game.world.borrow();
        let mut ranks = world.guild(5).unwrap().ranks.iter();
        ranks.find(|rank| rank.level == 1).unwrap().clone()
    };
    let kind = GoalKind::Level;
    let goal = Some(RankGoal { kind, amount: 80 });
    let deed = GuildDeed::SetRankGoal {
        rank: rank.id,
        goal,
    };
    ask(&mut game, 1, GuildRequest::Deed(deed));
    assert_eq!(answers(&mut leader), ["done\trank-goal"]);
    ask(&mut game, 1, GuildRequest::Own);
    let own = answers(&mut leader).remove(0);
    let end = format!("\t{}\t2\t80", rank.name);
    assert!(own.lines().any(|line| line.ends_with(&end)), "{own}");

    let mut world = game.world.borrow_mut();
    if let Some(rules) = &mut world.guild_rules {
        rules.events = false;
    }
    drop(world);
    ask(&mut game, 3, GuildRequest::PublicEvents(0));
    let off = "problem\tpublic-events\tdisabled";
    assert_eq!(answers(&mut other), [off]);
}
