// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Characters on sale, on a real server, in databases created for the test
//! and removed at the end. How to run it is told in `storage.rs`.
#![allow(clippy::unwrap_used, clippy::panic)]

use std::{
    env,
    net::{IpAddr, Ipv4Addr},
    sync::Arc,
};

use kinetix_core::{SaleEnding, SaleFilter, SaleHighlight, SaleLead, SaleOrder};
use kinetix_db::{
    Bid, BidAnswer, Closed, Database, Highlight, Listed, Listing, LoadError, Opened, Pass, Past,
    Placed, SaleEvent, Shelf, Storage, StorageError, Watched, Withdrawal,
};
use sqlx::{AssertSqlSafe, MySqlPool, mysql::MySqlConnectOptions};
use tokio::task::JoinHandle;

const DAY: u64 = 86_400;
const START: u64 = 2_000_000_000;
const END: u64 = START + 2 * DAY;
const NOBODY: [u32; 0] = [];

/// Who hears of what became of a sale.
fn events(closed: &Closed) -> Vec<(u32, SaleEvent)> {
    let notices = closed.notices.iter();
    notices.map(|it| (it.account, it.event)).collect()
}

/// The tables of the website, as its migrations make them.
const AUCTIONS: &str = "
CREATE TABLE character_auctions (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, player_id INT NOT NULL,
  seller_account_id INT UNSIGNED NOT NULL, status TINYINT UNSIGNED NOT NULL DEFAULT 0, start_bid INT UNSIGNED NOT NULL,
  current_bid INT UNSIGNED NOT NULL DEFAULT 0, bid_limit INT UNSIGNED NOT NULL DEFAULT 0, bidder_account_id INT UNSIGNED NULL,
  fee INT UNSIGNED NOT NULL, commission_percent TINYINT UNSIGNED NOT NULL, created_at BIGINT UNSIGNED NOT NULL,
  start_at BIGINT UNSIGNED NOT NULL, end_at BIGINT UNSIGNED NOT NULL, payment_due_at BIGINT UNSIGNED NOT NULL DEFAULT 0,
  finished_at BIGINT UNSIGNED NOT NULL DEFAULT 0);
CREATE TABLE character_auction_highlights (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, auction_id INT UNSIGNED NOT NULL,
  kind TINYINT UNSIGNED NOT NULL, position TINYINT UNSIGNED NOT NULL, item_id SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  tier TINYINT UNSIGNED NOT NULL DEFAULT 0, amount INT UNSIGNED NOT NULL DEFAULT 0, highlight_id SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  category TINYINT UNSIGNED NOT NULL DEFAULT 0, text VARCHAR(255) NOT NULL DEFAULT '');
CREATE TABLE character_auction_bids (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, auction_id INT UNSIGNED NOT NULL,
  account_id INT UNSIGNED NOT NULL, bid_limit INT UNSIGNED NOT NULL, reserved INT UNSIGNED NOT NULL, created_at BIGINT UNSIGNED NOT NULL);
CREATE TABLE coins_transactions (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL,
  type TINYINT UNSIGNED NOT NULL, coin_type TINYINT UNSIGNED NOT NULL, amount INT UNSIGNED NOT NULL, description VARCHAR(3500) NOT NULL);
CREATE TABLE character_options (player_id INT UNSIGNED PRIMARY KEY, account_id INT UNSIGNED NOT NULL,
  hidden TINYINT(1) NOT NULL DEFAULT 0, main TINYINT(1) NOT NULL DEFAULT 0, hide_account TINYINT(1) NOT NULL DEFAULT 0);
CREATE TABLE account_freezes (id INT AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL, level VARCHAR(10) NOT NULL,
  lifted_at TIMESTAMP NULL);
";

struct Fixture {
    game: MySqlPool,
    website: MySqlPool,
}

struct Server {
    storage: Storage,
    task: JoinHandle<Result<(), StorageError>>,
}

impl Server {
    async fn close(self) {
        drop(self.storage);
        self.task.await.unwrap().unwrap();
    }
}

impl Fixture {
    async fn open(&self) -> Server {
        let pools = (self.game.clone(), self.website.clone());
        let database = Database::from_pools(1, pools.0, pools.1).await.unwrap();
        let Opened { storage, task, .. } = Storage::start(database).await.unwrap();
        Server { storage, task }
    }

    async fn run(&self, sql: &str) {
        let sql = AssertSqlSafe(sql.to_owned());
        sqlx::raw_sql(sql).execute(&self.website).await.unwrap();
    }

    async fn run_in_game(&self, sql: &'static str) {
        sqlx::raw_sql(sql).execute(&self.game).await.unwrap();
    }

    async fn count(&self, sql: &'static str) -> i64 {
        sqlx::query_scalar(sql).fetch_one(&self.game).await.unwrap()
    }

    /// Transferable and reserved coins of an account.
    async fn coins(&self, account: u32) -> (u32, u32) {
        sqlx::query_as("SELECT coins_transferable, coins_reserved FROM accounts WHERE id = ?")
            .bind(account)
            .fetch_one(&self.website)
            .await
            .unwrap()
    }

    /// The state of the latest auction.
    async fn state(&self) -> u8 {
        sqlx::query_scalar("SELECT status FROM character_auctions ORDER BY id DESC LIMIT 1")
            .fetch_one(&self.website)
            .await
            .unwrap()
    }

    /// What the store shows of an account must explain all that left it or
    /// came to it.
    async fn explained(&self, account: u32) -> i64 {
        let lines: i64 = sqlx::query_scalar(
            "SELECT CAST(COALESCE(SUM(coin_amount), 0) AS SIGNED) FROM store_history \
             WHERE account_id = ?",
        )
        .bind(account)
        .fetch_one(&self.website)
        .await
        .unwrap();
        let statement: i64 = sqlx::query_scalar(
            "SELECT CAST(COALESCE(SUM(IF(type = 1, 1, -1) * CAST(amount AS SIGNED)), 0) AS SIGNED) \
             FROM coins_transactions WHERE account_id = ?",
        )
        .bind(account)
        .fetch_one(&self.website)
        .await
        .unwrap();
        assert_eq!(lines, statement, "account {account}");
        lines
    }

