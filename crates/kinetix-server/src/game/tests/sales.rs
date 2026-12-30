// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The window about characters on sale.

use kinetix_core::{
    Outfit, Sale, SaleEnding, SaleFilter, SaleHighlight, SaleLead, SaleOrder, SaleSection,
    SaleTraits,
};
use kinetix_db::{
    Bid, BidAnswer, Contest, OpenSales, Past, Placed, SaleEvent, SaleNotice, SalePage, Shelf,
    Shown, Watched, Withdrawal,
};
use kinetix_protocol::{ExtendedRequest, SaleRequest};

use super::{
    super::{
        sale_news::Contests,
        sale_pages::{self as pages, Showcase},
        unix_time,
    },
    *,
};

const RULES: &str = "rules\nenabled\t1\nbids\t1\nreserve\t10\t51\nhighest-bid\t999999999\n\
                     payment-days\t7\nmost-watched\t100";

/// What was said to the window, message by message.
fn answers(inbox: &mut Receiver<Vec<u8>>) -> Vec<String> {
    let mut bytes = &received(inbox)[..];
    let mut found = Vec::new();
    while let Some(at) = bytes.windows(2).position(|part| part == [0x32, 234]) {
        let length = usize::from(u16::from_le_bytes([bytes[at + 2], bytes[at + 3]]));
        let text = &bytes[at + 4..at + 4 + length];
        found.push(text.iter().map(|&letter| char::from(letter)).collect());
        bytes = &bytes[at + 4 + length..];
    }
    found
}

fn say_sale(game: &mut Game, session: u64, request: SaleRequest) {
    let request = ExtendedRequest::Sale(Box::new(request));
    say(game, session, ClientMessage::Extended(request));
}

/// Asks once the last requests are forgotten.
fn ask(game: &mut Game, session: u64, request: SaleRequest) {
    let id = player(game, session);
    if let Some(session) = game.clients.get().by_player.get_mut(&id) {
        session.sale_window.allowance.rest();
    }
    say_sale(game, session, request);
}

fn hello(game: &mut Game, session: u64) {
    let hello = ClientMessage::Extended(ExtendedRequest::Hello);
    say(game, session, hello);
}

async fn hear(game: &mut Game) {
    let news = game.sales.next().await;
    game.hear_of_sales(news);
    game.flush();
}

/// The next question about sales.
fn asked(requests: &mut Requests) -> Option<Request> {
    std::iter::from_fn(|| requests.try_recv().ok()).find(|request| {
        matches!(
            request,
            Request::OpenSales { .. }
                | Request::SaleShelf { .. }
                | Request::SaleCharacter { .. }
                | Request::Bid { .. }
                | Request::Withdraw { .. }
                | Request::WatchedSales { .. }
                | Request::WatchSale { .. }
        )
    })
}

fn sale(auction: u32, name: &str, level: u32) -> (Sale, SaleTraits) {
    let sale = Sale {
        auction,
        name: name.into(),
        experience: kinetix_game::experience_for_level(level),
        vocation: 8,
        sex: 1,
        outfit: Outfit {
            look: 131,
            colors: [1, 2, 3, 4],
            addons: 3,
            ..Outfit::default()
        },
        state: 1,
        seller: 77,
        start_bid: 57,
        start_at: 10,
        end_at: unix_time() + 1000 - u64::from(auction),
        ..Sale::default()
    };
    (sale, SaleTraits::default())
}

fn open(all: Vec<(Sale, SaleTraits)>) -> OpenSales {
    OpenSales {
        leads: all.iter().map(|(it, _)| (it.auction, it.lead)).collect(),
        fresh: all,
    }
}

fn list(page: u32, filter: SaleFilter) -> SaleRequest {
    SaleRequest::List { page, filter }
}

fn all() -> SaleRequest {
    list(0, SaleFilter::default())
}

