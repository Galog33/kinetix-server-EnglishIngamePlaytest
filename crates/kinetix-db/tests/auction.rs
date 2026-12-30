// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Characters on sale, on a real server, in databases created for the test
//! and removed at the end. How to run it is told in `storage.rs`.
#![allow(clippy::unwrap_used, clippy::panic)]

use std::{env, sync::Arc};

use kinetix_db::{
    Database, Highlight, Listed, Listing, LoadError, Opened, Pass, Storage, StorageError,
};
use sqlx::{AssertSqlSafe, MySqlPool, mysql::MySqlConnectOptions};
use tokio::task::JoinHandle;

const DAY: u64 = 86_400;
const START: u64 = 2_000_000_000;
const END: u64 = START + 2 * DAY;
const NOBODY: [u32; 0] = [];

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

fn pass(character: u32, account: u32) -> Pass {
    Pass {
        character,
        account,
        name: String::new(),
        premium_until: 0,
        rank: 1,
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
    assert_eq!(one.accounts.len() + other.accounts.len(), 3);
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
        storage.close_sales(END).await.unwrap();
        assert_eq!(fixture.state().await, 2);
        assert_eq!(fixture.coins(2).await, (49, 51), "nothing left yet");
        assert_eq!(fixture.coins(1).await, (50, 50));
        assert!(matches!(
            storage.load(pass(1, 1)).await,
            Err(LoadError::OnSale)
        ));
        storage.close_sales(END + 7 * DAY - 1).await.unwrap();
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
            storage.close_sales(END + 7 * DAY).await.unwrap();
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