    /// Bids as the website does.
    async fn bid(&self, account: u32, (limit, price, reserved): (u32, u32, u32)) {
        self.run(&format!(
            "SET @auction = (SELECT MAX(id) FROM character_auctions);
             INSERT INTO character_auction_bids (auction_id, account_id, bid_limit, reserved, created_at)
               VALUES (@auction, {account}, {limit}, {reserved}, 0);
             UPDATE accounts SET coins_transferable = coins_transferable - {reserved},
               coins_reserved = coins_reserved + {reserved} WHERE id = {account};
             INSERT INTO store_history (account_id, mode, description, coin_type, coin_amount, time)
               VALUES ({account}, 0, 'bid', 1, -{reserved}, 0);
             INSERT INTO coins_transactions (account_id, type, coin_type, amount, description)
               VALUES ({account}, 2, 3, {reserved}, 'bid');
             UPDATE character_auctions SET bidder_account_id = {account}, current_bid = {price}, bid_limit = {limit}
               WHERE id = @auction"
        ))
        .await;
    }

    /// Everything as at first, with 100 coins for the seller and as many as
    /// told for who buys.
    async fn begin(&self, coins: u32) {
        self.run(&format!(
            "DELETE FROM character_auctions; DELETE FROM character_auction_highlights;
             DELETE FROM character_auction_bids; DELETE FROM store_history; DELETE FROM coins_transactions;
             DELETE FROM character_options; UPDATE players SET account_id = 1, deletion = 0 WHERE id = 1;
             UPDATE accounts SET coins = 0, coins_reserved = 0, coins_transferable = IF(id = 1, 100, {coins})"
        ))
        .await;
        self.run_in_game("UPDATE characters SET account_id = 1 WHERE id = 1")
            .await;
    }
}

const HOME: IpAddr = IpAddr::V4(Ipv4Addr::LOCALHOST);

fn pass(character: u32, account: u32) -> Pass {
    Pass {
        character,
        account,
        name: String::new(),
        premium_until: 0,
        rank: 1,
        address: HOME,
    }
}

fn listing() -> Listing {
    Listing {
        account: 1,
        character: 1,
        fee: 50,
        commission_percent: 12,
        start_bid: 57,
        start_at: START,
        end_at: END,
        highlights: vec![
            Highlight::Item {
                type_id: 3366,
                tier: 2,
                amount: 1,
            },
            Highlight::Text {
                id: 0x0102,
                text: "300 dust".into(),
            },
        ],
    }
}

#[tokio::test]
#[ignore = "needs a real database"]
async fn characters_are_sold() {
    let options: MySqlConnectOptions = env::var("KINETIX_TEST_DATABASE").unwrap().parse().unwrap();
    let server = MySqlPool::connect_with(options.clone()).await.unwrap();
    let names =
        ["game", "website"].map(|kind| format!("kinetix_test_sale_{kind}_{}", std::process::id()));
    for name in &names {
        let sql = format!("CREATE DATABASE {name}");
        let done = sqlx::query(AssertSqlSafe(sql)).execute(&server).await;
        done.unwrap();
    }
    let [game, website] = &names;
    let fixture = Arc::new(Fixture {
        game: MySqlPool::connect_lazy_with(options.clone().database(game)),
        website: MySqlPool::connect_lazy_with(options.database(website)),
    });
    let given = Arc::clone(&fixture);
    let result = tokio::spawn(async move { scenarios(&given).await }).await;
    for name in &names {
        let sql = format!("DROP DATABASE {name}");
        let done = sqlx::query(AssertSqlSafe(sql)).execute(&server).await;
        done.unwrap();
    }
    result.unwrap();
}

async fn scenarios(fixture: &Fixture) {
    // The server makes the tables of accounts, and knows of no auctions yet.
    let server = fixture.open().await;
    fixture
        .run(
            "INSERT INTO accounts (id, name, password, email) VALUES (1, 'a', '', 'a'), (2, 'b', '', 'b'), (3, 'c', '', 'c');
             INSERT INTO players (id, name, account_id, conditions) VALUES (1, 'Ana', 1, ''), (2, 'Beto', 2, ''), (3, 'Eva', 1, '')",
        )
        .await;
    for (character, account) in [(1, 1), (2, 2), (3, 1)] {
        server.storage.load(pass(character, account)).await.unwrap();
    }
    assert!(!server.storage.sale_outlook(1, 1).await.unwrap().is_offered);
    assert_eq!(
        server.storage.list(listing()).await.unwrap(),
        Listed::Refused
    );
    assert_eq!(server.storage.close_sales(END).await.unwrap().sold, NOBODY);
    assert_eq!(
        server.storage.open_sales(Vec::new(), START).await.unwrap(),
        None
    );
    let shelf = server.storage.sale_shelf((1, Shelf::Mine), (0, 25), START);
    assert_eq!(shelf.await.unwrap(), None);
    assert_eq!(server.storage.sale_character(1).await.unwrap(), None);
    server.close().await;
    fixture.run(AUCTIONS).await;

    who_is_on_sale_stays_out(fixture).await;
    a_sale_moves_everything(fixture).await;
    a_sale_without_bids_costs_the_fee(fixture).await;
    who_cannot_pay_has_some_days(fixture).await;
    nobody_pays_for_who_is_gone(fixture).await;
    a_frozen_account_calls_the_sale_off(fixture).await;
    bids_and_sales_do_not_wait_for_each_other(fixture).await;
    only_the_latest_server_sells(fixture).await;
    bids_move_coins_as_the_website_does(fixture).await;
    what_may_not_be_bid_changes_nothing(fixture).await;
    bids_at_once_lose_no_coin(fixture).await;
    a_sale_is_given_up_before_the_first_bid(fixture).await;
    who_is_on_sale_is_shown(fixture).await;
    each_shelf_has_its_sales(fixture).await;
    past_sales_are_looked_through(fixture).await;
    a_star_is_kept(fixture).await;
}