#[tokio::test]
async fn the_window_follows_what_the_owner_decides() {
    let (mut game, mut requests) = game();
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    received(&mut ana);
    // Another client would take the answer for something else.
    ask(&mut game, 1, all());
    assert!(answers(&mut ana).is_empty());
    // Without the file nothing is sold.
    hello(&mut game, 1);
    assert_eq!(answers(&mut ana), ["rules\nenabled\t0"]);
    ask(&mut game, 1, all());
    assert_eq!(answers(&mut ana), ["problem\tlist\tdisabled"]);

    sells(&mut game);
    let bid = SaleRequest::Bid {
        auction: 5,
        limit: 100,
    };
    let mut bia = enter((&mut game, &mut requests), 2, character(2, 1022)).await;
    hello(&mut game, 2);
    assert_eq!(answers(&mut bia), [RULES]);
    let set = |game: &Game, window, bids| {
        let mut world = game.world.borrow_mut();
        let rules = world.bazaar.as_mut().unwrap();
        (rules.window, rules.bids) = (window, bids);
    };
    // Whoever changed its client is still refused.
    set(&game, true, false);
    ask(&mut game, 2, bid.clone());
    assert_eq!(answers(&mut bia), ["problem\tbid\tdisabled"]);
    set(&game, false, true);
    for request in [bid, all(), SaleRequest::Stars, SaleRequest::Withdraw(5)] {
        let verb = request.verb();
        ask(&mut game, 2, request);
        assert_eq!(answers(&mut bia), [format!("problem\t{verb}\tdisabled")]);
    }
    assert!(asked(&mut requests).is_none());
}

#[tokio::test]
async fn the_list_is_read_once_for_everyone() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    let mut bia = enter((&mut game, &mut requests), 2, character(2, 1022)).await;
    for session in [1, 2] {
        hello(&mut game, session);
    }
    answers(&mut ana);
    answers(&mut bia);
    ask(&mut game, 1, all());
    ask(&mut game, 2, all());
    // One that waits asks nothing more.
    ask(&mut game, 1, SaleRequest::Stars);
    assert_eq!(answers(&mut ana), ["problem\tstars\tbusy"]);
    let Some(Request::OpenSales { known, reply, .. }) = asked(&mut requests) else {
        panic!("nothing was read");
    };
    assert!(known.is_empty());
    assert!(asked(&mut requests).is_none());
    let (mut one, traits) = sale(5, "Fox\tHunter", 100);
    one.seller = 1;
    one.lead = SaleLead {
        account: 2,
        price: 300,
    };
    one.payment_due_at = 9;
    one.highlights = vec![
        SaleHighlight::Item {
            type_id: 3031,
            tier: 2,
            amount: 7,
        },
        SaleHighlight::StoreItem {
            type_id: 100,
            amount: 1,
        },
        SaleHighlight::Text {
            category: 3,
            text: "300 dust".into(),
        },
    ];
    let end = one.end_at;
    reply.send(Ok(Some(open(vec![(one, traits)])))).unwrap();
    hear(&mut game).await;
    // Each one sees only what it has to do with it.
    for (inbox, role) in [(&mut ana, 1), (&mut bia, 2)] {
        let told = answers(inbox).remove(0);
        let (head, entry) = told.split_once('\n').unwrap();
        assert!(head.starts_with("list\t0\t1\t1\t"), "{head}");
        let wanted = format!(
            "auction\t5\tFox\\tHunter\t100\t8\t1\t131\t1\t2\t3\t4\t3\t1\t300\t1\t10\t{end}\t9\t{role}\t0\t0\n\
             item\t3031\t2\t7\nstore\t100\t1\ntext\t3\t300 dust"
        );
        assert_eq!(entry, wanted);
    }
    // It is good for a while.
    ask(&mut game, 2, all());
    assert!(asked(&mut requests).is_none());
    assert_eq!(answers(&mut bia).len(), 1);

    // A bid makes it old at once, and who bids hears what came of it.
    let bid = SaleRequest::Bid {
        auction: 5,
        limit: 900,
    };
    ask(&mut game, 2, bid);
    let Some(Request::Bid { bid, reply, .. }) = asked(&mut requests) else {
        panic!("nobody bid");
    };
    let wanted = Bid {
        account: 2,
        auction: 5,
        limit: 900,
    };
    assert_eq!(bid, wanted);
    let placed = Placed {
        leads: true,
        price: 301,
        reserved: 90,
        outbid: Some(1),
    };
    reply.send(Ok(BidAnswer::Placed(placed))).unwrap();
    hear(&mut game).await;
    assert_eq!(answers(&mut bia), ["placed\t5\t1\t301\t90"]);
    ask(&mut game, 1, all());
    let Some(Request::OpenSales { known, reply, .. }) = asked(&mut requests) else {
        panic!("it was not read again");
    };
    assert_eq!(known, [5]);
    // Who is over is forgotten.
    reply.send(Ok(Some(OpenSales::default()))).unwrap();
    hear(&mut game).await;
    assert!(answers(&mut ana)[0].starts_with("list\t0\t1\t0\t"));
}

