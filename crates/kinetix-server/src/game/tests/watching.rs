// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! The staff watches players.

use super::*;

/// Whether a client was told everything about a creature.
fn is_described(bytes: &[u8], number: u32) -> bool {
    let start = [&[0x61, 0][..], &0u32.to_le_bytes(), &number.to_le_bytes()].concat();
    bytes.windows(start.len()).any(|part| part == start)
}

fn is_login_of(bytes: &[u8], number: u32) -> bool {
    let start = [&[LOGIN][..], &number.to_le_bytes()].concat();
    bytes.windows(start.len()).any(|part| part == start)
}

/// Someone of the staff at one end of the meadow, and a player at the other.
async fn keeper_and_player(game: &mut Game, requests: &mut Requests) -> [Receiver<Vec<u8>>; 2] {
    let mut keeper = character(1, 1005);
    keeper.rank = 4;
    let keeper = enter((game, requests), 1, keeper).await;
    let other = enter((game, requests), 2, character(2, 1035)).await;
    [keeper, other]
}

fn watch(game: &mut Game, session: u64, whom: Option<u64>) {
    let id = player(game, session);
    let whom = whom.map(|whom| player(game, whom));
    let mut world = game.world.borrow_mut();
    match whom {
        Some(whom) => world.watch(id, whom).unwrap(),
        None => assert!(world.stop_watching(id)),
    }
    drop(world);
    game.scripts.settle(game.now());
    game.meet_watches();
    game.flush();
}

fn number_of(game: &Game, session: u64) -> u32 {
    let world = game.world.borrow();
    world.creature(player(game, session)).unwrap().number()
}

#[tokio::test]
async fn the_staff_sees_what_a_player_sees_and_comes_back() {
    let (mut game, mut requests) = game();
    let [mut keeper, mut other] = keeper_and_player(&mut game, &mut requests).await;
    let numbers = [number_of(&game, 1), number_of(&game, 2)];
    let id = player(&game, 1);
    let home = game.world.borrow().creature(id).unwrap().position();
    drain(&mut keeper);
    drain(&mut other);

    watch(&mut game, 1, Some(2));
    let told = drain(&mut keeper);
    assert!(is_login_of(&told, numbers[1]) && is_described(&told, numbers[1]));
    assert!(!is_described(&told, numbers[0]));
    assert!(has_text(&told, "You are watching Tester 2."));
    // The other one notices nothing.
    assert!(drain(&mut other).is_empty());

    // From here on both get the same, byte by byte.
    say(&mut game, 2, ClientMessage::Walk(Direction::North));
    let seen = drain(&mut other);
    assert_eq!(seen[0], MOVED);
    assert_eq!(drain(&mut keeper), seen);
    say(&mut game, 2, talk(Speech::Say, "hello there"));
    assert!(heard(&mut keeper, "hello there"));

    // What is private stays so, both ways.
    drain(&mut other);
    let to = |name: &str| Speech::Private(name.into());
    say(&mut game, 1, talk(to("Tester 2"), "psst"));
    assert!(heard(&mut other, "psst"));
    assert!(!heard(&mut keeper, "psst"));
    say(&mut game, 2, talk(to("Tester 1"), "yes?"));
    assert!(heard(&mut keeper, "yes?"));

    // The body does nothing, and the step the client drew is undone.
    say(&mut game, 1, ClientMessage::Walk(Direction::East));
    assert_eq!(drain(&mut keeper)[0], SNAP_BACK);
    say(&mut game, 1, talk(Speech::Say, "loud"));
    let told = drain(&mut keeper);
    assert!(has_text(&told, "before you speak") && !has_text(&told, "loud"));
    let turn = ClientMessage::Turn(Direction::West);
    say(&mut game, 1, turn);
    assert!(drain(&mut keeper).is_empty());

    watch(&mut game, 1, None);
    let told = drain(&mut keeper);
    assert!(is_login_of(&told, numbers[0]) && is_described(&told, numbers[0]));
    assert!(!is_described(&told, numbers[1]));
    let place = game.world.borrow().creature(id).unwrap().position();
    assert_eq!(place, home);
    drain(&mut other);
    say(&mut game, 2, ClientMessage::Turn(Direction::West));
    assert!(!drain(&mut other).is_empty());
    assert!(drain(&mut keeper).is_empty());
    say(&mut game, 1, ClientMessage::Walk(Direction::East));
    assert_eq!(first_byte(&mut keeper), Some(MOVED));
}