async fn who_is_on_sale_stays_out(fixture: &Fixture) {
    fixture.begin(0).await;
    let server = fixture.open().await;
    let storage = &server.storage;
    let outlook = storage.sale_outlook(1, 1).await.unwrap();
    assert!(outlook.is_offered && !outlook.has_open_auction);
    assert_eq!(outlook.coins.transferable, 100);

    let dear = Listing {
        fee: 101,
        ..listing()
    };
    assert_eq!(storage.list(dear).await.unwrap(), Listed::TooFewCoins);
    let foreign = Listing {
        character: 2,
        ..listing()
    };
    assert_eq!(storage.list(foreign).await.unwrap(), Listed::Refused);
    fixture
        .run("INSERT INTO account_freezes (account_id, level) VALUES (1, 'economy')")
        .await;
    assert_eq!(storage.list(listing()).await.unwrap(), Listed::Frozen);
    fixture.run("DELETE FROM account_freezes").await;
    assert_eq!(fixture.coins(1).await, (100, 0), "nothing was taken");

    // Whoever asks to come in right after is already too late.
    let listed = storage.list(listing());
    let late = storage.load(pass(1, 1));
    assert_eq!(listed.await.unwrap(), Listed::Done);
    assert!(matches!(late.await, Err(LoadError::OnSale)));
    assert_eq!(fixture.coins(1).await, (50, 50));
    assert!(storage.sale_outlook(1, 3).await.unwrap().has_open_auction);
    let another = Listing {
        character: 3,
        ..listing()
    };
    assert_eq!(storage.list(another).await.unwrap(), Listed::AnotherOpen);
    storage.load(pass(3, 1)).await.unwrap();
    let kinds: Vec<(u8, u8, u16, u8, u16, u8, String)> = sqlx::query_as(
        "SELECT kind, position, item_id, tier, highlight_id, category, text \
         FROM character_auction_highlights ORDER BY position",
    )
    .fetch_all(&fixture.website)
    .await
    .unwrap();
    let expected = [
        (0, 0, 3366, 2, 0, 0, String::new()),
        (2, 1, 0, 0, 0x0102, 1, "300 dust".into()),
    ];
    assert_eq!(kinds, expected);
    // The website gave up on it.
    fixture
        .run("UPDATE character_auctions SET status = 4")
        .await;
    storage.load(pass(1, 1)).await.unwrap();
    server.close().await;
}

async fn a_sale_moves_everything(fixture: &Fixture) {
    fixture.begin(1000).await;
    fixture
        .run("INSERT INTO character_options (player_id, account_id, main, hidden) VALUES (1, 1, 1, 1)")
        .await;
    fixture
        .run_in_game(
            r#"INSERT INTO guilds (id, name) VALUES (1, 'Knights');
             INSERT INTO guild_ranks (id, guild_id, name, level) VALUES (1, 1, 'Member', 1);
             INSERT INTO guild_members (character_id, guild_id, rank_id) VALUES (1, 1, 1);
             INSERT INTO account_friends (account_id, character_id, name) VALUES (2, 1, 'Ana'), (3, 1, 'Ana');
             INSERT INTO world_data (name, value) VALUES ('wedding.1', '{"spouse": 2, "status": 1}'),
               ('wedding.2', '{"spouse": 1, "status": 1}'), ('wedding.3', '{"spouse": 9, "status": 1}');
             INSERT INTO items (id, character_id, kept_in, position, type_id, count, attributes) VALUES
               (900, 1, 100, 1, 29432, 1, '{"hireling.name": "Bob", "hireling.male": true, "other": 1}'),
               (901, 1, 100, 2, 29432, 1, '{"hireling.name": "Bia", "hireling.male": false}'),
               (902, 1, 100, 3, 3031, 5, NULL)"#,
        )
        .await;
    let server = fixture.open().await;
    let storage = &server.storage;
    assert_eq!(storage.list(listing()).await.unwrap(), Listed::Done);
    assert_eq!(
        storage.close_sales(START - 1).await.unwrap().accounts,
        NOBODY
    );
    assert_eq!(fixture.state().await, 0);
    storage.close_sales(START).await.unwrap();
    assert_eq!(fixture.state().await, 1);
    // The second one bids more, and something of the first stays aside.
    fixture.bid(3, (60, 57, 51)).await;
    fixture.bid(2, (600, 200, 60)).await;
    assert_eq!(storage.close_sales(END - 1).await.unwrap().sold, NOBODY);

    // Asked twice at once, it is paid once.
    let (one, other) = tokio::join!(storage.close_sales(END), storage.close_sales(END));
    let (one, other) = (one.unwrap(), other.unwrap());
    assert_eq!([&*one.sold, &*other.sold].concat(), [1]);
    // For 30 days others are warned of it.
    const DAY: u64 = 86_400;
    let lately = async |now| storage.close_sales(now).await.unwrap().lately;
    assert_eq!(lately(END + 1).await, ["Ana".into()]);
    assert!(lately(END + 30 * DAY).await.is_empty());
    assert_eq!(one.accounts.len() + other.accounts.len(), 3);
    let (price, payout) = (200, 176);
    assert_eq!(
        [events(&one), events(&other)].concat(),
        [
            (1, SaleEvent::Sold { price, payout }),
            (2, SaleEvent::Bought { price }),
        ]
    );
    // Whoever looked first saw the bids as they were.
    let seen = [&*one.contests, &*other.contests].concat();
    assert!(
        seen.iter()
            .any(|it| (it.leader, it.price, &*it.name) == (2, 200, "Ana"))
    );
    assert_eq!(fixture.state().await, 3);
    // 24 of 200 are the commission.
    assert_eq!(fixture.coins(1).await, (50 + 176, 0));
    assert_eq!(fixture.coins(2).await, (800, 0));
    assert_eq!(fixture.coins(3).await, (1000, 0));
    assert_eq!(fixture.explained(1).await, 126);
    assert_eq!(fixture.explained(2).await, -200);
    assert_eq!(fixture.explained(3).await, 0);

    // Until it comes in, everything already is of who bought it.
    let owned = "SELECT COUNT(*) FROM characters WHERE id = 1 AND account_id = 2";
    assert_eq!(fixture.count(owned).await, 1);
    for (table, left) in [
        ("SELECT COUNT(*) FROM guild_members", 0),
        (
            "SELECT COUNT(*) FROM account_friends WHERE account_id = 2",
            0,
        ),
        ("SELECT COUNT(*) FROM account_friends", 1),
        (
            "SELECT COUNT(*) FROM world_data WHERE name LIKE 'wedding.%'",
            1,
        ),
    ] {
        assert_eq!(fixture.count(table).await, left, "{table}");
    }
    let names: Vec<String> = sqlx::query_scalar(
        "SELECT CAST(attributes->>'$.\"hireling.name\"' AS CHAR) FROM items \
         WHERE character_id = 1 AND type_id = 29432 ORDER BY id",
    )
    .fetch_all(&fixture.game)
    .await
    .unwrap();
    assert_eq!(names, ["Bertram", "Cecily"]);
    let owner: (i64, i64) = sqlx::query_as(
        "SELECT CAST(account_id AS SIGNED), (SELECT COUNT(*) FROM character_options) \
         FROM players WHERE id = 1",
    )
    .fetch_one(&fixture.website)
    .await
    .unwrap();
    assert_eq!(owner, (2, 0));
    let ana = storage.load(pass(1, 2)).await.unwrap();
    assert_eq!((ana.account, ana.items.len()), (2, 3));
    server.close().await;
}