fn contest(auction: u32, leader: u32, price: u32) -> Contest {
    let name = "Fox".into();
    Contest {
        auction,
        name,
        leader,
        price,
    }
}

#[test]
fn whoever_does_not_lead_any_more_is_found() {
    const NOBODY: [u32; 0] = [];
    let mut contests = Contests::default();
    let mut follow = |now: &[(u32, u32, u32)]| {
        let now = now
            .iter()
            .map(|&(auction, leader, price)| contest(auction, leader, price));
        let outbid = contests.follow(now.collect()).into_iter();
        outbid.map(|it| it.account).collect::<Vec<_>>()
    };
    // After a start nobody knows who led before.
    assert_eq!(follow(&[(5, 1, 57), (6, 0, 0)]), NOBODY);
    assert_eq!(
        follow(&[(5, 1, 80), (6, 2, 57)]),
        NOBODY,
        "a first bid, and another price"
    );
    assert_eq!(follow(&[(5, 3, 101), (6, 4, 60)]), [1, 2]);
    assert_eq!(follow(&[(5, 3, 101), (6, 4, 60)]), NOBODY, "said once");
    assert_eq!(
        follow(&[(5, 1, 80), (6, 4, 60)]),
        NOBODY,
        "read before the last bid"
    );
    assert_eq!(follow(&[(5, 1, 200)]), [3]);
    assert_eq!(follow(&[(6, 9, 99)]), NOBODY, "one that was over");
}

#[tokio::test]
async fn whoever_is_here_hears_of_its_sales() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    let mut other = character(2, 1022);
    other.account = 2;
    let mut bia = enter((&mut game, &mut requests), 2, other).await;
    hello(&mut game, 2);
    received(&mut ana);
    received(&mut bia);
    game.hear_who_leads(vec![contest(5, 1, 57)]);
    game.flush();
    assert!(received(&mut ana).is_empty());

    // A bid in the game is told at once.
    let bid = SaleRequest::Bid {
        auction: 5,
        limit: 900,
    };
    ask(&mut game, 2, bid);
    let Some(Request::Bid { reply, .. }) = asked(&mut requests) else {
        panic!("nobody bid");
    };
    let placed = Placed {
        leads: true,
        price: 301,
        reserved: 90,
        outbid: Some(1),
    };
    reply.send(Ok(BidAnswer::Placed(placed))).unwrap();
    hear(&mut game).await;
    let told = "You were outbid in the auction of Fox. The current bid is 301 Tibia Coins.";
    assert!(has_text(&received(&mut ana), told));
    assert!(!has_text(&received(&mut bia), "You were outbid"));

    // One of the website when the server looks, and only once.
    game.hear_who_leads(vec![contest(5, 9, 950)]);
    game.flush();
    assert!(has_text(&received(&mut bia), "is 950 Tibia Coins."));
    assert!(!has_text(&received(&mut ana), "You were outbid"));
    game.hear_who_leads(vec![contest(5, 9, 950)]);
    game.flush();
    assert!(!has_text(&received(&mut bia), "You were outbid"));

    let notice = |account, event| SaleNotice {
        account,
        name: "Fox".into(),
        event,
    };
    let (price, payout) = (950, 836);
    game.tell_of_sales(&[
        notice(1, SaleEvent::Sold { price, payout }),
        notice(2, SaleEvent::MustPay { price, days: 7 }),
        notice(3, SaleEvent::Unsold),
    ]);
    game.flush();
    let ana = received(&mut ana);
    let told = "Fox was sold for 950 Tibia Coins. You received 836 of them.";
    assert!(has_text(&ana, told));
    assert!(!has_text(&ana, "Nobody bid"));
    assert!(has_text(&received(&mut bia), "within 7 days."));
}

#[tokio::test]
async fn trouble_with_the_database_is_told() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    for answer in [Some(Ok(None)), None] {
        ask(&mut game, 1, all());
        let Some(Request::OpenSales { reply, .. }) = asked(&mut requests) else {
            panic!("nothing was read");
        };
        let key = if answer.is_some() {
            "unavailable"
        } else {
            "later"
        };
        // Without an answer, as if the database was gone.
        match answer {
            Some(answer) => reply.send(answer).unwrap(),
            None => drop(reply),
        }
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [format!("problem\tlist\t{key}")]);
    }
    // Who left meanwhile is not waited for.
    ask(&mut game, 1, all());
    let Some(Request::OpenSales { reply, .. }) = asked(&mut requests) else {
        panic!("nothing was read");
    };
    let id = player(&game, 1);
    game.remove(id);
    reply.send(Ok(Some(open(vec![sale(5, "Ana", 8)])))).unwrap();
    hear(&mut game).await;
}