#[tokio::test]
async fn who_watches_comes_back_when_the_other_leaves() {
    let (mut game, mut requests) = game();
    let [mut keeper, mut other] = keeper_and_player(&mut game, &mut requests).await;
    let own = number_of(&game, 1);
    watch(&mut game, 1, Some(2));
    drain(&mut keeper);
    drain(&mut other);

    // A new login of the same player.
    let mut again = arrive(&mut game, 3, &character(2, 1035));
    let told = drain(&mut keeper);
    assert!(is_login_of(&told, own) && has_text(&told, "is gone"));
    drain(&mut again);

    watch(&mut game, 1, Some(3));
    drain(&mut keeper);
    say(&mut game, 3, ClientMessage::Quit);
    let told = drain(&mut keeper);
    assert!(is_login_of(&told, own) && has_text(&told, "is gone"));
    assert!(again.is_closed() || drain(&mut again).last() == Some(&0));
    assert!(!game.world.borrow().is_watching(player(&game, 1)));
}

#[tokio::test]
async fn who_watches_may_leave_and_nothing_is_left_behind() {
    let (mut game, mut requests) = game();
    let [mut keeper, mut other] = keeper_and_player(&mut game, &mut requests).await;
    let target = player(&game, 2);
    let guests = |game: &Game| game.clients.get().by_player[&target].guests.len();
    watch(&mut game, 1, Some(2));
    assert_eq!(guests(&game), 1);
    drain(&mut keeper);
    say(&mut game, 1, ClientMessage::Quit);
    assert_eq!(guests(&game), 0);
    assert_eq!(drain(&mut keeper).iter().rev().nth(1), Some(&SESSION_END));
    assert!(keeper.is_closed());

    // Nor when the connection just breaks.
    let mut character = character(1, 1005);
    character.rank = 4;
    let keeper = enter((&mut game, &mut requests), 3, character).await;
    watch(&mut game, 3, Some(2));
    drop(keeper);
    drain(&mut other);
    say(&mut game, 2, ClientMessage::Walk(Direction::North));
    assert_eq!(guests(&game), 0);
    assert_eq!(game.clients.get().by_player.len(), 1);
    assert_eq!(first_byte(&mut other), Some(MOVED));
}

#[tokio::test]
async fn nobody_watches_who_watches() {
    let (mut game, mut requests) = game();
    let [mut keeper, _other] = keeper_and_player(&mut game, &mut requests).await;
    let mut god = character(3, 1010);
    god.rank = 6;
    let mut god = enter((&mut game, &mut requests), 3, god).await;
    let own = number_of(&game, 3);
    watch(&mut game, 3, Some(1));
    drain(&mut god);
    watch(&mut game, 1, Some(2));
    assert!(is_login_of(&drain(&mut god), own));
    drain(&mut keeper);
    watch(&mut game, 3, Some(1));
    assert!(has_text(&drain(&mut god), "cannot be watched now"));
    assert!(!game.world.borrow().is_watching(player(&game, 3)));

    // From one to another without coming back first.
    watch(&mut game, 1, None);
    watch(&mut game, 3, Some(1));
    watch(&mut game, 3, Some(2));
    let numbers = [1, 2].map(|session| number_of(&game, session));
    let told = drain(&mut god);
    assert!(is_login_of(&told, numbers[0]) && is_login_of(&told, numbers[1]));
    let clients = game.clients.get();
    let guests = [1, 2].map(|it| clients.by_player[&player(&game, it)].guests.len());
    assert_eq!(guests, [0, 1]);
}

/// What a client costs with nobody watching, and with someone.
/// `cargo test --release -p kinetix-server watching_costs -- --ignored --nocapture`
#[tokio::test]
#[ignore = "a measurement"]
async fn watching_costs() {
    const TURNS: u32 = 200_000;
    let (mut game, mut requests) = game();
    let [mut keeper, mut other] = keeper_and_player(&mut game, &mut requests).await;
    println!("a client: {} bytes", size_of::<Session>());
    let ways = [Direction::North, Direction::West];
    let run = |game: &mut Game, keeper: &mut Receiver<Vec<u8>>, other: &mut Receiver<Vec<u8>>| {
        let start = Instant::now();
        for (_, way) in (0..TURNS).zip(ways.into_iter().cycle()) {
            say(game, 2, ClientMessage::Turn(way));
            drain(keeper);
            drain(other);
        }
        start.elapsed() / TURNS
    };
    for _ in 0..3 {
        let alone = run(&mut game, &mut keeper, &mut other);
        watch(&mut game, 1, Some(2));
        let watched = run(&mut game, &mut keeper, &mut other);
        watch(&mut game, 1, None);
        println!("a turn shown: {alone:?} alone, {watched:?} watched");
    }
}