async fn a_sale_without_bids_costs_the_fee(fixture: &Fixture) {
    fixture.begin(0).await;
    let server = fixture.open().await;
    server.storage.list(listing()).await.unwrap();
    // Closed for so long that it begins and ends at once.
    let closed = server.storage.close_sales(END + 9 * DAY).await.unwrap();
    assert_eq!(events(&closed), [(1, SaleEvent::Unsold)]);
    let seen = closed.contests.iter().map(|it| (it.leader, it.price));
    assert_eq!(seen.collect::<Vec<_>>(), [(0, 0)]);
    assert_eq!((closed.sold.len(), closed.accounts), (0, vec![1]));
    assert_eq!(fixture.state().await, 3);
    assert_eq!(fixture.coins(1).await, (50, 0));
    assert_eq!(fixture.explained(1).await, -50);
    server.storage.load(pass(1, 1)).await.unwrap();
    server.close().await;
}

async fn who_cannot_pay_has_some_days(fixture: &Fixture) {
    for pays in [true, false] {
        fixture.begin(100).await;
        let server = fixture.open().await;
        let storage = &server.storage;
        storage.list(listing()).await.unwrap();
        storage.close_sales(START).await.unwrap();
        fixture.bid(2, (500, 300, 51)).await;
        let price = 300;
        let closed = storage.close_sales(END).await.unwrap();
        assert_eq!(
            events(&closed),
            [
                (1, SaleEvent::AwaitsPayment { price }),
                (2, SaleEvent::MustPay { price, days: 7 }),
            ]
        );
        assert_eq!(fixture.state().await, 2);
        assert_eq!(fixture.coins(2).await, (49, 51), "nothing left yet");
        assert_eq!(fixture.coins(1).await, (50, 50));
        assert!(matches!(
            storage.load(pass(1, 1)).await,
            Err(LoadError::OnSale)
        ));
        let closed = storage.close_sales(END + 7 * DAY - 1).await.unwrap();
        assert_eq!(events(&closed), [], "said once");
        assert_eq!(fixture.state().await, 2);
        if pays {
            fixture
                .run("UPDATE accounts SET coins_transferable = 249 WHERE id = 2")
                .await;
            let closed = storage.close_sales(END + 7 * DAY - 1).await.unwrap();
            assert_eq!(closed.sold, [1]);
            assert_eq!(fixture.coins(2).await, (0, 0));
            assert_eq!(fixture.coins(1).await, (50 + 264, 0));
        } else {
            let closed = storage.close_sales(END + 7 * DAY).await.unwrap();
            let told = [(1, SaleEvent::NotPaid), (2, SaleEvent::Forfeited)];
            assert_eq!(events(&closed), told);
            assert_eq!(fixture.state().await, 5);
            assert_eq!(fixture.coins(2).await, (49, 0), "the reserve is lost");
            assert_eq!(fixture.coins(1).await, (100, 0), "the fee is not");
            assert_eq!(fixture.explained(1).await, 0);
            assert_eq!(fixture.explained(2).await, -51);
            storage.load(pass(1, 1)).await.unwrap();
        }
        server.close().await;
    }
}

async fn nobody_pays_for_who_is_gone(fixture: &Fixture) {
    fixture.begin(1000).await;
    let server = fixture.open().await;
    let storage = &server.storage;
    storage.list(listing()).await.unwrap();
    storage.close_sales(START).await.unwrap();
    fixture.bid(2, (500, 300, 51)).await;
    // Somebody changed this by hand: what is not there cannot be given back.
    fixture
        .run("UPDATE accounts SET coins_reserved = 20 WHERE id = 1")
        .await;
    fixture
        .run("UPDATE players SET deletion = 1 WHERE id = 1")
        .await;
    assert_eq!(storage.close_sales(END).await.unwrap().sold, NOBODY);
    assert_eq!(fixture.state().await, 5);
    assert_eq!(fixture.coins(2).await, (1000, 0));
    assert_eq!(fixture.coins(1).await, (70, 0));
    server.close().await;
}

async fn a_frozen_account_calls_the_sale_off(fixture: &Fixture) {
    // Before it begins, while it runs, when it ends, and while it waits for
    // the coins of the winner.
    let moments = [
        (START - 1, 0),
        (START, 1),
        (END, 1),
        (END + 1, 2),
        (END + 7 * DAY, 2),
    ];
    for (now, state) in moments {
        for frozen in [1, 2] {
            if state == 0 && frozen == 2 {
                continue;
            }
            // Too few to pay.
            fixture.begin(100).await;
            let server = fixture.open().await;
            let storage = &server.storage;
            storage.list(listing()).await.unwrap();
            if state > 0 {
                storage.close_sales(START).await.unwrap();
                fixture.bid(3, (60, 57, 51)).await;
                fixture.bid(2, (500, 300, 51)).await;
            }
            if state == 2 {
                storage.close_sales(END).await.unwrap();
            }
            assert_eq!(fixture.state().await, state);
            // One that is over, and one of who only bid, change nothing.
            fixture
                .run(
                    "INSERT INTO account_freezes (account_id, level, lifted_at)
                       VALUES (1, 'full', NOW()), (2, 'full', NOW()), (3, 'full', NULL)",
                )
                .await;
            if state < 2 && now < END {
                assert_eq!(storage.close_sales(now).await.unwrap().accounts, NOBODY);
                assert_eq!(fixture.state().await, state);
            }
            fixture
                .run(&format!(
                    "INSERT INTO account_freezes (account_id, level) VALUES ({frozen}, 'economy')"
                ))
                .await;
            let closed = storage.close_sales(now).await.unwrap();
            assert_eq!(closed.sold, NOBODY);
            // Before it began nobody had bid.
            let hear = 1..=if state > 0 { 2 } else { 1 };
            let told: Vec<_> = hear.map(|it| (it, SaleEvent::CalledOff)).collect();
            assert_eq!(events(&closed), told);
            assert_eq!(fixture.state().await, 5, "account {frozen} at {now}");
            assert_eq!(fixture.coins(1).await, (100, 0));
            for account in [2, 3] {
                assert_eq!(fixture.coins(account).await, (100, 0));
            }
            for account in [1, 2, 3] {
                assert_eq!(fixture.explained(account).await, 0);
            }
            assert_eq!(storage.close_sales(now).await.unwrap().accounts, NOBODY);
            storage.load(pass(1, 1)).await.unwrap();
            fixture.run("DELETE FROM account_freezes").await;
            server.close().await;
        }
    }
}