#[tokio::test]
async fn every_answer_of_the_database_reaches_the_window() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    let bid = SaleRequest::Bid {
        auction: 5,
        limit: 9,
    };
    for (answer, told) in [
        (BidAnswer::Unknown, "unknown\t0"),
        (BidAnswer::Closed, "closed\t0"),
        (BidAnswer::Own, "own\t0"),
        (BidAnswer::Frozen, "frozen\t0"),
        (BidAnswer::TooLow { lowest: 57 }, "too-low\t57"),
        (BidAnswer::TooHigh, "too-high\t999999999"),
        (BidAnswer::TooFewCoins { needed: 51 }, "too-few-coins\t51"),
    ] {
        ask(&mut game, 1, bid.clone());
        let Some(Request::Bid { reply, .. }) = asked(&mut requests) else {
            panic!("nobody bid");
        };
        reply.send(Ok(answer)).unwrap();
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [format!("problem\tbid\t{told}")]);
    }
    for (answer, told) in [
        (Withdrawal::Done { returned: 50 }, "withdrawn\t5\t50"),
        (Withdrawal::Unknown, "problem\twithdraw\tunknown\t0"),
        (Withdrawal::TooLate, "problem\twithdraw\ttoo-late\t0"),
        (Withdrawal::Frozen, "problem\twithdraw\tfrozen\t0"),
    ] {
        ask(&mut game, 1, SaleRequest::Withdraw(5));
        let Some(Request::Withdraw { reply, .. }) = asked(&mut requests) else {
            panic!("nothing was given up");
        };
        reply.send(Ok(answer)).unwrap();
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [told]);
    }
    for (answer, told) in [
        (Watched::Done, "star\t5\t1"),
        (Watched::Unknown, "problem\twatch\tunknown\t0"),
        (Watched::TooMany, "problem\twatch\ttoo-many\t100"),
        (Watched::Unavailable, "problem\twatch\tunavailable\t0"),
    ] {
        let watch = SaleRequest::Watch {
            auction: 5,
            watches: true,
        };
        ask(&mut game, 1, watch);
        let Some(Request::WatchSale { sale, reply, .. }) = asked(&mut requests) else {
            panic!("nothing is watched");
        };
        assert_eq!(sale, (1, 5));
        reply.send(Ok(answer)).unwrap();
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [told]);
    }
    for (found, told) in [
        (Some(vec![5, 9]), "stars\t5\t9"),
        (Some(Vec::new()), "stars"),
        (None, "problem\tstars\tunavailable"),
    ] {
        ask(&mut game, 1, SaleRequest::Stars);
        let Some(Request::WatchedSales { reply, .. }) = asked(&mut requests) else {
            panic!("nobody asked");
        };
        reply.send(Ok(found)).unwrap();
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [told]);
    }
}

#[tokio::test]
async fn each_shelf_asks_for_its_own() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    let mut shown = Shown {
        sale: sale(5, "Fox", 8).0,
        limit: 900,
        kept: 0,
    };
    shown.sale.payment_due_at = 9;
    let filter = SaleFilter {
        level: [0, 8],
        ..SaleFilter::default()
    };
    for (request, wanted, page) in [
        (
            SaleRequest::History {
                page: 2,
                ending: Some(SaleEnding::Sold),
                filter: filter.clone(),
            },
            Shelf::History(Box::new(Past {
                ending: Some(SaleEnding::Sold),
                // Level 9 is the first one too high.
                experience: [0, 6400],
                filter,
            })),
            2,
        ),
        (SaleRequest::Mine(0), Shelf::Mine, 0),
        (SaleRequest::Bids(7), Shelf::Bids, 7),
        (SaleRequest::Watched(0), Shelf::Watched, 0),
        (SaleRequest::Auction(5), Shelf::One(5), 0),
    ] {
        let verb = request.verb();
        ask(&mut game, 1, request);
        let Some(Request::SaleShelf {
            of,
            page: size,
            reply,
            ..
        }) = asked(&mut requests)
        else {
            panic!("nothing was read");
        };
        assert_eq!((of, size), ((1, wanted), (page, 25)));
        let found: SalePage = (vec![shown.clone()], 60);
        reply.send(Ok(Some(found))).unwrap();
        hear(&mut game).await;
        let told = answers(&mut ana).remove(0);
        let head = format!("{verb}\t{}\t3\t60\t", page.min(2));
        assert!(told.starts_with(&head), "{told}");
        // Outbid, and so it does not hear who has to pay.
        assert!(told.ends_with("\t0\t3\t900\t0"), "{told}");
    }
    ask(&mut game, 1, SaleRequest::Auction(6));
    let Some(Request::SaleShelf { reply, .. }) = asked(&mut requests) else {
        panic!("nothing was read");
    };
    reply.send(Ok(Some((Vec::new(), 0)))).unwrap();
    hear(&mut game).await;
    assert_eq!(answers(&mut ana), ["problem\tauction\tunknown"]);
}