/// Who bids has the auction locked and waits for the account of who sells.
async fn bids_and_sales_do_not_wait_for_each_other(fixture: &Fixture) {
    fixture.begin(1000).await;
    let server = fixture.open().await;
    let storage = &server.storage;
    fixture
        .run(
            "INSERT INTO character_auctions (player_id, seller_account_id, status, start_bid, fee,
               commission_percent, created_at, start_at, end_at) VALUES (9, 1, 4, 57, 50, 12, 0, 0, 0)",
        )
        .await;
    let mut bid = fixture.website.begin().await.unwrap();
    sqlx::query("SELECT id FROM character_auctions FOR UPDATE")
        .fetch_all(&mut *bid)
        .await
        .unwrap();
    let listed = storage.list(listing());
    let bids = async {
        // Time for the other one to lock whatever it locks first.
        tokio::time::sleep(std::time::Duration::from_millis(500)).await;
        let locked = sqlx::query("SELECT id FROM accounts WHERE id = 1 FOR UPDATE NOWAIT")
            .fetch_one(&mut *bid)
            .await;
        bid.commit().await.unwrap();
        locked.map(drop)
    };
    let (listed, bids) = tokio::join!(listed, bids);
    bids.unwrap();
    assert_eq!(listed.unwrap(), Listed::Done);
    server.close().await;
}

async fn only_the_latest_server_sells(fixture: &Fixture) {
    fixture.begin(1000).await;
    let old = fixture.open().await;
    let new = fixture.open().await;
    assert_eq!(old.storage.list(listing()).await.unwrap(), Listed::Refused);
    assert_eq!(new.storage.list(listing()).await.unwrap(), Listed::Done);
    old.storage.close_sales(START).await.unwrap();
    assert_eq!(fixture.state().await, 0);
    new.storage.close_sales(START).await.unwrap();
    assert_eq!(fixture.state().await, 1);
    old.close().await;
    new.close().await;
}

/// The auction, who leads it, the price and the limit.
async fn lead(fixture: &Fixture) -> (u32, u64, u32, u32) {
    sqlx::query_as(
        "SELECT id, CAST(COALESCE(bidder_account_id, 0) AS UNSIGNED), current_bid, bid_limit \
         FROM character_auctions ORDER BY id DESC LIMIT 1",
    )
    .fetch_one(&fixture.website)
    .await
    .unwrap()
}

/// A sale that runs, with 1000 coins for each of who may buy.
async fn running(fixture: &Fixture) -> (Server, u32) {
    fixture.begin(1000).await;
    let server = fixture.open().await;
    let listed = server.storage.list(listing()).await.unwrap();
    assert_eq!(listed, Listed::Done);
    server.storage.close_sales(START).await.unwrap();
    let (auction, ..) = lead(fixture).await;
    (server, auction)
}

fn placed(leads: bool, price: u32, reserved: u32, outbid: Option<u32>) -> BidAnswer {
    BidAnswer::Placed(Placed {
        leads,
        price,
        reserved,
        outbid,
    })
}

async fn bids_move_coins_as_the_website_does(fixture: &Fixture) {
    let (server, auction) = running(fixture).await;
    let storage = &server.storage;
    let bid = async |account, limit| {
        let bid = Bid {
            account,
            auction,
            limit,
        };
        storage.bid(bid, START).await.unwrap()
    };
    assert_eq!(bid(2, 900).await, placed(true, 57, 90, None));
    assert_eq!(fixture.coins(2).await, (910, 90));
    // Somebody offers less than the limit: only the price goes up.
    assert_eq!(bid(3, 800).await, placed(false, 801, 0, None));
    assert_eq!(fixture.coins(3).await, (1000, 0));
    // Of two that offer the same, the first one leads.
    assert_eq!(bid(3, 900).await, placed(false, 900, 0, None));
    assert_eq!(bid(3, 1000).await, placed(true, 901, 100, Some(2)));
    assert_eq!(fixture.coins(2).await, (1000, 0));
    assert_eq!(fixture.coins(3).await, (900, 100));
    // Who leads raises the limit, and only the difference is kept aside. The
    // same bid sent twice does nothing more.
    assert_eq!(bid(3, 2000).await, placed(true, 901, 100, None));
    assert_eq!(bid(3, 2000).await, BidAnswer::TooLow { lowest: 2001 });
    assert_eq!(fixture.coins(3).await, (800, 200));
    assert_eq!(lead(fixture).await, (auction, 3, 901, 2000));
    // Changed by hand: what is not there cannot be given back.
    fixture
        .run("UPDATE accounts SET coins_reserved = 30 WHERE id = 3")
        .await;
    assert_eq!(bid(2, 2001).await, placed(true, 2001, 201, Some(3)));
    assert_eq!(fixture.coins(3).await, (830, 0));
    for account in [2, 3] {
        let (coins, _) = fixture.coins(account).await;
        assert_eq!(fixture.explained(account).await, i64::from(coins) - 1000);
    }
    // The sale ends with what was bid here.
    fixture
        .run("UPDATE accounts SET coins_transferable = 1800 WHERE id = 2")
        .await;
    assert_eq!(storage.close_sales(END).await.unwrap().sold, [1]);
    assert_eq!(fixture.coins(2).await, (0, 0));
    assert_eq!(fixture.coins(1).await, (50 + 1761, 0));
    server.close().await;
}

async fn what_may_not_be_bid_changes_nothing(fixture: &Fixture) {
    let (server, auction) = running(fixture).await;
    let storage = &server.storage;
    fixture
        .run("INSERT INTO account_freezes (account_id, level) VALUES (3, 'economy')")
        .await;
    let few = BidAnswer::TooFewCoins { needed: 1001 };
    for (account, auction, limit, now, expected) in [
        (2, auction, 57, START - 1, BidAnswer::Closed),
        (2, auction, 57, END, BidAnswer::Closed),
        (2, auction + 1, 57, START, BidAnswer::Unknown),
        (9, auction, 57, START, BidAnswer::Unknown),
        (1, auction, 57, START, BidAnswer::Own),
        (3, auction, 57, START, BidAnswer::Frozen),
        (2, auction, 0, START, BidAnswer::TooLow { lowest: 57 }),
        (2, auction, 56, START, BidAnswer::TooLow { lowest: 57 }),
        (2, auction, 1_000_000_000, START, BidAnswer::TooHigh),
        (2, auction, u32::MAX, START, BidAnswer::TooHigh),
        (2, auction, 10_001, START, few),
    ] {
        let bid = Bid {
            account,
            auction,
            limit,
        };
        let answer = storage.bid(bid, now).await.unwrap();
        assert_eq!(answer, expected, "{bid:?} at {now}");
    }
    assert_eq!(lead(fixture).await, (auction, 0, 0, 0));
    assert_eq!(fixture.coins(2).await, (1000, 0));
    let bids: i64 = sqlx::query_scalar("SELECT COUNT(*) FROM character_auction_bids")
        .fetch_one(&fixture.website)
        .await
        .unwrap();
    assert_eq!(bids, 0);
    fixture.run("DELETE FROM account_freezes").await;
    server.close().await;
}

/// Two accounts bid from several places while the sales are looked at.
async fn bids_at_once_lose_no_coin(fixture: &Fixture) {
    let (server, auction) = running(fixture).await;
    let storage = &server.storage;
    let mut asked = Vec::new();
    for step in 0..40 {
        let bid = Bid {
            account: 2 + step % 2,
            auction,
            limit: 60 + step * 7 % 90,
        };
        asked.push(tokio::spawn(storage.bid(bid, START)));
        if step % 10 == 0 {
            storage.close_sales(START).await.unwrap();
        }
    }
    let mut best = 0;
    for (step, asked) in (0..).zip(asked) {
        if let BidAnswer::Placed(placed) = asked.await.unwrap().unwrap()
            && placed.leads
        {
            best = best.max(60 + step * 7 % 90);
        }
    }
    let (_, leader, price, limit) = lead(fixture).await;
    assert_eq!(limit, best);
    assert!((57..=limit).contains(&price));
    for account in [2, 3] {
        let kept = if u64::from(account) == leader { 51 } else { 0 };
        assert_eq!(fixture.coins(account).await, (1000 - kept, kept));
        assert_eq!(fixture.explained(account).await, -i64::from(kept));
    }
    storage.close_sales(END).await.unwrap();
    // Only the commission is gone, and the fee.
    let mut left = 0;
    for account in [1, 2, 3] {
        let (coins, reserved) = fixture.coins(account).await;
        assert_eq!(reserved, 0);
        left += coins;
    }
    assert_eq!(left, 2100 - 50 - price * 12 / 100);
    server.close().await;
}

async fn a_sale_is_given_up_before_the_first_bid(fixture: &Fixture) {
    fixture.begin(1000).await;
    let server = fixture.open().await;
    let storage = &server.storage;
    storage.list(listing()).await.unwrap();
    let (auction, ..) = lead(fixture).await;
    let withdraw = async |account, now| storage.withdraw(account, auction, now).await.unwrap();
    assert_eq!(withdraw(2, START - 1).await, Withdrawal::Unknown);
    fixture
        .run("INSERT INTO account_freezes (account_id, level) VALUES (1, 'economy')")
        .await;
    assert_eq!(withdraw(1, START - 1).await, Withdrawal::Frozen);
    fixture.run("DELETE FROM account_freezes").await;
    // Asked twice at once, the fee comes back once.
    let (one, other) = tokio::join!(withdraw(1, START - 1), withdraw(1, START - 1));
    let answers = [one, other];
    assert!(answers.contains(&Withdrawal::Done { returned: 50 }));
    assert!(answers.contains(&Withdrawal::TooLate));
    assert_eq!(fixture.state().await, 4);
    assert_eq!(fixture.coins(1).await, (100, 0));
    assert_eq!(fixture.explained(1).await, 0);
    storage.load(pass(1, 1)).await.unwrap();
    server.close().await;

    let (server, auction) = running(fixture).await;
    let done = server.storage.withdraw(1, auction, START).await.unwrap();
    assert_eq!(done, Withdrawal::Done { returned: 0 });
    assert_eq!(fixture.coins(1).await, (50, 0));
    assert_eq!(fixture.explained(1).await, -50);
    server.close().await;

    // A bid that comes at the same moment is taken, or the sale is over.
    for _ in 0..5 {
        let (server, auction) = running(fixture).await;
        let bid = Bid {
            account: 2,
            auction,
            limit: 100,
        };
        let (bid, done) = tokio::join!(
            server.storage.bid(bid, START),
            server.storage.withdraw(1, auction, START)
        );
        match (bid.unwrap(), done.unwrap()) {
            (BidAnswer::Placed(_), Withdrawal::TooLate) => {
                assert_eq!(fixture.coins(2).await, (949, 51));
            }
            (BidAnswer::Closed, Withdrawal::Done { returned: 0 }) => {
                assert_eq!(fixture.coins(2).await, (1000, 0));
            }
            other => panic!("{other:?}"),
        }
        server.close().await;
    }
}