#[tokio::test]
async fn a_flood_of_requests_is_stopped() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    let mut told = Vec::new();
    for _ in 0..200 {
        say_sale(&mut game, 1, SaleRequest::Stars);
        told.extend(answers(&mut ana));
    }
    assert_eq!(told.len(), 199);
    assert!(told.iter().all(|it| it == "problem\tstars\tbusy"));
    assert!(asked(&mut requests).is_some());
    assert!(asked(&mut requests).is_none());
}

fn found(showcase: &Showcase, page: u32, filter: &SaleFilter) -> Vec<u32> {
    let answer = pages::list(showcase, 1, (page, filter), unix_time());
    let text = format!("{answer:?}")
        .replace("\\t", "\t")
        .replace("\\n", "\n");
    let lines = text.lines().filter(|line| line.starts_with("auction\t"));
    let numbers = lines.map(|line| line.split('\t').nth(1).unwrap().parse().unwrap());
    numbers.collect()
}

#[test]
fn sales_are_filtered_and_put_in_order() {
    let mut ana = sale(1, "Ana", 50);
    ana.0.vocation = 5;
    ana.0.lead = SaleLead {
        account: 9,
        price: 400,
    };
    ana.0.start_at = 30;
    ana.1.skills = [80, 10, 10, 10, 10, 10, 20, 10];
    ana.1.items = [10, 20].into();
    let mut bia = sale(2, "bia", 200);
    bia.0.start_at = 20;
    bia.1.skills = [9, 10, 10, 110, 10, 10, 100, 10];
    bia.1.charm_points = 900;
    bia.1.items = [20, 30].into();
    let mut caio = sale(3, "Caio Ana", 100);
    caio.0.vocation = 10;
    caio.0.start_bid = 1000;
    caio.1.boss_points = 40;
    // This one ended since it was read.
    let mut late = sale(4, "Ana Late", 100);
    late.0.end_at = unix_time() - 1;
    let mut types = ItemTypes::default();
    for (id, name) in [(10, "Magic Sword"), (20, "golden legs"), (30, "sword")] {
        types.insert(id, ItemType::default());
        types.rename(id, name, "");
    }
    let mut showcase = Showcase::default();
    showcase.update(open(vec![ana, bia, caio, late]), &types);

    let any = SaleFilter::default;
    let search = |by_item, text: &str| SaleFilter {
        by_item,
        search: text.into(),
        ..any()
    };
    let order = |order, is_descending| SaleFilter {
        order,
        is_descending,
        ..any()
    };
    for (filter, wanted) in [
        (any(), &[3, 2, 1][..]),
        (order(SaleOrder::End, true), &[1, 2, 3]),
        (order(SaleOrder::Start, false), &[3, 2, 1]),
        (order(SaleOrder::Price, false), &[2, 1, 3]),
        (order(SaleOrder::Level, true), &[2, 3, 1]),
        (order(SaleOrder::Name, false), &[1, 2, 3]),
        (search(false, " ANA "), &[3, 1]),
        (search(false, "nobody"), &[]),
        (search(true, "SWORD"), &[2, 1]),
        (search(true, "golden"), &[2, 1]),
        (search(true, "magic"), &[1]),
        (search(true, "ana"), &[]),
    ] {
        assert_eq!(found(&showcase, 0, &filter), wanted, "{filter:?}");
    }
    let wants = |change: &dyn Fn(&mut SaleFilter)| {
        let mut filter = any();
        change(&mut filter);
        found(&showcase, 0, &filter)
    };
    assert_eq!(wants(&|it| it.vocation = Some(1)), [1]);
    assert_eq!(wants(&|it| it.vocation = Some(9)), [3]);
    assert_eq!(wants(&|it| it.vocation = Some(0)), [0; 0]);
    assert_eq!(wants(&|it| it.level = [100, 0]), [3, 2]);
    assert_eq!(wants(&|it| it.level = [0, 100]), [3, 1]);
    assert_eq!(wants(&|it| it.level = [200, 100]), [0; 0]);
    assert_eq!(wants(&|it| it.price = [400, 1000]), [3, 1]);
    assert_eq!(wants(&|it| it.skill = Some((3, [110, 110]))), [2]);
    assert_eq!(wants(&|it| it.magic = [80, 0]), [1]);
    assert_eq!(wants(&|it| it.charm_points = [900, 0]), [2]);
    assert_eq!(wants(&|it| it.boss_points = [1, 0]), [3]);

    // Pages, of which the last one stands for all beyond.
    let many = (1..=60).map(|it| sale(it, "Fox", 8)).collect();
    let mut showcase = Showcase::default();
    showcase.update(open(many), &types);
    assert_eq!(found(&showcase, 0, &any())[..2], [60, 59]);
    assert_eq!(found(&showcase, 1, &any()).len(), 25);
    for page in [2, 3, u32::MAX] {
        assert_eq!(found(&showcase, page, &any()).len(), 10);
    }
}