async fn who_is_on_sale_is_shown(fixture: &Fixture) {
    fixture
        .run_in_game(
            "UPDATE characters SET experience = 4200, vocation = 8, sex = 0, look = 136, look_head = 1, look_body = 2,
               look_legs = 3, look_feet = 4, look_addons = 3, charm_points = 700 WHERE id = 1;
             REPLACE INTO character_skills (character_id, skill, level, tries) VALUES (1, 0, 9, 0), (1, 3, 95, 0);
             REPLACE INTO character_scores (character_id, ranking, points) VALUES (1, 14, 250), (1, 5, 9);
             DELETE FROM items WHERE character_id = 1;
             INSERT INTO items (id, character_id, container_id, kept_in, position, type_id, count)
               VALUES (900001, 1, NULL, NULL, 3, 2853, 1), (900002, 1, 900001, NULL, 0, 3031, 5),
                      (900003, 1, 900001, NULL, 1, 3031, 7), (900004, 2, NULL, NULL, 3, 2854, 1),
                      (900005, 1, 900001, NULL, 2, 23398, 1), (900006, 1, 900001, NULL, 3, 23398, 1),
                      (900007, 1, 900001, NULL, 4, 23398, 1);
             UPDATE items SET attributes = '{\"custom.unWrapId\": 28559, \"amount\": 1}' WHERE id = 900005;
             UPDATE items SET attributes = '{\"custom.unWrapId\": 70000}' WHERE id = 900006;
             UPDATE items SET attributes = '{\"custom.unWrapId\": true}' WHERE id = 900007;
             REPLACE INTO character_stash (character_id, type_id, amount) VALUES (1, 281, 40)",
        )
        .await;
    fixture.begin(1000).await;
    let server = fixture.open().await;
    let storage = &server.storage;
    storage.list(listing()).await.unwrap();
    let open = async |known, now| storage.open_sales(known, now).await.unwrap().unwrap();
    // It did not begin.
    assert_eq!(open(Vec::new(), START).await.leads, []);
    storage.close_sales(START).await.unwrap();
    let (auction, ..) = lead(fixture).await;

    let found = open(Vec::new(), START).await;
    assert_eq!(found.leads, [(auction, SaleLead::default())]);
    let [(sale, traits)] = &found.fresh[..] else {
        panic!("{found:?}");
    };
    assert_eq!((sale.auction, &*sale.name, sale.state), (auction, "Ana", 1));
    assert_eq!((sale.experience, sale.vocation, sale.sex), (4200, 8, 0));
    assert_eq!((sale.outfit.look, sale.outfit.addons), (136, 3));
    assert_eq!(sale.outfit.colors, [1, 2, 3, 4]);
    assert_eq!(
        (sale.start_bid, sale.start_at, sale.end_at),
        (57, START, END)
    );
    let shown = [
        SaleHighlight::Item {
            type_id: 3366,
            tier: 2,
            amount: 1,
        },
        SaleHighlight::Text {
            category: 1,
            text: "300 dust".into(),
        },
    ];
    assert_eq!(sale.highlights, shown);
    assert_eq!((traits.skills[0], traits.skills[3]), (9, 95));
    assert_eq!((traits.charm_points, traits.boss_points), (700, 250));
    // Also what is in the stash, each once, and nothing of others.
    // Packed furniture is what is in the kit, unless that makes no sense.
    assert_eq!(*traits.items, [281, 2853, 3031, 23398, 28559]);

    // Who is known is not read again, but for the bids.
    fixture.bid(2, (500, 57, 51)).await;
    let found = open(vec![auction], START).await;
    let leads = SaleLead {
        account: 2,
        price: 57,
    };
    assert_eq!(found.leads, [(auction, leads)]);
    assert!(found.fresh.is_empty());
    assert_eq!(open(vec![auction], END).await.leads, []);

    // Its details come from what was stored, and only while nobody plays it.
    let details = async |auction| storage.sale_character(auction).await.unwrap();
    let shown = details(auction).await.unwrap();
    assert_eq!((shown.id, &*shown.name), (1, "Ana"));
    assert_eq!((shown.items.len(), shown.progress.experience), (6, 4200));
    assert_eq!(details(auction + 1).await, None);
    for (state, is_shown) in [(0, false), (2, true), (3, false), (4, false), (1, true)] {
        fixture
            .run(&format!(
                "UPDATE character_auctions SET status = {state} WHERE id = {auction}"
            ))
            .await;
        assert_eq!(details(auction).await.is_some(), is_shown, "{state}");
    }
    // Another world has other characters.
    fixture
        .run(&format!(
            "UPDATE character_auctions SET player_id = 99 WHERE id = {auction}"
        ))
        .await;
    assert_eq!(open(Vec::new(), START).await.leads, []);
    assert_eq!(details(auction).await, None);
    server.close().await;
}

fn history(past: Past) -> Shelf {
    Shelf::History(Box::new(past))
}

async fn each_shelf_has_its_sales(fixture: &Fixture) {
    let (server, auction) = running(fixture).await;
    let storage = &server.storage;
    let shelf = async |account, shelf, page, now| {
        let found = storage.sale_shelf((account, shelf), (page, 1), now);
        let (shown, total) = found.await.unwrap().unwrap();
        let shown = shown.into_iter();
        let shown: Vec<_> = shown
            .map(|it| (it.sale.auction, it.limit, it.kept))
            .collect();
        (shown, total)
    };
    fixture.bid(2, (900, 57, 90)).await;
    assert_eq!(
        shelf(1, Shelf::Mine, 0, START).await,
        (vec![(auction, 0, 0)], 1)
    );
    assert_eq!(shelf(2, Shelf::Mine, 0, START).await, (vec![], 0));
    assert_eq!(
        shelf(2, Shelf::Bids, 0, START).await,
        (vec![(auction, 900, 90)], 1)
    );
    // Nobody else hears of the limit.
    assert_eq!(shelf(3, Shelf::Bids, 0, START).await, (vec![], 0));
    assert_eq!(
        shelf(3, Shelf::One(auction), 0, START).await,
        (vec![(auction, 0, 0)], 1)
    );
    assert_eq!(
        shelf(3, Shelf::One(auction + 1), 0, START).await,
        (vec![], 0)
    );
    // One that ended waits a moment until it is closed.
    assert_eq!(shelf(3, history(Past::default()), 0, START).await.1, 0);
    assert_eq!(shelf(3, history(Past::default()), 0, END).await.1, 1);
    assert_eq!(
        shelf(3, history(Past::default()), 0, END + 31 * DAY)
            .await
            .1,
        0
    );
    assert_eq!(shelf(1, Shelf::Mine, 0, END + 31 * DAY).await.1, 0);

    // One on each page, the last to end first. A page beyond is the last.
    fixture
        .run(&format!(
            "INSERT INTO character_auctions (player_id, seller_account_id, status, start_bid, fee, commission_percent,
               created_at, start_at, end_at) VALUES (3, 1, 4, 60, 50, 12, 0, {START}, {})",
            END - 5
        ))
        .await;
    for (page, id) in [
        (0, auction),
        (1, auction + 1),
        (7, auction + 1),
        (u32::MAX, auction + 1),
    ] {
        let (shown, total) = shelf(1, Shelf::Mine, page, START).await;
        assert_eq!((shown, total), (vec![(id, 0, 0)], 2), "{page}");
    }
    server.close().await;
}

async fn past_sales_are_looked_through(fixture: &Fixture) {
    let (server, first) = running(fixture).await;
    // Ana again was sold for 300, was not wanted, and waits for the payment;
    // the other two were given up and annulled.
    fixture
        .run(&format!(
            "UPDATE character_auctions SET status = 3, current_bid = 300, start_bid = 100, bidder_account_id = 2 WHERE id = {first};
             INSERT INTO character_auctions (player_id, seller_account_id, status, start_bid, current_bid, fee,
               commission_percent, created_at, start_at, end_at) VALUES
               (1, 1, 3, 500, 0, 50, 12, 0, {START} + 1, {END} + 1), (1, 1, 2, 60, 70, 50, 12, 0, {START} + 2, {END} + 2),
               (3, 1, 4, 80, 0, 50, 12, 0, {START} - 3, {END} + 3), (3, 1, 5, 90, 0, 50, 12, 0, {START} + 4, {END} + 4)"
        ))
        .await;
    fixture
        .run_in_game(
            "UPDATE characters SET experience = 4200, vocation = 8, charm_points = 700 WHERE id = 1;
             UPDATE characters SET experience = 100, vocation = 1, charm_points = 0 WHERE id = 3;
             DELETE FROM character_skills WHERE character_id IN (1, 3);
             DELETE FROM character_scores WHERE character_id IN (1, 3);
             INSERT INTO character_skills (character_id, skill, level, tries) VALUES (1, 0, 9, 0), (1, 3, 95, 0);
             INSERT INTO character_scores (character_id, ranking, points) VALUES (1, 14, 250), (3, 5, 900)",
        )
        .await;
    let look = async |past: Past| {
        let found = server
            .storage
            .sale_shelf((2, history(past)), (0, 25), END + 9);
        let (shown, total) = found.await.unwrap().unwrap();
        assert_eq!(shown.len(), usize::try_from(total).unwrap());
        let places = shown.iter().map(|it| it.sale.auction - first);
        places.collect::<Vec<_>>()
    };
    let ended = |ending| Past {
        ending: Some(ending),
        ..Past::default()
    };
    assert_eq!(look(Past::default()).await, [0, 1, 2, 3, 4]);
    assert_eq!(look(ended(SaleEnding::Sold)).await, [0]);
    assert_eq!(look(ended(SaleEnding::Unsold)).await, [1]);
    assert_eq!(look(ended(SaleEnding::Processing)).await, [2]);
    assert_eq!(look(ended(SaleEnding::Cancelled)).await, [3, 4]);

    let leveled = |experience| Past {
        experience,
        ..Past::default()
    };
    assert_eq!(look(leveled([4200, 0])).await, [0, 1, 2]);
    assert_eq!(look(leveled([4201, 0])).await, NOBODY);
    assert_eq!(look(leveled([0, 4200])).await, [3, 4]);
    let any = SaleFilter::default;
    for (filter, wanted) in [
        (
            SaleFilter {
                order: SaleOrder::Price,
                is_descending: true,
                ..any()
            },
            &[1, 0, 4, 3, 2][..],
        ),
        (
            SaleFilter {
                order: SaleOrder::Start,
                ..any()
            },
            &[3, 0, 1, 2, 4],
        ),
        (
            SaleFilter {
                order: SaleOrder::Level,
                ..any()
            },
            &[3, 4, 0, 1, 2],
        ),
        (
            SaleFilter {
                vocation: Some(4),
                ..any()
            },
            &[0, 1, 2],
        ),
        (
            SaleFilter {
                vocation: Some(1),
                ..any()
            },
            &[3, 4],
        ),
        (
            SaleFilter {
                price: [80, 300],
                ..any()
            },
            &[0, 3, 4],
        ),
        (
            SaleFilter {
                skill: Some((3, [95, 95])),
                ..any()
            },
            &[0, 1, 2],
        ),
        // Who never trained it has none of it.
        (
            SaleFilter {
                skill: Some((3, [0, 94])),
                ..any()
            },
            &[3, 4],
        ),
        (
            SaleFilter {
                magic: [9, 0],
                ..any()
            },
            &[0, 1, 2],
        ),
        (
            SaleFilter {
                charm_points: [1, 700],
                ..any()
            },
            &[0, 1, 2],
        ),
        (
            SaleFilter {
                boss_points: [0, 249],
                ..any()
            },
            &[3, 4],
        ),
        (
            SaleFilter {
                search: " ANA ".into(),
                ..any()
            },
            &[0, 1, 2],
        ),
        (
            SaleFilter {
                search: "%".into(),
                ..any()
            },
            &[],
        ),
        (
            SaleFilter {
                search: "' OR 1 = 1 -- ".into(),
                ..any()
            },
            &[],
        ),
    ] {
        let past = Past {
            filter: filter.clone(),
            ..Past::default()
        };
        assert_eq!(look(past).await, wanted, "{filter:?}");
    }
    server.close().await;
}

async fn a_star_is_kept(fixture: &Fixture) {
    let (server, auction) = running(fixture).await;
    let storage = &server.storage;
    let watch = async |account, auction, watches| {
        let done = storage.watch_sale((account, auction), watches).await;
        done.unwrap()
    };
    // The website may not have them.
    assert_eq!(storage.watched_sales(2).await.unwrap(), None);
    assert_eq!(watch(2, auction, true).await, Watched::Unavailable);
    fixture
        .run(
            "CREATE TABLE bazaar_watches (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL,
               auction_id INT UNSIGNED NOT NULL, created_at TIMESTAMP NULL, updated_at TIMESTAMP NULL,
               UNIQUE (account_id, auction_id))",
        )
        .await;
    assert_eq!(watch(2, auction, true).await, Watched::Done);
    assert_eq!(watch(2, auction, true).await, Watched::Done);
    assert_eq!(watch(2, auction + 9, true).await, Watched::Unknown);
    assert_eq!(storage.watched_sales(2).await.unwrap(), Some(vec![auction]));
    assert_eq!(storage.watched_sales(3).await.unwrap(), Some(vec![]));
    let found = storage.sale_shelf((2, Shelf::Watched), (0, 25), START);
    assert_eq!(found.await.unwrap().unwrap().1, 1);
    assert_eq!(watch(2, auction, false).await, Watched::Done);
    assert_eq!(storage.watched_sales(2).await.unwrap(), Some(vec![]));
    // So many and no more, but those that are there stay.
    let many = (1000..1100).map(|it| format!("(2, {it})"));
    let many: Vec<_> = many.collect();
    let sql = "INSERT INTO bazaar_watches (account_id, auction_id) VALUES ";
    fixture.run(&format!("{sql}{}", many.join(", "))).await;
    assert_eq!(watch(2, auction, true).await, Watched::TooMany);
    assert_eq!(watch(3, auction, true).await, Watched::Done);
    server.close().await;
}