fn details(section: SaleSection, page: u32, search: &str) -> SaleRequest {
    SaleRequest::Details {
        auction: 5,
        section,
        page,
        search: search.into(),
    }
}

#[tokio::test]
async fn details_are_read_once_and_told_in_pages() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);

    ask(&mut game, 1, details(SaleSection::Items, 0, ""));
    let Some(Request::SaleCharacter { auction: 5, reply }) = asked(&mut requests) else {
        panic!("nothing was read");
    };
    reply.send(Ok(Some(character(9, 1020)))).unwrap();
    hear(&mut game).await;
    let told = answers(&mut ana);
    assert!(told[0].starts_with("details\t5\titems\t0\t1\t"), "{told:?}");
    assert!(told[0].contains(&format!("\nitem\t{COIN}\t0\t50")));
    assert!(!told[0].contains("Tester"), "{told:?}");
    // Nobody arrived.
    assert_eq!(game.world.borrow().player_of(9), None);

    // The rest needs no database, whichever section it is.
    for section in SaleSection::ALL {
        ask(&mut game, 1, details(section, 0, ""));
        let start = format!("details\t5\t{}\t0\t1\t", section.word());
        let told = answers(&mut ana);
        assert!(told[0].starts_with(&start), "{told:?}");
    }
    // A page beyond is the last one, and nothing may be found.
    ask(
        &mut game,
        1,
        details(SaleSection::Blessings, 77, " PHOENIX "),
    );
    let told = answers(&mut ana);
    assert!(told[0].starts_with("details\t5\tblessings\t0\t1\t1\t"));
    assert!(told[0].ends_with("\nblessing\t0\tThe Spark of the Phoenix"));
    ask(&mut game, 1, details(SaleSection::Blessings, 0, "dragon"));
    assert!(answers(&mut ana)[0].starts_with("details\t5\tblessings\t0\t1\t0\t"));
    assert!(asked(&mut requests).is_none());
}

#[tokio::test]
async fn details_of_who_is_not_on_sale_are_refused() {
    let (mut game, mut requests) = game();
    sells(&mut game);
    let mut ana = enter((&mut game, &mut requests), 1, character(1, 1020)).await;
    hello(&mut game, 1);
    answers(&mut ana);
    // There is no such auction, and one of who plays after all.
    for (found, key) in [
        (Ok(None), "closed"),
        (Ok(Some(character(1, 1020))), "closed"),
    ] {
        ask(&mut game, 1, details(SaleSection::General, 0, ""));
        let Some(Request::SaleCharacter { reply, .. }) = asked(&mut requests) else {
            panic!("nothing was read");
        };
        reply.send(found).unwrap();
        hear(&mut game).await;
        assert_eq!(answers(&mut ana), [format!("problem\tdetails\t{key}")]);
    }
}

#[tokio::test]
async fn few_details_are_remembered() {
    let (mut game, _requests) = game();
    let dossier = std::rc::Rc::new(kinetix_game::Dossier::default());
    for auction in 0..30 {
        game.sales.remember(auction, 0, &dossier);
        // One that is looked at all the time stays.
        assert!(game.sales.dossier(0, 1).is_some());
    }
    assert!(game.sales.dossier(1, 1).is_none());
    assert!(game.sales.dossier(29, 1).is_some());
    assert!(game.sales.dossier(29, 3_600_000).is_none());
}
