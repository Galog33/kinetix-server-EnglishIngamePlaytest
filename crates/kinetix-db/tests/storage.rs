// Kinetix Server - Copyright (C) 2026 Lucas Giovanni
// SPDX-License-Identifier: GPL-2.0-only

//! Loads and saves on a real server, in databases created for the test and
//! removed at the end:
//! `KINETIX_TEST_DATABASE=mysql://user:password@host cargo test -p kinetix-db -- --ignored`
#![allow(clippy::unwrap_used, clippy::indexing_slicing, clippy::panic)]

use std::{
    env,
    net::{IpAddr, Ipv4Addr},
    sync::Arc,
    time::{SystemTime, UNIX_EPOCH},
};

use kinetix_core::{
    Attribute, Attributes, CoinPayment, CoinTrade, Coins, Data, DealEnd, GoalKind, GuildApplicant,
    GuildBook, GuildChange, GuildEvent, GuildInvitation, GuildMember, GuildNews, GuildNewsKind,
    GuildPerson, GuildRank, GuildRecord, HouseOffer, HouseState, ItemPlace, MarketChanges,
    MarketDeal, MarketOffer, OfferKey, PastWar, Position, Price, RankGoal, Sibling, StoredItem,
    Tenant, WarEnd, WarOffer, WarTerms,
};
use kinetix_db::{
    Answer, Ban, Bar, Bill, Character, CharacterSave, Charge, Database, Deed, Delivery, Gift,
    GiftAnswer, Goods, LoadError, LoginError, Measure, News, Notice, OpenError, Opened, Openness,
    Pass, Present, Report, Ruling, Save, Skill, StaffDeed, Storage, StorageError, StoredExiva,
    StoredFall, StoredGem, StoredHunt, StoredPerk, StoredPrey, StoredWeapon, StoredWheel,
};
use sqlx::{AssertSqlSafe, MySqlPool, mysql::MySqlConnectOptions};

const NOW: i64 = 1_800_000_000;
const TOKEN: &str = "kinetix-automatic-test";
const WORLD: u32 = 1;

fn hunt(race: u16, kills: u32, tracked: bool, mastered: bool) -> StoredHunt {
    StoredHunt {
        race,
        kills,
        tracked,
        mastered,
        warden: false,
    }
}

/// The same, with a warden defeated.
fn warden(hunt: StoredHunt) -> StoredHunt {
    StoredHunt {
        warden: true,
        ..hunt
    }
}

/// The tables of the website this crate reads, with the columns it uses.
const WEBSITE: &str = "
CREATE TABLE accounts (id INT AUTO_INCREMENT PRIMARY KEY, lastday INT UNSIGNED NOT NULL, type TINYINT UNSIGNED NOT NULL DEFAULT 1,
  coins INT UNSIGNED NOT NULL DEFAULT 0, coins_transferable INT UNSIGNED NOT NULL DEFAULT 0, coins_reserved INT UNSIGNED NOT NULL DEFAULT 0,
  premdays INT NOT NULL DEFAULT 0, premdays_purchased INT NOT NULL DEFAULT 0,
  creation INT UNSIGNED NOT NULL DEFAULT 0);
CREATE TABLE store_history (id INT AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL, mode SMALLINT NOT NULL DEFAULT 0,
  description VARCHAR(3500) NOT NULL, coin_type TINYINT(1) NOT NULL DEFAULT 0, coin_amount INT NOT NULL, time BIGINT UNSIGNED NOT NULL,
  timestamp INT NOT NULL DEFAULT 0, coins INT NOT NULL DEFAULT 0);
CREATE TABLE account_sessions (id VARCHAR(191) PRIMARY KEY, account_id INT UNSIGNED, expires BIGINT UNSIGNED);
CREATE TABLE account_bans (account_id INT UNSIGNED PRIMARY KEY, reason VARCHAR(255) NOT NULL, banned_at BIGINT NOT NULL,
  expires_at BIGINT NOT NULL, banned_by INT NOT NULL);
CREATE TABLE account_ban_history (id INT AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL, reason VARCHAR(255) NOT NULL,
  banned_at BIGINT NOT NULL, expired_at BIGINT NOT NULL, banned_by INT NOT NULL);
CREATE TABLE ip_bans (ip INT PRIMARY KEY, reason VARCHAR(255) NOT NULL, banned_at BIGINT NOT NULL, expires_at BIGINT NOT NULL,
  banned_by INT NOT NULL);
CREATE TABLE account_freezes (id INT AUTO_INCREMENT PRIMARY KEY, account_id INT UNSIGNED NOT NULL, level VARCHAR(10) NOT NULL,
  lifted_at TIMESTAMP NULL);
CREATE TABLE player_namelocks (player_id INT PRIMARY KEY);
CREATE TABLE player_former_names (name VARCHAR(255) PRIMARY KEY, player_id INT NOT NULL, reserved_until BIGINT NOT NULL,
  hidden TINYINT(1) NOT NULL DEFAULT 0);
CREATE TABLE character_options (player_id INT UNSIGNED PRIMARY KEY, account_id INT UNSIGNED NOT NULL,
  hidden TINYINT(1) NOT NULL DEFAULT 0, main TINYINT(1) NOT NULL DEFAULT 0,
  hide_account TINYINT(1) NOT NULL DEFAULT 0);
CREATE TABLE players (id INT PRIMARY KEY, account_id INT, name VARCHAR(255), deletion BIGINT DEFAULT 0,
  sex INT DEFAULT 1, vocation INT DEFAULT 4, experience BIGINT UNSIGNED DEFAULT 4200, health INT DEFAULT 185,
  mana INT DEFAULT 90, soul INT UNSIGNED DEFAULT 100, looktype INT DEFAULT 131, lookhead INT DEFAULT 1,
  lookbody INT DEFAULT 2, looklegs INT DEFAULT 3, lookfeet INT DEFAULT 4, lookaddons INT DEFAULT 0,
  posx INT DEFAULT 32369, posy INT DEFAULT 32241, posz INT DEFAULT 7, town_id INT DEFAULT 8,
  stamina SMALLINT UNSIGNED DEFAULT 2520, offlinetraining_time SMALLINT UNSIGNED DEFAULT 43200,
  maglevel INT DEFAULT 5, manaspent BIGINT UNSIGNED DEFAULT 0,
  skill_fist INT UNSIGNED DEFAULT 10, skill_fist_tries BIGINT UNSIGNED DEFAULT 0,
  skill_club INT UNSIGNED DEFAULT 10, skill_club_tries BIGINT UNSIGNED DEFAULT 0,
  skill_sword INT UNSIGNED DEFAULT 80, skill_sword_tries BIGINT UNSIGNED DEFAULT 7,
  skill_axe INT UNSIGNED DEFAULT 10, skill_axe_tries BIGINT UNSIGNED DEFAULT 0,
  skill_dist INT UNSIGNED DEFAULT 10, skill_dist_tries BIGINT UNSIGNED DEFAULT 0,
  skill_shielding INT UNSIGNED DEFAULT 10, skill_shielding_tries BIGINT UNSIGNED DEFAULT 0,
  skill_fishing INT UNSIGNED DEFAULT 12, skill_fishing_tries BIGINT UNSIGNED DEFAULT 0,
  balance BIGINT UNSIGNED DEFAULT 7, lastlogin BIGINT UNSIGNED DEFAULT 1700000000, lastlogout BIGINT UNSIGNED DEFAULT 1700000100,
  lastip INT UNSIGNED NOT NULL DEFAULT 0,
  skull TINYINT DEFAULT 4, skulltime BIGINT DEFAULT 1900000000,
  blessings1 TINYINT DEFAULT 1, blessings2 TINYINT DEFAULT 0, blessings3 TINYINT DEFAULT 2, blessings4 TINYINT DEFAULT 0,
  blessings5 TINYINT DEFAULT 0, blessings6 TINYINT DEFAULT 0, blessings7 TINYINT DEFAULT 0, blessings8 TINYINT DEFAULT 1);
ALTER TABLE players ADD COLUMN group_id INT NOT NULL DEFAULT 1, ADD COLUMN quickloot_fallback TINYINT(1) DEFAULT 1;
INSERT INTO accounts (id, lastday) VALUES (1, 1800086400), (2, 0);
INSERT INTO players (id, account_id, name) VALUES (1, 1, 'Ana'), (2, 2, 'Beto'), (5, 1, 'Eva'), (6, 1, 'Davi');
";

/// What the database of the game has about those who already played.
const GAME: &str = include_str!("game.sql");

struct Fixture {
    game: MySqlPool,
    website: MySqlPool,
}

impl Fixture {
    async fn database(&self) -> Database {
        Database::from_pools(WORLD, self.game.clone(), self.website.clone())
            .await
            .unwrap()
    }

    async fn count(&self, sql: &'static str) -> i64 {
        sqlx::query_scalar(sql).fetch_one(&self.game).await.unwrap()
    }

    async fn count_website(&self, sql: &'static str) -> i64 {
        sqlx::query_scalar(sql)
            .fetch_one(&self.website)
            .await
            .unwrap()
    }
}

/// Who starts from nothing has two empty databases, and the website may add
/// its tables to them before or after.
#[tokio::test]
#[ignore = "needs a real database"]
async fn a_server_starts_from_nothing() {
    let options: MySqlConnectOptions = env::var("KINETIX_TEST_DATABASE").unwrap().parse().unwrap();
    let server = MySqlPool::connect_with(options.clone()).await.unwrap();
    let names = ["new_game", "new_website"]
        .map(|kind| format!("kinetix_test_{kind}_{}", std::process::id()));
    for name in &names {
        let sql = format!("CREATE DATABASE {name}");
        let done = sqlx::query(AssertSqlSafe(sql)).execute(&server).await;
        done.unwrap();
    }
    let fixture = Arc::new(Fixture {
        game: MySqlPool::connect_lazy_with(options.clone().database(&names[0])),
        website: MySqlPool::connect_lazy_with(options.database(&names[1])),
    });
    let given = Arc::clone(&fixture);
    let result = tokio::spawn(async move { from_nothing(&given).await }).await;
    for name in &names {
        let sql = format!("DROP DATABASE {name}");
        let done = sqlx::query(AssertSqlSafe(sql)).execute(&server).await;
        done.unwrap();
    }
    result.unwrap();
}

async fn from_nothing(fixture: &Fixture) {
    let run = async |sql: &'static str| {
        let done = sqlx::raw_sql(sql).execute(&fixture.website).await;
        done.unwrap();
    };
    // A database of something else is left as it is.
    run("CREATE TABLE recipes (id INT)").await;
    let open =
        async || Database::from_pools(WORLD, fixture.game.clone(), fixture.website.clone()).await;
    assert!(matches!(open().await, Err(OpenError::NoAccounts)));
    let tables = async || -> i64 {
        let count =
            "SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE()";
        let count = sqlx::query_scalar(count).fetch_one(&fixture.website);
        count.await.unwrap()
    };
    assert_eq!(tables().await, 1);
    run("DROP TABLE recipes").await;

    open().await.unwrap();
    assert_eq!(tables().await, 7);
    // As if the first start had been interrupted.
    run("DROP TABLE store_history").await;
    let database = open().await.unwrap();
    assert_eq!(tables().await, 7);

    run("INSERT INTO accounts (id, name, password) VALUES (1, 'ana', ''); \
         INSERT INTO players (id, account_id, name, conditions) VALUES (1, 1, 'Ana', ''), (2, 1, 'Bia', ''); \
         INSERT INTO account_sessions VALUES (SHA2('kinetix-automatic-test', 256), 1, 1900000000)")
    .await;
    let home = "10.0.0.1".parse().unwrap();
    let ana = database.authorize(TOKEN, "Ana", home, NOW).await.unwrap();
    let Opened { storage, task, .. } = Storage::start(database).await.unwrap();
    let ana = storage.load(ana).await.unwrap();
    assert_eq!((ana.progress.experience, ana.progress.health), (0, 150));
    assert_eq!((ana.items.len(), ana.progress.dust_limit), (0, 100));
    storage.save(together(vec![save_of(&ana, true)]));
    // What players chose on the website is not there to be read.
    assert_eq!(storage.siblings(1).await.unwrap().len(), 2);
    let by = (1, "Ana".to_owned());
    let found = storage.befriend(by, Deed::Search("Bia".into())).await;
    assert!(matches!(found.unwrap().news[0], News::Found(_)));
    drop(storage);
    task.await.unwrap().unwrap();
}

/// Creating tables is slow, so everything is tried on the same two databases,
/// removed at the end even if something fails.
#[tokio::test]
#[ignore = "needs a real database"]
async fn characters_are_kept_safe() {
    let options: MySqlConnectOptions = env::var("KINETIX_TEST_DATABASE").unwrap().parse().unwrap();
    let server = MySqlPool::connect_with(options.clone()).await.unwrap();
    let names =
        ["game", "website"].map(|kind| format!("kinetix_test_{kind}_{}", std::process::id()));
    for name in &names {
        let sql = format!("CREATE DATABASE {name}");
        sqlx::query(AssertSqlSafe(sql))
            .execute(&server)
            .await
            .unwrap();
    }
    let fixture = Arc::new(Fixture {
        game: MySqlPool::connect_lazy_with(options.clone().database(&names[0])),
        website: MySqlPool::connect_lazy_with(options.database(&names[1])),
    });
    let result = tokio::spawn(scenarios(Arc::clone(&fixture))).await;
    for name in &names {
        let sql = format!("DROP DATABASE {name}");
        sqlx::query(AssertSqlSafe(sql))
            .execute(&server)
            .await
            .unwrap();
    }
    result.unwrap();
}

async fn scenarios(fixture: Arc<Fixture>) {
    sqlx::raw_sql(WEBSITE)
        .execute(&fixture.website)
        .await
        .unwrap();
    who_is_new_comes_as_the_website_made_them(&fixture).await;
    sqlx::raw_sql(GAME).execute(&fixture.game).await.unwrap();
    // Of somebody who was deleted since.
    sqlx::query("UPDATE houses SET owner_id = 99 WHERE id = 3")
        .execute(&fixture.game)
        .await
        .unwrap();
    a_character_is_read_and_then_saved(&fixture).await;
    an_exchange_is_saved_whole_and_a_duplicate_is_refused(&fixture).await;
    a_refused_save_does_not_harm_the_others_waiting(&fixture).await;
    what_was_refused_is_written_once_when_it_can(&fixture).await;
    what_scripts_keep_goes_with_the_items(&fixture).await;
    only_the_right_session_opens_the_character(&fixture).await;
    the_staff_bans_and_forgives(&fixture).await;
    a_delivery_waits_for_who_is_away(&fixture).await;
    guilds_change_with_who_changes_them(&fixture).await;
    guilds_come_back_as_they_were_left(&fixture).await;
    a_guild_lives_on_in_the_database(&fixture).await;
    houses_are_kept_along_with_who_lives_there(&fixture).await;
    the_market_goes_along_with_who_deals(&fixture).await;
    reports_and_exiva_rules_are_kept(&fixture).await;
    coins_are_never_lost_nor_spent_twice(&fixture).await;
    what_the_website_keeps_is_sold_at_once(&fixture).await;
    an_account_has_one_main_character(&fixture).await;
    accounts_become_friends_and_part(&fixture).await;
    gifts_go_from_one_account_to_another(&fixture).await;
    coins_of_the_market_are_paid_once(&fixture).await;
    who_comes_back_is_welcomed_once(&fixture).await;
    a_crowd_comes_in_at_once(&fixture).await;
    only_the_latest_server_of_the_right_world_writes(&fixture).await;
}

/// How the website writes it: 0x0201A8C0.
const HOME: IpAddr = IpAddr::V4(Ipv4Addr::new(192, 168, 1, 2));
const HOME_NUMBER: u32 = 33_663_168;

fn pass(character: u32) -> Pass {
    Pass {
        character,
        account: if character == 2 { 2 } else { 1 },
        name: String::new(),
        premium_until: 0,
        rank: 1,
        address: HOME,
    }
}

fn save_of(character: &Character, leaving: bool) -> CharacterSave {
    CharacterSave {
        character: character.id,
        progress: character.progress.clone(),
        items: character.items.clone(),
        data: Vec::new(),
        purchases: Vec::new(),
        homecoming: None,
        leaving,
    }
}

fn together(characters: Vec<CharacterSave>) -> Save {
    Save {
        characters,
        ..Save::default()
    }
}

fn find(items: &[StoredItem], type_id: u16) -> &StoredItem {
    items.iter().find(|item| item.type_id == type_id).unwrap()
}

async fn a_character_is_read_and_then_saved(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let mut ana = storage.load(pass(1)).await.unwrap();
    assert_eq!(
        (ana.name.as_str(), ana.progress.experience, ana.progress.sex),
        ("Ana", 4200, 1)
    );
    assert_eq!(
        (ana.progress.magic.level, ana.progress.skills[2]),
        (
            5,
            Skill {
                level: 80,
                tries: 7
            }
        )
    );
    assert_eq!(
        (ana.last_login, ana.last_logout),
        (1_700_000_000, 1_700_000_100)
    );
    assert_eq!(ana.progress.blessings, [1, 0, 2, 0, 0, 0, 0, 1]);
    assert_eq!(ana.progress.skull, Some((4, 1_900_000_000)));
    assert_eq!(ana.progress.kills, [(1_799_999_000, 100); 2]);
    assert_eq!(ana.progress.outfits, [(131, 3)]);
    assert_eq!(ana.progress.mounts, [1, 3]);
    assert_eq!(ana.progress.position, Position::new(32369, 32241, 7));
    assert_eq!(ana.items.len(), 11);
    assert_eq!(ana.progress.stash, [(236, 3), (3031, 70000)]);
    assert_eq!(
        ana.progress.hunts,
        [
            warden(hunt(21, 40, true, true)),
            warden(hunt(34, 0, false, false)),
            hunt(39, 0, false, true),
            hunt(300, 7, true, false)
        ]
    );
    let prey = &ana.progress.preys[0];
    assert_eq!((prey.race, prey.bonus, prey.seconds), (21, (2, 9), 3600));
    assert_eq!(
        (prey.free_at, ana.progress.preys[2].choices.len()),
        (1_795_943_100, 2)
    );
    assert_eq!((ana.progress.dust, ana.progress.dust_limit), (90, 140));
    let gem = StoredGem {
        number: 1,
        quality: 1,
        first_mod: 5,
        second_mod: 7,
        supreme_mod: 0,
        is_locked: 1,
        vessel: 2,
    };
    let wheel = StoredWheel {
        scrolls: 2,
        began: true,
        gift_left: 600,
        points: vec![(15, 50), (22, 10)],
        gems: vec![gem],
        grades: vec![(0, 31, 2)],
    };
    assert_eq!(ana.progress.wheel, wheel);
    assert!(!ana.data.iter().any(|it| it.0.contains("wheel")));
    let picked = StoredPerk {
        level: 0,
        place: 1,
        ..StoredPerk::default()
    };
    let shaped = StoredPerk {
        level: 1,
        place: 3,
        shape: 285,
        rank: 4,
    };
    let known = StoredWeapon {
        experience: 90_000,
        perks: vec![picked, shaped],
    };
    assert_eq!(ana.progress.weapons, [(3264, known)].into());
    assert!(!ana.data.iter().any(|it| it.0.contains("proficiency")));
    assert_eq!(
        (ana.progress.prey_cards, ana.progress.bought_preys),
        (7, [false, true])
    );
    assert_eq!(
        (ana.progress.bosses, ana.progress.boss_removals),
        ([300, 0], 2)
    );

    assert_eq!(ana.progress.charms, [(0, 2, 21)]);
    // Two tiers of a major charm gave the rest.
    assert_eq!(
        (ana.progress.charm_points, ana.progress.charm_echoes),
        (900, 100)
    );
    let kept = |type_id, place| {
        let mut items = ana.items.iter();
        items.any(|item| item.type_id == type_id && item.place == ItemPlace::Kept(place))
    };
    assert!(kept(2853, 4) && kept(3265, 20) && kept(3504, ItemPlace::INBOX));
    // Who was in its lamp and who was out of it, for whom a lamp was made.
    let lamps: Vec<_> = ana.items.iter().filter(|it| it.type_id == 29432).collect();
    let [rosa, otto] = &lamps[..] else {
        panic!("two lamps, not {lamps:?}")
    };
    assert_eq!(rosa.place, ItemPlace::Kept(ItemPlace::INBOX));
    assert_eq!(otto.place, ItemPlace::Kept(ItemPlace::INBOX));
    let [rosa, otto] = [rosa, otto].map(|it| it.attributes.as_ref().unwrap());
    assert_eq!(rosa.text(Attributes::HIRELING_NAME), Some("Rosa"));
    assert_eq!(otto.text(Attributes::HIRELING_NAME), Some("Otto"));
    assert_eq!(rosa.number("custom.Hireling"), None);
    let is_male = [rosa, otto].map(|it| it.get(Attributes::HIRELING_MALE).cloned());
    assert_eq!(is_male, [false, true].map(|it| Some(Attribute::Flag(it))));
    let look = rosa.number(Attributes::HIRELING_LOOK).unwrap();
    assert_eq!(Attributes::unpack_hireling_look(look), (1125, [1, 2, 3, 4]));
    let backpack = find(&ana.items, 2854).clone();
    assert_eq!(backpack.place, ItemPlace::Body(3));
    assert_eq!(
        backpack.attributes.as_ref().unwrap().number("open_window"),
        Some(1)
    );
    let bag =
        |item: &&StoredItem| item.place == ItemPlace::Inside(backpack.id) && item.type_id == 2853;
    let bag = ana.items.iter().find(bag).unwrap().id;
    assert_eq!(find(&ana.items, 35283).place, ItemPlace::Inside(bag));
    assert_eq!(find(&ana.items, 35283).count, 1755);

    let friend = &ana.progress.friends.list[0];
    assert_eq!(
        (friend.character, friend.description.as_str()),
        (2, "owes me")
    );
    assert!(ana.progress.loot_to_backpack && !ana.progress.is_staff);
    let chronicle = &ana.progress.chronicle;
    assert_eq!(chronicle.falls.len(), 1, "the other one is old");
    assert_eq!(chronicle.falls[0].by, "a rat and by Beto");
    let victim = &chronicle.victims[0];
    assert_eq!((victim.name.as_str(), victim.fair), ("Beto", false));

    // Everything changes a little: moved, split, worn off, written, eaten.
    ana.progress.position = Position::new(100, 200, 8);
    ana.items.retain(|item| item.place != ItemPlace::Body(6));
    let coins = ana
        .items
        .iter_mut()
        .find(|item| item.type_id == 3031 && item.place == ItemPlace::Inside(backpack.id))
        .unwrap();
    coins.count = 60;
    let mut letter = Attributes::default();
    letter.set("text", Attribute::Text("Olá, \u{2764}".into()));
    ana.items.insert(
        0,
        StoredItem {
            id: storage.first_item(),
            place: ItemPlace::Inside(backpack.id),
            type_id: 3031,
            count: 40,
            attributes: Some(Box::new(letter)),
        },
    );
    let order = |items: &[StoredItem]| -> Vec<_> {
        let inside = items
            .iter()
            .filter(|item| item.place == ItemPlace::Inside(backpack.id));
        inside.map(|item| (item.id, item.count)).collect()
    };
    let progress = &mut ana.progress;
    progress.stash = vec![(236, 2), (3035, 9)];
    progress.hunts = vec![
        hunt(21, 41, true, true),
        warden(hunt(22, 0, false, true)),
        warden(hunt(34, 0, false, false)),
        hunt(39, 0, false, true),
        hunt(300, 7, false, false),
    ];
    progress.charms = vec![(4, 1, 22)];
    progress.preys[1].choices = vec![9, 10];
    progress.preys[2] = StoredPrey::default();
    progress.bosses = [0, 300];
    progress.experience = 98_800;
    progress.virtue = 2;
    progress.skills[4].tries = 33;
    progress.blessings = [0, 1, 0, 0, 0, 0, 0, 0];
    progress.skull = None;
    progress.kills = vec![(5, 100), (5, 50), (9, 100)];
    progress.conditions = Some(serde_json::json!([{"kind": "Poison"}]));
    progress.outfits = vec![(128, 3), (131, 0)];
    progress.mounts = vec![1, 160];
    progress.familiars = vec![991];
    progress.friends.list[0].notify = false;
    progress.friends.groups.push((4, "Rivals".into()));
    progress.containers = vec![(30, 0, backpack.id)];
    progress.scores = vec![(14, 70)];
    progress.wheel.points = vec![(15, 40)];
    progress.wheel.grades = vec![(0, 31, 3), (1, 5, 1)];
    progress.wheel.gems = [4_u16, 9]
        .map(|number| StoredGem {
            number,
            quality: 2,
            supreme_mod: 113,
            ..StoredGem::default()
        })
        .to_vec();
    // One weapon learned, another with a perk changed and one left alone.
    let mut other = progress.weapons.get(&3264).unwrap().clone();
    other.perks[1].rank = 5;
    other.perks.remove(0);
    let fresh = StoredWeapon {
        experience: 7,
        perks: Vec::new(),
    };
    progress.weapons = [(3264, other), (3300, fresh)].into();
    progress.perk_offers = [285_u16, 1, 322]
        .map(|shape| kinetix_db::StoredOffer {
            weapon: 3264,
            level: 1,
            place: 3,
            shape,
            rank: 6,
        })
        .to_vec();
    progress.dust = 120;
    progress.dust_limit = 140;
    progress.forgings = [3_u16, 5]
        .map(|tier| kinetix_db::StoredForging {
            forged_at: 1_795_943_100 + u64::from(tier),
            work: 1,
            first_type: 3264,
            second_type: 3265,
            tier: 3,
            worked: 1,
            luck: 2,
            cores: 5,
            dust: 100,
            gold: 300_000_000_000,
            made: tier,
        })
        .to_vec();
    progress.chronicle.falls.push(StoredFall {
        at: 1_800_000_000,
        level: 9,
        by: "x".repeat(400),
    });
    progress.chronicle.victims.clear();
    (progress.mount, progress.familiar) = (160, 991);
    progress.mount_colors = [9, 8, 7, 6];
    progress.any_mount = true;
    progress.spell_waits = vec![(3, 1_800_000_500), (270, 1_800_000_900)];
    storage.save(together(vec![save_of(&ana, true)]));
    let again = storage.load(pass(1)).await.unwrap();
    // Too long for its column: the beginning is kept.
    ana.progress.chronicle.falls[1].by.truncate(255);
    assert_eq!(again.progress, ana.progress);
    for (measure, points) in [
        (Measure::Experience, 98_800),
        (Measure::Skill(3), 80),
        (Measure::Score(14), 70),
    ] {
        let best = storage.rank(measure, Vec::new(), 5).await.unwrap();
        assert_eq!((&*best[0].name, best[0].points), ("Ana", points));
    }
    let of_nobody = storage.rank(Measure::Experience, vec![9, 10], 5).await;
    assert!(of_nobody.unwrap().is_empty());
    assert_eq!(again.progress.position, ana.progress.position);
    assert_eq!(order(&again.items), order(&ana.items));
    assert_eq!(again.items.len(), ana.items.len());
    for item in &ana.items {
        assert!(again.items.contains(item));
    }
    let seen = "SELECT COUNT(*) FROM characters WHERE id = 1 AND last_login_at IS NOT NULL AND last_logout_at IS NOT NULL";
    assert_eq!(fixture.count(seen).await, 1);
    // The website knows of it, and nothing changed for who did not play.
    let told = "SELECT id FROM players WHERE lastlogin > UNIX_TIMESTAMP() - 60 AND lastlogout > UNIX_TIMESTAMP() - 60";
    let told: Vec<i32> = sqlx::query_scalar(told)
        .fetch_all(&fixture.website)
        .await
        .unwrap();
    assert_eq!(told, [1]);
    let from = async || -> Vec<(i32, u32)> {
        sqlx::query_as("SELECT id, lastip FROM players WHERE lastip <> 0")
            .fetch_all(&fixture.website)
            .await
            .unwrap()
    };
    assert_eq!(from().await, [(1, HOME_NUMBER)]);
    // Another client takes her over, from an address in the higher half.
    for (address, known) in [
        ("10.0.0.200", vec![(1, 3_355_443_210)]),
        ("::ffff:192.168.1.2", vec![(1, HOME_NUMBER)]),
        // The website knows no address like this one.
        ("2001:db8::1", vec![]),
    ] {
        storage.note_address(1, address.parse().unwrap());
        // Answered only after that.
        storage.find("Ana".into()).await.unwrap();
        assert_eq!(from().await, known, "{address}");
    }
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn an_exchange_is_saved_whole_and_a_duplicate_is_refused(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let mut davi = storage.load(pass(6)).await.unwrap();
    let mut beto = storage.load(pass(2)).await.unwrap();
    let mut sword = find(&davi.items, 3264).clone();
    davi.items.retain(|item| item.id != sword.id);
    sword.place = ItemPlace::Body(6);
    beto.items.push(sword.clone());
    storage.save(together(vec![save_of(&davi, false), save_of(&beto, false)]));

    // A defect somewhere else gives the same sword back to Davi as well.
    let mut cheat = save_of(&davi, true);
    cheat.items.push(sword.clone());
    cheat.progress.position = Position::new(1, 1, 1);
    storage.save(together(vec![cheat]));
    assert!(matches!(
        storage.load(pass(6)).await,
        Err(LoadError::Unsaved)
    ));
    assert_eq!(
        fixture
            .count("SELECT COUNT(*) FROM items WHERE type_id = 3264 AND character_id IS NOT NULL")
            .await,
        1
    );
    // Nothing of a refused save is written.
    assert_eq!(
        fixture
            .count("SELECT COUNT(*) FROM characters WHERE x = 1")
            .await,
        0
    );

    // Once a save works, the character is welcome again.
    storage.save(together(vec![save_of(&davi, true)]));
    assert_eq!(
        storage.load(pass(6)).await.unwrap().items.len(),
        davi.items.len()
    );
    storage.save(together(vec![save_of(&beto, true)]));
    assert!(storage.load(pass(2)).await.unwrap().items.contains(&sword));
    drop(storage);
    task.await.unwrap().unwrap();
}

/// Somebody who is not in the world gets a parcel and gold in one go with
/// whoever sent them.
async fn a_delivery_waits_for_who_is_away(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let beto = storage.find("beto".into()).await.unwrap().unwrap().tenant;
    assert_eq!((beto.character, beto.account, &*beto.name), (2, 2, "Beto"));
    assert_eq!(storage.find("Nobody".into()).await.unwrap(), None);
    let mut ana = storage.load(pass(1)).await.unwrap();
    let is_kept = |item: &StoredItem| item.type_id == 3504;
    let parcel = ana.items.iter().position(is_kept).unwrap();
    let mut parcel = ana.items.remove(parcel);
    parcel.place = ItemPlace::Kept(ItemPlace::INBOX);
    let letter = StoredItem {
        id: storage.first_item(),
        place: ItemPlace::Inside(parcel.id),
        type_id: 3505,
        count: 1,
        attributes: None,
    };
    let delivery = |items| Delivery {
        character: 2,
        gold: 50,
        items,
    };
    storage.save(Save {
        characters: vec![save_of(&ana, false)],
        deliveries: vec![
            delivery(vec![parcel.clone(), letter.clone()]),
            delivery(vec![]),
        ],
        ..Save::default()
    });
    // The same item for two people is refused, whoever they are.
    let stolen = ana.items[0].clone();
    storage.save(Save {
        characters: vec![save_of(&ana, false)],
        deliveries: vec![delivery(vec![stolen.clone()])],
        ..Save::default()
    });
    let owed = storage.load(pass(2)).await;
    assert!(matches!(owed, Err(LoadError::Unsaved)));
    // Who still has it keeps it, and the rest of what was held arrives.
    storage.save(together(vec![save_of(&ana, false)]));
    let beto = storage.load(pass(2)).await.unwrap();
    assert!(beto.items.contains(&parcel) && beto.items.contains(&letter));
    assert!(!beto.items.contains(&stolen));
    assert_eq!(beto.progress.bank, 157);
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn guilds_change_with_who_changes_them(fixture: &Fixture) {
    // A death of today, beside the old one.
    let today = "INSERT INTO guild_war_kills (war_id, guild_id, killer, victim, killed_at) \
                 VALUES (1, 1, 'Ana', 'Davi', UTC_TIMESTAMP())";
    let done = sqlx::query(today).execute(&fixture.game).await;
    done.unwrap();
    // Points as scripts keep them, and something that is no number.
    let points = "INSERT INTO character_data (character_id, name, value) VALUES \
                  (1, 'achievements.points', '37'), (6, 'achievements.points', '\"many\"')";
    sqlx::query(points).execute(&fixture.game).await.unwrap();
    let Opened {
        storage,
        task,
        guilds: GuildBook { guilds, wars, .. },
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    let gone = "DELETE FROM character_data WHERE name = 'achievements.points'";
    sqlx::query(gone).execute(&fixture.game).await.unwrap();
    let knights = &guilds[0];
    assert_eq!(
        (guilds.len(), &*knights.name, knights.bank),
        (2, "Knights", 900)
    );
    assert_eq!((&*knights.motto, knights.members.len()), ("Hail!", 2));
    assert_eq!(
        (knights.is_active, knights.founded_at, knights.ends_at),
        (true, 1_700_000_000, 0)
    );
    let chief = &knights.members[&1];
    assert_eq!(
        (chief.rank, &*chief.nick, &*chief.who.name),
        (1, "Chief", "Ana")
    );
    assert_eq!((chief.who.account, chief.who.experience), (1, 98_800));
    let points = [1, 6].map(|it| knights.members[&it].who.achievement_points);
    assert_eq!(points, [37, 0]);
    assert_eq!(
        (chief.who.premium_until, chief.leaves_at),
        (1_800_086_400, 0)
    );
    assert_eq!(&*knights.invited[&5].who.name, "Eva");
    let levels: Vec<_> = knights.ranks.iter().map(|rank| rank.level).collect();
    assert_eq!(levels, [3, 2, 1]);
    let war = &wars[0];
    assert_eq!((wars.len(), war.guilds, war.kills), (1, [1, 2], [2, 0]));
    // Only those of the last day.
    let fallen: Vec<_> = war.fallen.iter().map(|(name, _)| &**name).collect();
    assert_eq!(fallen, ["Davi"]);
    assert_eq!((war.kill_limit, war.ends_at), (2, 0));

    let ana = storage.load(pass(1)).await.unwrap();

    let mut save = save_of(&ana, false);
    save.progress.bank += 100;
    let change = |save, guilds| Save {
        characters: vec![save],
        guilds,
        ..Save::default()
    };
    let bank = |gold| GuildChange::Bank { guild: 1, gold };
    let motto = GuildChange::Motto {
        guild: 1,
        text: "Peace".into(),
    };
    let kill = GuildChange::Kill {
        war: 1,
        by: 1,
        killer: "Ana".into(),
        victim: "Beto".into(),
        at: 1_800_000_000,
    };
    let over = GuildChange::WarOver {
        war: 1,
        at: 1_700_000_900,
        winner: Some(1),
        how: WarEnd::Kills,
        prize: 30,
    };
    // One that is refused changes nothing, and is written with the next.
    let mut refused = save.clone();
    refused.items.push(refused.items[0].clone());
    storage.save(change(refused, vec![bank(850), kill]));
    assert!(storage.load(pass(1)).await.is_err());
    let read = "SELECT CAST(bank AS SIGNED) FROM guilds WHERE id = 1";
    assert_eq!(fixture.count(read).await, 900);
    storage.save(change(save, vec![bank(800), motto, over]));
    let ended = "SELECT COUNT(*) FROM guild_wars WHERE id = 1 AND outcome = 1 AND winner_id = 1 \
                 AND ends_at = '2023-11-14 22:28:20'";
    storage.load(pass(1)).await.unwrap();
    assert_eq!(fixture.count(ended).await, 1);
    let kills = "SELECT COUNT(*) FROM guild_war_kills WHERE war_id = 1";
    assert_eq!(fixture.count(kills).await, 3);
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn guilds_come_back_as_they_were_left(fixture: &Fixture) {
    let mut opened = Storage::start(fixture.database().await).await.unwrap();
    let [knights, mages] = &mut opened.guilds.guilds[..] else {
        panic!("two guilds");
    };
    let lines = [(1, "Boss", 3), (3, "Member", 1), (9, "Elite", 1)];
    let ranks = |order: &[usize]| -> Vec<_> {
        let ranks = order.iter().map(|&at| lines[at]);
        let ranks = ranks.map(|(id, name, level)| GuildRank {
            id,
            name: name.into(),
            level,
            goal: None,
        });
        ranks.collect()
    };
    let member = |guild, character, rank| GuildChange::Member {
        guild,
        character,
        rank,
        nick: "Fox".into(),
        joined_at: 1_750_000_000,
        is_held: character == 5,
    };
    let left = |guild, character| GuildChange::Left { guild, character };
    let change = |guilds| Save {
        guilds,
        ..Save::default()
    };
    // The one between members and vice leaders goes, and a new one comes.
    let ordered = GuildChange::Ranks {
        guild: 1,
        ranks: ranks(&[0, 2, 1]),
    };
    opened.storage.save(change(vec![ordered, member(1, 5, 9)]));
    // Beto goes from one guild to the other.
    opened
        .storage
        .save(change(vec![left(2, 2), member(1, 2, 3)]));
    // Late news of the old one, a rank of another and a guild that is not
    // there change nothing, and stop nothing.
    let nothing = GuildChange::Ranks {
        guild: 99,
        ranks: ranks(&[0]),
    };
    let late = vec![left(2, 2), member(2, 6, 1), member(99, 6, 1), nothing];
    opened.storage.save(change(late));
    drop(opened.storage);
    opened.task.await.unwrap().unwrap();

    knights.ranks = ranks(&[0, 2, 1]);
    for (character, name, account, rank) in [(2, "Beto", 2, 3), (5, "Eva", 1, 9)] {
        let mut new = knights.members[&1].clone();
        (new.who.name, new.who.account, new.rank) = (name.into(), account, rank);
        (new.nick, new.joined_at) = ("Fox".into(), 1_750_000_000);
        new.is_held = character == 5;
        (new.who.experience, new.who.achievement_points) = (4200, 0);
        if account == 2 {
            new.who.premium_until = 0;
        }
        knights.members.insert(character, new);
    }
    mages.members.clear();
    let again = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(again.guilds, opened.guilds);
    drop(again.storage);
    again.task.await.unwrap().unwrap();

    // A war whose time went by while the server was closed is still told.
    let late = "INSERT INTO guild_wars (id, guild_id, enemy_id, started_at, ends_at) \
                VALUES (8, 1, 2, '2024-01-01', '2024-02-01'), (9, 1, 2, NULL, NULL), \
                (12, 1, 99, NULL, NULL), (13, 98, 99, '2024-01-01', '2024-02-01')";
    sqlx::query(late).execute(&fixture.game).await.unwrap();
    let last = Storage::start(fixture.database().await).await.unwrap();
    let ids: Vec<_> = last.guilds.wars.iter().map(|war| war.id).collect();
    assert_eq!(ids, [8]);
    // Nor is one that did not begin lost, unless a guild is over.
    let ids: Vec<_> = last.guilds.offers.iter().map(|war| war.id).collect();
    assert_eq!(ids, [9]);
    // Nobody remembers one of two guilds that are over.
    assert_eq!((last.guilds.next_guild, last.guilds.next_war), (100, 13));
    drop(last.storage);
    last.task.await.unwrap().unwrap();
}

/// Everything that happens to a guild and has to be there after a restart.
async fn a_guild_lives_on_in_the_database(fixture: &Fixture) {
    let person = |name: &str, account, premium_until| GuildPerson {
        name: name.into(),
        account,
        premium_until,
        vocation: 4,
        experience: 4200,
        achievement_points: 0,
    };
    let opened = Storage::start(fixture.database().await).await.unwrap();
    let rank = |id, name: &str, level| GuildRank {
        id,
        name: name.into(),
        level,
        goal: None,
    };
    let founder = GuildMember {
        who: person("Beto", 2, 0),
        rank: 50,
        joined_at: 1_800_000_000,
        ..GuildMember::default()
    };
    let with_goal = GuildRank {
        goal: Some(RankGoal {
            kind: GoalKind::AchievementPoints,
            amount: 99_999,
        }),
        ..rank(52, "Elite", 1)
    };
    let mut guild = GuildRecord {
        id: 30,
        name: "Red Rose".into(),
        motto: "Hail".into(),
        description: "We hunt".into(),
        emblem: 0x0105_4F03,
        takes_applications: true,
        founded_at: 1_800_000_000,
        ranks: vec![rank(50, "Leader", 3), with_goal, rank(51, "Leader", 1)],
        members: [(2, founder)].into(),
        ..GuildRecord::default()
    };
    let news = |guild, kind, at, detail: &str| GuildChange::News {
        guild,
        news: Box::new(GuildNews {
            at,
            kind,
            who: "Beto".into(),
            whom: "Eva".into(),
            gold: 70,
            detail: detail.into(),
        }),
    };
    let now = SystemTime::now().duration_since(UNIX_EPOCH).unwrap();
    let now = now.as_secs();
    let offer = |id, guilds, turn| WarOffer {
        id,
        guilds,
        terms: WarTerms {
            days: 7,
            kill_limit: 10,
            fees: [1000, 600],
            comment: "Hm".into(),
        },
        at: now,
        turn,
        is_accepted: false,
    };
    let names = || ["Red Rose".into(), "Knights".into()];
    let offered = |offer: &WarOffer| GuildChange::Offer {
        offer: Box::new(offer.clone()),
        names: names(),
    };
    let event = |id, title: &str, starts_at| GuildEvent {
        id,
        title: title.into(),
        text: "Bring\nrunes".into(),
        starts_at,
        is_public: id == 4,
        by: "Beto".into(),
    };
    let announced = |guild, event: &GuildEvent| GuildChange::Event {
        guild,
        event: Box::new(event.clone()),
    };
    let (guild_id, applied) = (30, GuildNewsKind::Applied);
    let apply = |character, at| GuildChange::Applied {
        guild: 30,
        character,
        message: "Hi".into(),
        at,
    };
    let [first, mut second, third] =
        [(20, 1), (21, 1), (22, 30)].map(|(id, turn)| offer(id, [30, 1], turn));
    let mut changes = vec![
        GuildChange::Left {
            guild: 1,
            character: 2,
        },
        GuildChange::Founded(Box::new(guild.clone())),
        GuildChange::Page {
            guild: 30,
            description: "We rest".into(),
            emblem: 7,
            takes_applications: false,
        },
        GuildChange::Standing {
            guild: 30,
            is_active: true,
            ends_at: 1_900_000_000,
        },
        GuildChange::Invited {
            guild: 30,
            character: 6,
            at: 1_800_000_001,
        },
        GuildChange::Invited {
            guild: 30,
            character: 1,
            at: 1_800_000_001,
        },
        GuildChange::Uninvited {
            guild: 30,
            character: 1,
        },
        apply(5, 1_800_000_002),
        apply(6, 1_800_000_003),
        apply(1, 1_800_000_003),
        // This one does not exist, on the website either.
        apply(77, 1_800_000_003),
        GuildChange::ApplicantRefused {
            guild: 30,
            character: 6,
            at: 1_800_000_004,
        },
        GuildChange::ApplicationGone {
            guild: 30,
            character: 1,
        },
        GuildChange::Vote {
            guild: 30,
            by: 2,
            for_whom: 5,
        },
        news(guild_id, applied, now - 31 * 86_400, "old"),
        news(guild_id, applied, now - 60, &"x".repeat(300)),
        news(guild_id, GuildNewsKind::Deposited, now, "last"),
        // Of a guild that is not there.
        news(99, applied, now, ""),
        announced(30, &event(3, "Hunt", 1_900_000_000)),
        announced(30, &event(4, "Party", 1_900_000_500)),
        announced(30, &event(5, "Rest", 1_900_000_600)),
        announced(99, &event(6, "Nobody", 1_900_000_600)),
        GuildChange::EventGone {
            guild: 30,
            event: 5,
        },
        announced(30, &event(4, "Ball", 1_800_000_900)),
        offered(&first),
        offered(&third),
        GuildChange::WarOver {
            war: 20,
            at: now,
            winner: None,
            how: WarEnd::Refused,
            prize: 0,
        },
        GuildChange::OfferGone { war: 22 },
        offered(&second),
    ];
    second.terms.fees = [5, 6];
    (second.turn, second.is_accepted) = (30, true);
    changes.push(offered(&second));
    opened.storage.save(Save {
        guilds: changes,
        ..Save::default()
    });
    // Read after what was asked to be saved before.
    let (page, total) = opened.storage.guild_news(30, (0, 1)).await.unwrap();
    assert_eq!((page.len(), total, &*page[0].detail), (1, 2, "last"));
    assert_eq!((page[0].gold, page[0].kind), (70, GuildNewsKind::Deposited));
    let (page, _) = opened.storage.guild_news(30, (1, 1)).await.unwrap();
    assert_eq!((page[0].kind, page[0].detail.len()), (applied, 60));
    drop(opened.storage);
    opened.task.await.unwrap().unwrap();

    guild.description = "We rest".into();
    (guild.emblem, guild.takes_applications) = (7, false);
    (guild.is_active, guild.ends_at) = (true, 1_900_000_000);
    let premium = 1_800_086_400;
    let invitation = GuildInvitation {
        who: person("Davi", 1, premium),
        at: 1_800_000_001,
    };
    guild.invited = [(6, invitation)].into();
    let applicant = |name: &str, at, refused_at| GuildApplicant {
        who: person(name, 1, premium),
        message: "Hi".into(),
        at,
        refused_at,
    };
    guild.applicants = [
        (5, applicant("Eva", 1_800_000_002, 0)),
        (6, applicant("Davi", 1_800_000_003, 1_800_000_004)),
    ]
    .into();
    guild.votes = [(2, 5)].into();
    // By when they begin, the one that changed first.
    guild.events = vec![
        event(4, "Ball", 1_800_000_900),
        event(3, "Hunt", 1_900_000_000),
    ];
    let again = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(again.guilds.guilds.last(), Some(&guild));
    let book = &again.guilds;
    let here = |it: &&WarOffer| it.id >= 20;
    let offers: Vec<_> = book.offers.iter().filter(here).collect();
    assert_eq!(offers, [&second]);
    assert_eq!(book.truces, [([30, 1], now)]);
    let kept = "SELECT COUNT(*) FROM guild_log WHERE guild_id = 30";
    assert_eq!(fixture.count(kept).await, 2, "old news are dropped");
    let gone = "SELECT COUNT(*) FROM guild_applications WHERE character_id = 77";
    assert_eq!(fixture.count(gone).await, 0);

    // The war is fought and one of them ends, which the other remembers.
    let changes = vec![
        GuildChange::WarBegan {
            war: 21,
            at: now,
            ends_at: now + 86_400,
        },
        GuildChange::Kill {
            war: 21,
            by: 1,
            killer: "Ana".into(),
            victim: "Beto".into(),
            at: now,
        },
        GuildChange::WarOver {
            war: 21,
            at: now + 1,
            winner: Some(1),
            how: WarEnd::Disbanded,
            prize: 5,
        },
        GuildChange::VotesGone { guild: 30 },
        GuildChange::Gone { guild: 30 },
    ];
    again.storage.save(Save {
        guilds: changes,
        ..Save::default()
    });
    let (wars, total) = again.storage.past_wars(1, (0, 1)).await.unwrap();
    let past = PastWar {
        id: 21,
        guilds: [30, 1],
        names: names(),
        kills: [0, 1],
        started_at: now,
        ended_at: now + 1,
        how: WarEnd::Disbanded,
        winner: Some(1),
        prize: 5,
    };
    assert_eq!((&wars[0], total), (&past, 2));
    for table in [
        "SELECT COUNT(*) FROM guild_members WHERE guild_id = 30",
        "SELECT COUNT(*) FROM guild_applications WHERE guild_id = 30",
        "SELECT COUNT(*) FROM guild_log WHERE guild_id = 30",
        "SELECT COUNT(*) FROM guild_events",
    ] {
        assert_eq!(fixture.count(table).await, 0, "{table}");
    }
    drop(again.storage);
    again.task.await.unwrap().unwrap();
}

async fn houses_are_kept_along_with_who_lives_there(fixture: &Fixture) {
    let Opened {
        storage,
        task,
        estate,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    let records: Vec<_> = estate.houses.iter().map(|house| &house.record).collect();
    assert_eq!(records.len(), 4);
    let eva = records[0].owner.clone().unwrap();
    assert_eq!((eva.character, eva.account, &*eva.name), (5, 1, "Eva"));
    assert_eq!(
        (&*records[0].guests, &*records[0].subowners),
        ("Beto", "Davi")
    );
    assert_eq!(records[0].doors, [(2, "Ana".into())]);
    assert_eq!((records[0].paid_until, records[0].due), (1_900_000_000, 0));
    let bid = records[1].offer.clone().unwrap();
    assert_eq!((&*bid.by.name, bid.price, bid.limit), ("Davi", 50, 200));
    assert_eq!((bid.accepted, records[1].due), (true, 1_800_009_999));
    // Its owner does not exist, which the game deals with.
    assert_eq!(&*records[2].owner.as_ref().unwrap().name, "");
    assert_eq!((&records[3].owner, &*records[3].guests), (&None, ""));
    assert_eq!(estate.funds[&5].bank, 7);
    assert_eq!(estate.funds[&5].premium_until, Some(1_800_086_400));
    assert!(estate.funds.contains_key(&bid.by.character));
    // Of anyone in the account, here and in the whole world.
    let seen = |of: &'static str| {
        let query = "SELECT CAST(MAX(TIMESTAMPDIFF(SECOND, '1970-01-01', \
             GREATEST(COALESCE(last_login_at, 0), COALESCE(last_logout_at, 0)))) AS UNSIGNED) \
             FROM characters WHERE ";
        sqlx::query_scalar::<_, Option<u64>>(AssertSqlSafe(format!("{query}{of}")))
    };
    let of_account = seen("account_id = 1").fetch_one(&fixture.game).await;
    assert_eq!(estate.funds[&5].last_seen, of_account.unwrap());
    let of_anyone = seen("TRUE").fetch_one(&fixture.game).await.unwrap();
    assert!(of_anyone.is_some());
    assert_eq!(estate.last_visit, of_anyone);
    assert!(estate.houses[3].items.is_empty());

    // The bag, a coin inside it and the sword over it.
    let mut house = estate.houses[0].clone();
    let floor = ItemPlace::Tile(Position::new(10, 20, 7));
    let shown: Vec<_> = house
        .items
        .iter()
        .map(|it| (it.place, it.type_id))
        .collect();
    let bag = house.items.iter().find(|it| it.type_id == 2854).unwrap().id;
    assert_eq!(shown.len(), 3);
    assert_eq!(shown.iter().filter(|(place, _)| *place == floor).count(), 2);
    assert!(shown.contains(&(ItemPlace::Inside(bag), 3031)));

    // Eva takes the sword and leaves the backpack there.
    let mut eva = save_of(&storage.load(pass(5)).await.unwrap(), false);
    let sword = house
        .items
        .iter()
        .position(|it| it.type_id == 3264)
        .unwrap();
    let mut sword = house.items.remove(sword);
    let mut backpack = eva.items.remove(0);
    let stolen = house.clone();
    sword.place = ItemPlace::Body(6);
    backpack.place = floor;
    house.items.push(backpack);
    eva.items.push(sword);
    let group = |characters: Vec<CharacterSave>, houses: Vec<HouseState>| Save {
        characters,
        houses,
        debts: vec![(7, 1_900_000_000)],
        ..Save::default()
    };
    // Without the house, the sword would be in two places.
    storage.save(group(vec![eva.clone()], Vec::new()));
    assert!(matches!(
        storage.load(pass(5)).await,
        Err(LoadError::Unsaved)
    ));
    let bid = HouseOffer {
        price: 80,
        ..bid.clone()
    };
    let mut second = estate.houses[1].clone();
    second.record.offer = Some(bid.clone());
    house.record.doors = vec![(3, "Davi".into())];
    storage.save(group(vec![eva], vec![stolen, house.clone(), second]));
    let eva = storage.load(pass(5)).await.unwrap();
    assert_eq!(eva.items.len(), 1);
    assert_eq!(eva.items[0].type_id, 3264);
    // Someone gone gets nothing, and stops nothing.
    let gone = Delivery {
        character: 99,
        gold: 10,
        items: Vec::new(),
    };
    let poorer = Delivery {
        character: 5,
        gold: -5,
        ..Delivery::default()
    };
    storage.save(Save {
        deliveries: vec![gone, poorer],
        ..Save::default()
    });
    drop(storage);
    task.await.unwrap().unwrap();

    let Opened { task, estate, .. } = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(estate.houses[0].record, house.record);
    let kept = |items: &[StoredItem]| {
        let mut items: Vec<_> = items.iter().map(|it| (it.id, it.place)).collect();
        items.sort_unstable_by_key(|(id, _)| *id);
        items
    };
    assert_eq!(kept(&estate.houses[0].items), kept(&house.items));
    assert_eq!(estate.houses[1].record.offer, Some(bid));
    assert_eq!(estate.debts, [(7, 1_900_000_000)]);
    assert_eq!(estate.funds[&5].bank, 2);
    task.await.unwrap().unwrap();
}

async fn reports_and_exiva_rules_are_kept(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let ana = storage.load(pass(1)).await.unwrap();
    assert_eq!(ana.progress.exiva, StoredExiva::default());
    let mut save = save_of(&ana, false);
    save.progress.exiva = StoredExiva {
        allowed: 0b10_0001,
        characters: vec![(2, "An old name".into()), (99, "Gone".into())],
        guilds: vec![(1, "An old guild".into())],
    };
    storage.save(together(vec![save.clone()]));
    let kept = storage.load(pass(1)).await.unwrap().progress.exiva;
    assert_eq!(kept.allowed, 0b10_0001);
    assert_eq!(kept.characters[0].0, 2);
    assert_ne!(kept.characters[0].1, "An old name", "the name of now");
    assert_eq!(kept.characters[1], (99, "Gone".into()));
    assert_eq!(kept.guilds, [(1, "Knights".into())]);
    let beto = kept.characters[0].1.clone();
    save.progress.exiva = StoredExiva::default();
    storage.save(together(vec![save]));
    let kept = storage.load(pass(1)).await.unwrap().progress.exiva;
    assert_eq!(kept, StoredExiva::default());

    let report = Report {
        kind: 5,
        reason: 1,
        reporter: (1, "Ana".into()),
        accused_name: beto,
        comment: "It's a bad name; DROP TABLE reports".into(),
        ..Report::default()
    };
    let report_comment = report.comment.clone();
    let file = |report: &Report| storage.report(report.clone());
    assert_eq!(file(&report).await.unwrap(), Answer::Filed);
    assert_eq!(file(&report).await.unwrap(), Answer::Known);
    let read = "SELECT CAST(accused_id AS SIGNED) FROM reports";
    assert_eq!(fixture.count(read).await, 2);
    let nobody = Report {
        accused_name: "Nobody Here".into(),
        ..report.clone()
    };
    assert_eq!(file(&nobody).await.unwrap(), Answer::Nobody);
    let flaw = Report {
        kind: 1,
        accused_name: String::new(),
        ..report.clone()
    };
    for _ in 1..20 {
        assert_eq!(file(&flaw).await.unwrap(), Answer::Filed);
    }

    let (first, total) = storage.reports(0, 10).await.unwrap();
    assert_eq!((first.len(), total), (10, 20));
    let oldest = &first[0];
    assert_eq!((oldest.against, oldest.report.accused), (1, Some(2)));
    assert_eq!(oldest.report.comment, report_comment);
    assert_eq!((first[1].against, first[1].report.accused), (0, None));
    let (rest, _) = storage.reports(first[9].number, 50).await.unwrap();
    assert_eq!(rest.len(), 10);
    let done = |by: &str| storage.settle_report(oldest.number, (1, by.into()), true);
    assert!(done("Ana").await.unwrap());
    assert!(!done("Beto").await.unwrap(), "only the first counts");
    assert_eq!(storage.reports(0, 0).await.unwrap(), (Vec::new(), 19));
    let read = "SELECT COUNT(*) FROM reports WHERE handled_by_name = 'Ana'";
    assert_eq!(fixture.count(read).await, 1);
    // Twenty accusations may wait, besides the mistakes told of.
    for turn in 0..=20 {
        let words = format!("bad word {turn}");
        let answer = file(&Report {
            words,
            ..report.clone()
        });
        let expected = match turn {
            20 => Answer::TooMany,
            _ => Answer::Filed,
        };
        assert_eq!(answer.await.unwrap(), expected);
    }
    // Ten invalid ones and nobody else may be reported, only mistakes.
    let (waiting, _) = storage.reports(0, 100).await.unwrap();
    let accusations = waiting.iter().filter(|it| it.report.kind >= 5);
    let numbers: Vec<_> = accusations.map(|it| it.number).take(10).collect();
    assert_eq!(numbers.len(), 10);
    let again = Report {
        words: "one more".into(),
        ..report.clone()
    };
    for (turn, number) in numbers.into_iter().enumerate() {
        let answer = file(&Report {
            words: format!("another {turn}"),
            ..report.clone()
        });
        let expected = match turn {
            0 => Answer::TooMany,
            _ => Answer::Filed,
        };
        assert_eq!(answer.await.unwrap(), expected);
        let done = storage.settle_report(number, (1, "Ana".into()), false);
        assert!(done.await.unwrap());
    }
    assert_eq!(file(&again).await.unwrap(), Answer::Barred);
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn the_market_goes_along_with_who_deals(fixture: &Fixture) {
    let Opened {
        storage,
        task,
        market,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    let mut offers = market.offers;
    offers.sort_by_key(|offer| offer.key);
    let shown = offers
        .iter()
        .map(|it| (it.key.number, &*it.by.name, it.price));
    // Who does not exist offers nothing.
    let expected = [(1, "Eva", 5), (2, "Davi", 999_999_999_999)];
    assert_eq!(shown.collect::<Vec<_>>(), expected);
    assert!(offers[0].sells && !offers[1].sells && offers[1].anonymous);
    let ends: Vec<_> = market.deals.iter().map(|deal| deal.end).collect();
    assert_eq!(ends, [DealEnd::Accepted, DealEnd::Taken]);

    // Someone buys a part of one, and another ends.
    let mut part = offers[0].clone();
    part.amount = 20;
    let deal = MarketDeal {
        amount: 30,
        ..market.deals[0].clone()
    };
    let changes = MarketChanges {
        offers: vec![(part.key, Some(part.clone())), (offers[1].key, None)],
        deals: vec![deal.clone()],
        ..MarketChanges::default()
    };
    let paid = Delivery {
        character: 5,
        gold: 150,
        items: Vec::new(),
    };
    storage.save(Save {
        deliveries: vec![paid],
        market: changes,
        ..Save::default()
    });
    drop(storage);
    task.await.unwrap().unwrap();
    let Opened { task, market, .. } = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(market.offers, [part]);
    assert_eq!(market.deals.len(), 3);
    assert_eq!(market.deals[2], deal);
    task.await.unwrap().unwrap();

    // Of old ones, only those a character is still shown are kept.
    sqlx::raw_sql(
        "INSERT INTO market_deals (character_id, at, sells, type_id, tier, amount, price, ended) \
         WITH RECURSIVE n AS (SELECT 1 AS i UNION ALL SELECT i + 1 FROM n WHERE i < 610) \
         SELECT 77, i, 1, 3031, 0, 1, i, 0 FROM n; \
         INSERT INTO market_deals (character_id, at, sells, type_id, tier, amount, price, ended) \
         VALUES (78, 1, 1, 3031, 0, 1, 5, 0)",
    )
    .execute(&fixture.game)
    .await
    .unwrap();
    let Opened { task, market, .. } = Storage::start(fixture.database().await).await.unwrap();
    let of = |id| market.deals.iter().filter(move |deal| deal.character == id);
    assert_eq!((of(77).count(), of(78).count()), (600, 1));
    assert_eq!(of(77).next().unwrap().at, 11, "the oldest are gone");
    assert_eq!(market.deals.len(), 604);
    task.await.unwrap().unwrap();
    sqlx::raw_sql("DELETE FROM market_deals WHERE character_id IN (77, 78)")
        .execute(&fixture.game)
        .await
        .unwrap();
}

/// Whoever was only made on the website comes in with what it says, or gets
/// what others send before ever coming.
async fn who_is_new_comes_as_the_website_made_them(fixture: &Fixture) {
    let website = async |sql: &'static str| {
        let done = sqlx::raw_sql(sql).execute(&fixture.website).await;
        done.unwrap();
    };
    website(
        "INSERT INTO accounts (id, lastday) VALUES (3, 0); \
         INSERT INTO players (id, account_id, name, lastlogin, lastlogout, group_id) \
         VALUES (30, 3, 'Nova', 0, 0, 1), (31, 3, 'Lia', 0, 0, 4), (32, 3, 'Gone', 0, 0, 1); \
         UPDATE players SET deletion = 5 WHERE id = 32",
    )
    .await;
    let of = |character| Pass {
        account: 3,
        ..pass(character)
    };
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let nova = storage.load(of(30)).await.unwrap();
    assert_eq!((nova.name.as_str(), nova.last_login), ("Nova", 0));
    let progress = &nova.progress;
    assert_eq!((progress.experience, progress.health), (4200, 185));
    assert_eq!((progress.magic.level, progress.skills[2].tries), (5, 7));
    assert_eq!(progress.position, Position::new(32369, 32241, 7));
    assert_eq!((progress.bank, progress.dust_limit), (7, 100));
    assert_eq!(progress.blessings, [1, 0, 2, 0, 0, 0, 0, 1]);
    assert!(nova.items.is_empty() && nova.data.is_empty() && !progress.is_staff);
    // Nobody the website does not know, or not any more.
    let nobody = storage.load(of(9)).await;
    assert!(matches!(nobody, Err(LoadError::Database(_))));
    assert_eq!(storage.find("Gone".into()).await.unwrap(), None);
    assert_eq!(fixture.count("SELECT COUNT(*) FROM characters").await, 1);

    // Lia gets a parcel, and only then comes for the first time.
    let parcel = StoredItem {
        id: storage.first_item(),
        place: ItemPlace::Kept(ItemPlace::INBOX),
        type_id: 3504,
        count: 1,
        attributes: None,
    };
    let gift = |character| Delivery {
        character,
        gold: 3,
        items: vec![parcel.clone()],
    };
    storage.save(Save {
        deliveries: vec![gift(31)],
        ..Save::default()
    });
    let lia = storage.load(of(31)).await.unwrap();
    assert_eq!((lia.progress.bank, lia.items), (10, vec![parcel]));
    assert!(lia.progress.is_staff);
    drop(storage);
    task.await.unwrap().unwrap();
    website("DELETE FROM players WHERE account_id = 3; DELETE FROM accounts WHERE id = 3").await;
    let gone = sqlx::query("DELETE FROM characters").execute(&fixture.game);
    gone.await.unwrap();
}

async fn a_refused_save_does_not_harm_the_others_waiting(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let mut eva = storage.load(pass(5)).await.unwrap();
    let davi = storage.load(pass(6)).await.unwrap();
    let stolen = find(&davi.items, 2854).clone();
    // Three saves of Eva and a bad one of Davi, all waiting at once.
    for x in 1..=3 {
        eva.progress.position = Position::new(x, 5, 7);
        storage.save(together(vec![save_of(&eva, x == 3)]));
    }
    let mut bad = save_of(&davi, false);
    let copy = bad
        .items
        .iter_mut()
        .find(|item| item.id == stolen.id)
        .unwrap();
    // Somebody else's item under a number the database already has.
    copy.id = sqlx::query_scalar("SELECT MIN(id) FROM items WHERE character_id = 1")
        .fetch_one(&fixture.game)
        .await
        .unwrap();
    storage.save(together(vec![bad]));
    assert_eq!(
        storage.load(pass(5)).await.unwrap().progress.position,
        eva.progress.position
    );
    assert!(matches!(
        storage.load(pass(6)).await,
        Err(LoadError::Unsaved)
    ));
    drop(storage);
    // Whoever stops the server has to know.
    assert!(matches!(task.await.unwrap(), Err(StorageError::Refused(1))));
}

async fn what_was_refused_is_written_once_when_it_can(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let mut eva = storage.load(pass(5)).await.unwrap();
    storage.save(together(vec![save_of(&eva, true)]));
    let davi = storage.load(pass(6)).await.unwrap();
    let mut bad = save_of(&davi, false);
    let foreign: u64 = sqlx::query_scalar("SELECT MIN(id) FROM items WHERE character_id = 1")
        .fetch_one(&fixture.game)
        .await
        .unwrap();
    bad.items.last_mut().unwrap().id = foreign;
    let gift = Delivery {
        character: 5,
        gold: 7,
        items: Vec::new(),
    };
    storage.save(Save {
        deliveries: vec![gift],
        ..together(vec![bad])
    });
    // What Eva is owed is not in the database: she would play without it.
    assert!(matches!(
        storage.load(pass(5)).await,
        Err(LoadError::Unsaved)
    ));
    // The state that comes later is good, and takes the gift along.
    storage.save(together(vec![save_of(&davi, false)]));
    storage.save(together(vec![save_of(&davi, true)]));
    let known = eva.progress.bank;
    eva = storage.load(pass(5)).await.unwrap();
    assert_eq!(eva.progress.bank, known + 7);
    // The website gave her the name of another, and moved her.
    let renamed = Pass {
        name: "Davi".into(),
        account: 2,
        ..pass(5)
    };
    storage.save(together(vec![save_of(&eva, true)]));
    let eva = storage.load(renamed).await.unwrap();
    assert_eq!((eva.name.as_str(), eva.account), ("Davi", 2));
    let found = storage.find("Davi".into()).await.unwrap().unwrap().tenant;
    assert_eq!((found.character, found.account), (5, 2));
    // Everything as it was, for who comes next.
    storage.save(together(vec![save_of(&eva, true)]));
    for (id, name) in [(5, "Eva"), (6, "Davi")] {
        let named = Pass {
            name: name.into(),
            ..pass(id)
        };
        let mut back = storage.load(named).await.unwrap();
        if id == 5 {
            back.progress.bank = known;
        }
        storage.save(together(vec![save_of(&back, true)]));
    }
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn what_scripts_keep_goes_with_the_items(fixture: &Fixture) {
    let Opened {
        storage,
        data,
        task,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    let world = [
        ("raids.rats.done".to_owned(), Data::Flag(true)),
        ("storage.14110".to_owned(), Data::Whole(1_795_943_100)),
    ];
    assert_eq!(data, world);
    let mut ana = storage.load(pass(1)).await.unwrap();
    let kept = [
        ("boss.cooldown".to_owned(), Data::Whole(150)),
        ("spell.light healing".to_owned(), Data::Whole(1)),
        ("storage.30001".to_owned(), Data::Whole(2)),
    ];
    assert_eq!(ana.data, kept);

    // A chest that was opened, but whose item cannot be saved.
    let mut refused = save_of(&ana, false);
    // The number of an item somebody else has.
    refused.items[0].id = sqlx::query_scalar("SELECT MIN(id) FROM items WHERE character_id = 2")
        .fetch_one(&fixture.game)
        .await
        .unwrap();
    refused.data = vec![
        ("boss.cooldown".into(), None),
        ("Chest".into(), Some(Data::Whole(1))),
        ("half".into(), Some(Data::Real(2.0))),
    ];
    storage.save(Save {
        characters: vec![refused],
        world: vec![("opened".into(), Some(Data::Text("\u{2764}".into())))],
        ..Save::default()
    });
    assert!(storage.load(pass(1)).await.is_err());
    let written = "SELECT COUNT(*) FROM character_data WHERE name = 'Chest'";
    assert_eq!(fixture.count(written).await, 0);

    // It goes with the next save, and newer values win.
    let list = Data::List(vec![
        Data::Flag(false),
        Data::Map([("a".into(), Data::Whole(-1))].into()),
    ]);
    for (value, leaving) in [(Data::Whole(5), false), (list.clone(), true)] {
        let mut good = save_of(&ana, leaving);
        good.data = vec![("chest".into(), Some(value))];
        storage.save(together(vec![good]));
    }
    ana.data = vec![
        ("Chest".into(), Data::Whole(1)),
        ("chest".into(), list),
        ("half".into(), Data::Real(2.0)),
        ("spell.light healing".into(), Data::Whole(1)),
        ("storage.30001".into(), Data::Whole(2)),
    ];
    assert_eq!(storage.load(pass(1)).await.unwrap().data, ana.data);
    drop(storage);
    task.await.unwrap().unwrap();
    let again = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(again.data.len(), 3);
}

fn bill(coins: u32, goods: Goods) -> Bill {
    Bill {
        account: 1,
        character: 1,
        product: "Donkey".into(),
        description: "Donkey (test)".into(),
        price: Price {
            coins,
            only_transferable: false,
        },
        goods,
    }
}

async fn set_coins(fixture: &Fixture, account: u32, regular: u32, transferable: u32) {
    sqlx::query("UPDATE accounts SET coins = ?, coins_transferable = ? WHERE id = ?")
        .bind(regular)
        .bind(transferable)
        .bind(account)
        .execute(&fixture.website)
        .await
        .unwrap();
}

fn coins(regular: u32, transferable: u32) -> Coins {
    Coins {
        regular,
        transferable,
        reserved: 0,
    }
}

fn paid(charge: Charge) -> (u64, Coins) {
    match charge {
        Charge::Paid { number, coins, .. } => (number, coins),
        other => panic!("{other:?}"),
    }
}

async fn coins_are_never_lost_nor_spent_twice(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    set_coins(fixture, 1, 30, 50).await;
    assert_eq!(storage.coins(1).await.unwrap(), coins(30, 50));
    let short = storage.charge(bill(81, Goods::InGame)).await.unwrap();
    assert_eq!(short, Charge::TooFew(coins(30, 50)));

    // Many at once cannot spend more than there is.
    let all: Vec<_> = (0..5)
        .map(|_| tokio::spawn(storage.charge(bill(25, Goods::InGame))))
        .collect();
    let mut numbers = Vec::new();
    for one in all {
        if let Charge::Paid { number, .. } = one.await.unwrap().unwrap() {
            numbers.push(number);
        }
    }
    assert_eq!(numbers.len(), 3);
    // In the order they were paid, whichever answered first.
    numbers.sort_unstable();
    assert_eq!(storage.coins(1).await.unwrap(), coins(0, 5));

    // Given back once, whoever asks again.
    assert_eq!(storage.give_back(numbers[0]).await, Some(coins(25, 5)));
    assert_eq!(storage.give_back(numbers[0]).await, None);

    // Delivered along with the character, and final since then.
    let ana = storage.load(pass(1)).await.unwrap();
    let mut save = save_of(&ana, false);
    save.purchases = vec![numbers[1]];
    storage.save(together(vec![save]));
    storage.load(pass(2)).await.unwrap();
    assert_eq!(storage.give_back(numbers[1]).await, None);
    let (lines, total) = storage.store_history(1, (0, 10)).await.unwrap();
    assert_eq!((lines.len(), total), (2, 2));
    assert_eq!(
        (&*lines[0].description, lines[0].amount),
        ("Donkey (test)", -25)
    );
    drop(storage);
    task.await.unwrap().unwrap();

    // Nobody knows whether the third one arrived: the next server decides.
    let Opened {
        storage,
        task,
        sales,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    assert_eq!(sales, [("Donkey (test)".to_owned(), 1)]);
    let after = storage.coins(1).await.unwrap();
    assert_eq!(after.regular + after.transferable, 55);
    assert_eq!(storage.give_back(numbers[2]).await, None);

    // Whoever asked is gone before the answer: nothing stays paid.
    drop(storage.charge(bill(55, Goods::InGame)));
    let open = "SELECT COUNT(*) FROM store_purchases WHERE state = 0";
    for _ in 0..50 {
        tokio::time::sleep(std::time::Duration::from_millis(20)).await;
        if fixture.count(open).await == 0 && storage.coins(1).await.unwrap() == after {
            break;
        }
    }
    assert_eq!(storage.coins(1).await.unwrap(), after);
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn what_the_website_keeps_is_sold_at_once(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    set_coins(fixture, 2, 0, 1_000).await;
    let to_beto = |coins, goods| Bill {
        account: 2,
        character: 2,
        ..bill(coins, goods)
    };
    let days = Goods::Premium { days: 30 };
    let Charge::Paid {
        number,
        premium_until: Some(until),
        ..
    } = storage.charge(to_beto(250, days)).await.unwrap()
    else {
        panic!("not sold")
    };
    let row: (u32, i32, i32) =
        sqlx::query_as("SELECT lastday, premdays, premdays_purchased FROM accounts WHERE id = 2")
            .fetch_one(&fixture.website)
            .await
            .unwrap();
    assert_eq!(row, (until, 30, 30));
    assert_eq!(storage.give_back(number).await, None);

    let called = |name: &str| Goods::Name {
        name: name.into(),
        hides_old: false,
    };
    let taken = storage.charge(to_beto(250, called("Ana")));
    assert_eq!(taken.await.unwrap(), Charge::NameTaken);
    // A character of another account is not renamed.
    let mut foreign = to_beto(250, called("Nobody"));
    foreign.character = 1;
    assert_eq!(storage.charge(foreign).await.unwrap(), Charge::Gone);
    assert_eq!(storage.coins(2).await.unwrap(), coins(0, 750));
    let fine = storage.charge(to_beto(250, called("Bento")));
    assert_eq!(paid(fine.await.unwrap()).1, coins(0, 500));
    let found = storage.find("Bento".into()).await.unwrap();
    assert!(found.is_none() || found.is_some_and(|it| it.tenant.character == 2));
    let named = Pass {
        name: "Bento".into(),
        ..pass(2)
    };
    let query = "UPDATE accounts SET creation = 1500000000 WHERE id = 2";
    sqlx::query(query).execute(&fixture.website).await.unwrap();
    let bento = storage.load(named).await.unwrap();
    assert_eq!(bento.name, "Bento");
    // The days of the purchase above count, and he is alone in the account.
    let facts = &bento.facts;
    assert_eq!(
        (facts.created_at, facts.premium_bought),
        (1_500_000_000, 30)
    );
    let progress = &bento.progress;
    assert_eq!(facts.characters, [(progress.vocation, progress.experience)]);

    // The old name is kept for half a year, even from who had it.
    let days = "SELECT (reserved_until - UNIX_TIMESTAMP()) DIV 86400 FROM player_former_names \
                WHERE name = 'Beto' AND player_id = 2 AND hidden = 0";
    let days = fixture.count_website(days).await;
    assert!((180..=184).contains(&days), "{days}");
    for (character, account) in [(2, 2), (1, 1)] {
        let again = Bill {
            account,
            character,
            ..bill(0, called("beto"))
        };
        assert_eq!(storage.charge(again).await.unwrap(), Charge::NameTaken);
    }
    // Other capital letters leave no name behind.
    let same = storage.charge(to_beto(0, called("BENTO"))).await.unwrap();
    paid(same);
    let all = "SELECT COUNT(*) FROM player_former_names";
    assert_eq!(fixture.count_website(all).await, 1);
    // Then it is free, and who must give up a name is not found with it.
    let over = "UPDATE player_former_names SET reserved_until = UNIX_TIMESTAMP() - 1";
    sqlx::query(over).execute(&fixture.website).await.unwrap();
    let back = Goods::Name {
        name: "Beto".into(),
        hides_old: true,
    };
    paid(storage.charge(to_beto(0, back)).await.unwrap());
    let hidden = "SELECT COUNT(*) FROM player_former_names WHERE name = 'Bento' AND hidden = 1";
    assert_eq!(fixture.count_website(hidden).await, 1);
    assert_eq!(fixture.count_website(all).await, 1);
    // Without the table of the website, names are changed all the same.
    let without = "DROP TABLE player_former_names";
    sqlx::query(without)
        .execute(&fixture.website)
        .await
        .unwrap();
    paid(storage.charge(to_beto(0, called("Benno"))).await.unwrap());
    paid(storage.charge(to_beto(0, called("Beto"))).await.unwrap());
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn an_account_has_one_main_character(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    set_coins(fixture, 2, 0, 1_000).await;
    // Beto has a sister, one who was deleted and one who is hidden; he is the
    // main one.
    for query in [
        "INSERT INTO players (id, account_id, name, deletion, vocation, experience) \
         VALUES (901, 2, 'Berta', 0, 6, 100), (902, 2, 'Gone', 5, 1, 0), \
         (903, 2, 'Hilda', 0, 1, 0)",
        "INSERT INTO character_options (player_id, account_id, hidden, main) \
         VALUES (2, 2, 0, 1), (1, 1, 0, 1), (903, 2, 1, 0)",
    ] {
        let done = sqlx::query(query).execute(&fixture.website).await;
        done.unwrap();
    }
    let names = async || {
        let all = storage.siblings(2).await.unwrap();
        all.into_iter().map(|it| it.name).collect::<Vec<_>>()
    };
    let siblings = storage.siblings(2).await.unwrap();
    let berta = Sibling {
        name: "Berta".into(),
        vocation: 6,
        experience: 100,
    };
    assert_eq!(siblings, [berta]);

    let choose = |name: &str| {
        storage.charge(Bill {
            account: 2,
            character: 2,
            ..bill(250, Goods::Main(name.into()))
        })
    };
    // Not of the account, deleted, unknown, hidden, or already the main one:
    // free.
    for name in ["Ana", "Gone", "Nobody", "Hilda", "Beto"] {
        assert_eq!(choose(name).await.unwrap(), Charge::Gone, "{name}");
    }
    assert_eq!(storage.coins(2).await.unwrap(), coins(0, 1_000));

    // Asked twice at once, it is paid once.
    let (one, other) = tokio::join!(choose("Berta"), choose("Berta"));
    let answers = [one.unwrap(), other.unwrap()];
    assert!(answers.contains(&Charge::Gone), "{answers:?}");
    assert_eq!(storage.coins(2).await.unwrap(), coins(0, 750));
    assert_eq!(names().await, ["Beto"]);
    let options: Vec<(u32, u32, bool, bool)> = sqlx::query_as(
        "SELECT player_id, account_id, hidden, main FROM character_options ORDER BY player_id",
    )
    .fetch_all(&fixture.website)
    .await
    .unwrap();
    let expected = [
        (1, 1, false, true),
        (2, 2, false, false),
        (901, 2, false, true),
        (903, 2, true, false),
    ];
    assert_eq!(options, expected);
    for query in [
        "DELETE FROM players WHERE id IN (901, 902, 903)",
        "DELETE FROM character_options",
    ] {
        let done = sqlx::query(query).execute(&fixture.website).await;
        done.unwrap();
    }
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn accounts_become_friends_and_part(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    for query in [
        "INSERT INTO players (id, account_id, name, vocation, experience) \
         VALUES (901, 2, 'Berta', 6, 9000000), (902, 2, 'Shade', 1, 0)",
        "INSERT INTO character_options (player_id, account_id, hidden, main, hide_account) \
         VALUES (1, 1, 0, 1, 0), (2, 2, 0, 1, 0), (902, 2, 1, 0, 0)",
    ] {
        let done = sqlx::query(query).execute(&fixture.website).await;
        done.unwrap();
    }
    let act = async |account: u32, deed: Deed| {
        let by = (
            account,
            if account == 1 { "Ana" } else { "Bento" }.to_owned(),
        );
        storage.befriend(by, deed).await.unwrap()
    };
    let news = async |account, deed| act(account, deed).await.news.remove(0);
    let find = async |name: &str| match news(1, Deed::Search(name.into())).await {
        News::Found(found) => Some(*found),
        News::NobodyFound => None,
        other => panic!("{other:?}"),
    };
    let names = |found: &kinetix_db::Found| {
        let names = found.members.iter().map(|it| it.name.clone());
        names.collect::<Vec<_>>()
    };

    // A stranger sees the one it looked for and the main one, not the hidden.
    let found = find(" berta ").await.unwrap();
    assert_eq!((found.account, found.is_known), (2, false));
    assert_eq!(names(&found), ["Bento", "Berta"]);
    assert!(found.members[0].is_main && !found.members[1].is_main);
    assert_eq!(found.openness, Openness::default());
    assert_eq!(names(&find("Beto").await.unwrap()), ["Bento"]);
    assert!(find("Shade").await.is_none() && find("Nobody").await.is_none());

    // What makes no sense is refused and changes nothing.
    for deed in [
        Deed::Invite(1),
        Deed::Invite(77),
        Deed::Block(1),
        Deed::Accept(2, 9),
        Deed::Regroup(2, 0),
    ] {
        let answer = act(1, deed.clone()).await;
        assert!(matches!(answer.news[..], [News::Refused(_)]), "{deed:?}");
        assert!(answer.circles.is_empty() && answer.notice.is_none());
    }
    // Nobody becomes a friend without having been invited.
    let answer = act(1, Deed::Accept(2, 2)).await;
    assert_eq!(answer.news, [News::Invitations(Vec::new())]);
    assert_eq!(fixture.count("SELECT COUNT(*) FROM friendships").await, 0);

    // Who is blocked is not told so, and the other never hears of it.
    act(2, Deed::Block(1)).await;
    let answer = act(1, Deed::Invite(2)).await;
    assert_eq!(answer.notice, None);
    assert!(matches!(answer.news[..], [News::Invitations(_)]));
    let News::Blocked(blocked) = news(2, Deed::Unblock(1)).await else {
        panic!("not the list");
    };
    assert!(blocked.is_empty());

    let answer = act(1, Deed::Invite(2)).await;
    assert_eq!(answer.notice, Some(Notice::Invited(2)));
    let News::Invitations(waiting) = news(2, Deed::Invitations).await else {
        panic!("not the list");
    };
    let one = &waiting[0];
    assert_eq!((waiting.len(), one.is_received, one.account), (1, true, 1));
    assert_eq!((&*one.name, &*one.by), ("Ana", "Ana"));
    assert!(matches!(news(1, Deed::Invite(2)).await, News::Refused(_)));
    assert!(matches!(news(2, Deed::Invite(1)).await, News::Refused(_)));

    // Accepted twice at once, they are friends once.
    let (first, second) = tokio::join!(act(2, Deed::Accept(1, 3)), act(2, Deed::Accept(1, 3)));
    let notices = [first.notice, second.notice];
    assert!(
        notices.contains(&Some(Notice::Befriended(1))),
        "{notices:?}"
    );
    let rows: Vec<(u32, u32, u8)> = sqlx::query_as(
        "SELECT account_id, friend_id, in_group FROM friendships ORDER BY account_id",
    )
    .fetch_all(&fixture.game)
    .await
    .unwrap();
    assert_eq!(rows, [(1, 2, 2), (2, 1, 3)]);
    let left = "SELECT COUNT(*) FROM friendship_invitations";
    assert_eq!(fixture.count(left).await, 0);

    // A friend sees the whole account, and an account may show less.
    let found = find("Beto").await.unwrap();
    assert!(found.is_known && found.openness == Openness::FULL);
    assert_eq!(names(&found), ["Bento", "Berta"]);
    let hidden = Openness::default();
    let answer = act(2, Deed::SetRule(3, hidden)).await;
    assert_eq!(answer.circles[0].toward(1), hidden);
    assert_eq!(find("Beto").await.unwrap().openness, hidden);
    act(2, Deed::Regroup(1, 2)).await;
    assert_eq!(find("Beto").await.unwrap().openness, Openness::FULL);
    // The website may be told to keep secret whose a character is.
    let veil = "UPDATE character_options SET hide_account = 1 WHERE player_id = 2";
    sqlx::query(veil).execute(&fixture.website).await.unwrap();
    let found = find("Beto").await.unwrap();
    assert!(!found.openness.characters && !found.openness.account);
    assert_eq!(names(&found), ["Bento"]);

    let News::Badges(portrait) = news(2, Deed::ShowBadge(5, false)).await else {
        panic!("not the badges");
    };
    assert_eq!(portrait.hidden, [5]);

    // It is known when the character comes in, and ends for both.
    let ana = storage.load(pass(1)).await.unwrap();
    assert_eq!(ana.circle.friends, [(2, 2)]);
    storage.save(together(vec![save_of(&ana, true)]));
    let answer = act(1, Deed::Unfriend(2)).await;
    assert!(
        answer
            .circles
            .iter()
            .all(|circle| circle.friends.is_empty())
    );
    assert_eq!(fixture.count("SELECT COUNT(*) FROM friendships").await, 0);
    for query in [
        "DELETE FROM players WHERE id IN (901, 902)",
        "DELETE FROM character_options",
    ] {
        let done = sqlx::query(query).execute(&fixture.website).await;
        done.unwrap();
    }
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn coins_of_the_market_are_paid_once(fixture: &Fixture) {
    let Opened {
        storage,
        task,
        mut credited,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    set_coins(fixture, 1, 40, 100).await;
    set_coins(fixture, 2, 0, 0).await;
    let lines = storage.store_history(1, (0, 50)).await.unwrap().1;

    // The regular ones do not serve, and the history says nothing yet.
    let sale = |coins| Bill {
        price: Price {
            coins,
            only_transferable: true,
        },
        ..bill(coins, Goods::Market)
    };
    let short = storage.charge(sale(125)).await.unwrap();
    assert_eq!(short, Charge::TooFew(coins(40, 100)));
    let (number, left) = paid(storage.charge(sale(75)).await.unwrap());
    assert_eq!(left, coins(40, 25));
    assert_eq!(
        storage.store_history(1, (0, 50)).await.unwrap().1,
        lines,
        "nothing was sold yet"
    );

    // Ana offers 75 and sells 25 and then 25 to Beto, all saved along.
    let key = OfferKey {
        ends_at: 2_100_000_000,
        number: 1,
    };
    let offer = |amount| MarketOffer {
        key,
        by: Tenant {
            character: 1,
            account: 1,
            name: "Ana".into(),
        },
        sells: true,
        type_id: 22118,
        tier: 0,
        amount,
        price: 40_000,
        anonymous: false,
    };
    let payment = |account, credit, trade| CoinPayment {
        account,
        character: account,
        at: 2_000_000_000,
        credit,
        trade,
    };
    let trade = |coins, offer| {
        Some(CoinTrade {
            coins,
            price: 40_000,
            offer,
        })
    };
    let ana = storage.load(pass(1)).await.unwrap();
    let mut save = together(vec![save_of(&ana, false)]);
    save.characters[0].purchases = vec![number];
    save.market.offers = vec![(key, Some(offer(75)))];
    storage.save(save);
    for left in [50, 25] {
        let mut save = Save::default();
        save.market.offers = vec![(key, Some(offer(left)))];
        save.market.coins = vec![
            payment(1, 0, trade(-25, Some((key, left)))),
            payment(2, 25, trade(25, None)),
        ];
        storage.save(save);
    }
    assert_eq!(credited.recv().await, Some(2));
    // Read after both were written.
    storage.find("Ana".into()).await.unwrap();
    assert_eq!(storage.coins(1).await.unwrap(), coins(40, 25));
    assert_eq!(storage.coins(2).await.unwrap(), coins(0, 50));
    assert_eq!(storage.give_back(number).await, None, "it was delivered");

    let (page, total) = storage.store_history(1, (0, 2)).await.unwrap();
    assert_eq!(total, lines + 2);
    assert!(
        page.iter()
            .all(|line| line.description == "Transferred via the Market" && line.amount == -25)
    );
    let told = storage.coin_details(1, page[0].id).await.unwrap().unwrap();
    assert_eq!((&*told.character, told.price), ("Ana", 40_000));
    assert_eq!(told.trades, [(2_000_000_000, -25); 2]);
    assert_eq!(told.offer, Some((25, 25)));
    let (page, _) = storage.store_history(2, (0, 1)).await.unwrap();
    let told = storage.coin_details(2, page[0].id).await.unwrap().unwrap();
    assert_eq!(told.trades, [(2_000_000_000, 25)]);
    assert_eq!(told.offer, None);
    let foreign = storage.coin_details(1, page[0].id).await.unwrap();
    assert_eq!(foreign, None, "each one reads only its own");

    // It is cancelled just as the server falls, before the account is paid:
    // the next one pays it, and one for an account that is gone harms nobody.
    drop(storage);
    task.await.unwrap().unwrap();
    sqlx::query(
        "INSERT INTO market_coins (account_id, character_id, at, credit) \
         VALUES (99, 99, 0, 5), (1, 1, 0, 25)",
    )
    .execute(&fixture.game)
    .await
    .unwrap();
    for _ in 0..2 {
        let Opened {
            storage,
            task,
            sales,
            ..
        } = Storage::start(fixture.database().await).await.unwrap();
        assert_eq!(storage.coins(1).await.unwrap(), coins(40, 50));
        assert!(sales.iter().all(|(name, _)| !name.contains("Market")));
        drop(storage);
        task.await.unwrap().unwrap();
    }
    let open = "SELECT COUNT(*) FROM market_coins WHERE NOT is_paid";
    assert_eq!(fixture.count(open).await, 0);
}

async fn gifts_go_from_one_account_to_another(fixture: &Fixture) {
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    set_coins(fixture, 1, 100, 60).await;
    set_coins(fixture, 2, 0, 60).await;
    let gift = |from, name: &str, to: &str, coins| Gift {
        from: (from, name.into()),
        to: to.into(),
        coins,
    };
    let too_many = storage.gift(gift(1, "Ana", "Beto", 61)).await.unwrap();
    assert_eq!(too_many, GiftAnswer::TooFew(coins(100, 60)));
    let nobody = storage.gift(gift(1, "Ana", "Zé", 10)).await.unwrap();
    assert_eq!(nobody, GiftAnswer::Nobody);
    let own = storage.gift(gift(1, "Ana", "Eva", 10)).await.unwrap();
    assert_eq!(own, GiftAnswer::Oneself);
    // Both at once, again and again.
    let mut all = Vec::new();
    for _ in 0..10 {
        all.push(tokio::spawn(storage.gift(gift(1, "Ana", "Beto", 5))));
        all.push(tokio::spawn(storage.gift(gift(2, "Beto", "Ana", 4))));
    }
    for one in all {
        assert!(matches!(
            one.await.unwrap().unwrap(),
            GiftAnswer::Given { .. }
        ));
    }
    assert_eq!(storage.coins(1).await.unwrap(), coins(100, 50));
    assert_eq!(storage.coins(2).await.unwrap(), coins(0, 70));
    let (lines, _) = storage.store_history(2, (0, 50)).await.unwrap();
    let received = lines
        .iter()
        .filter(|line| line.description == "Ana transferred you this amount." && line.amount == 5);
    assert_eq!(received.count(), 10);
    drop(storage);
    task.await.unwrap().unwrap();
}

async fn a_crowd_comes_in_at_once(fixture: &Fixture) {
    const CROWD: std::ops::Range<u32> = 700..740;
    for id in CROWD {
        sqlx::query("INSERT INTO players (id, account_id, name) VALUES (?, ?, CONCAT('Crowd', ?))")
            .bind(id)
            .bind(id)
            .bind(id)
            .execute(&fixture.website)
            .await
            .unwrap();
    }
    let pass = |id| Pass {
        account: id,
        ..pass(id)
    };
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let loads: Vec<_> = CROWD.map(|id| storage.load(pass(id))).collect();
    let mut first = None;
    for (load, id) in loads.into_iter().zip(CROWD) {
        let character = load.await.unwrap();
        assert_eq!((character.id, character.items.len()), (id, 0));
        first.get_or_insert(character);
    }
    // A save asked between two reads is seen by the second.
    let mut first = first.unwrap();
    first.items.push(StoredItem {
        id: storage.first_item(),
        place: ItemPlace::Body(3),
        type_id: 2854,
        count: 1,
        attributes: None,
    });
    let before = storage.load(pass(701));
    storage.save(together(vec![save_of(&first, true)]));
    let after = storage.load(pass(700));
    assert_eq!(before.await.unwrap().items.len(), 0);
    assert_eq!(after.await.unwrap().items.len(), 1);
    drop(storage);
    task.await.unwrap().unwrap();
    let noted = "SELECT COUNT(*) FROM characters WHERE id >= 700 AND last_login_at IS NOT NULL";
    assert_eq!(
        fixture.count(noted).await,
        i64::try_from(CROWD.len()).unwrap()
    );
}

async fn only_the_latest_server_of_the_right_world_writes(fixture: &Fixture) {
    let Opened {
        storage: old,
        task: old_task,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    let mut ana = old.load(pass(1)).await.unwrap();
    let Opened {
        storage: new,
        task: _task,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    assert!(new.first_item() > old.first_item());
    ana.progress.position = Position::new(1, 1, 1);
    old.save(together(vec![save_of(&ana, true)]));
    assert!(matches!(
        old_task.await.unwrap(),
        Err(StorageError::Superseded)
    ));
    assert_ne!(
        new.load(pass(1)).await.unwrap().progress.position,
        ana.progress.position
    );

    let other = Database::from_pools(2, fixture.game.clone(), fixture.website.clone()).await;
    assert!(matches!(
        other,
        Err(OpenError::AnotherWorld { owner: 1, asked: 2 })
    ));
}

async fn only_the_right_session_opens_the_character(fixture: &Fixture) {
    let database = fixture.database().await;
    let run = async |sql: &'static str| {
        sqlx::query(sql).execute(&fixture.website).await.unwrap();
    };
    sqlx::query("INSERT INTO account_sessions VALUES (SHA2(?, 256), 1, ?)")
        .bind(TOKEN)
        .bind(NOW)
        .execute(&fixture.website)
        .await
        .unwrap();
    let home = "10.0.0.1".parse().unwrap();
    let login = |token, name, now| database.authorize(token, name, home, now);

    let fine = login(TOKEN, "Ana", NOW).await.unwrap();
    assert_eq!((fine.character, fine.account), (1, 1));
    assert_eq!(i64::from(fine.premium_until), NOW + 86_400);
    let expired = login(TOKEN, "Ana", NOW + 1).await;
    assert!(matches!(expired, Err(LoginError::InvalidSession)));
    let invented = login("another token", "Ana", NOW).await;
    assert!(matches!(invented, Err(LoginError::InvalidSession)));
    let other = login(TOKEN, "Beto", NOW).await;
    assert!(matches!(other, Err(LoginError::NoSuchCharacter)));
    run("INSERT INTO player_namelocks VALUES (1)").await;
    assert!(matches!(
        login(TOKEN, "Ana", NOW).await,
        Err(LoginError::NameLocked)
    ));
    run("DELETE FROM player_namelocks").await;

    let mut barred = Vec::new();
    for (sql, back) in [
        (
            "INSERT INTO account_bans VALUES (1, 'testing', 0, 0, 1)",
            "DELETE FROM account_bans",
        ),
        (
            "INSERT INTO account_freezes VALUES (1, 1, 'full', NULL)",
            "UPDATE account_freezes SET lifted_at = NOW()",
        ),
        // 10.0.0.1, as the website writes it.
        (
            "INSERT INTO ip_bans VALUES (16777226, 'a bot', 0, 0, 1)",
            "DELETE FROM ip_bans",
        ),
    ] {
        run(sql).await;
        match login(TOKEN, "Ana", NOW).await {
            Err(LoginError::Barred(bar)) => barred.push(bar),
            other => panic!("{sql}: {other:?}"),
        }
        run(back).await;
        login(TOKEN, "Ana", NOW).await.unwrap();
    }
    let reason = |reason: &str| reason.to_owned();
    let expected = [
        Bar::Account {
            reason: reason("testing"),
            until: 0,
        },
        Bar::Frozen,
        Bar::Address {
            reason: reason("a bot"),
            until: 0,
        },
    ];
    assert_eq!(barred, expected);
    // Who may play but not spend comes in, and so does the staff from
    // anywhere.
    run("INSERT INTO account_freezes VALUES (2, 1, 'economy', NULL)").await;
    run("INSERT INTO ip_bans VALUES (16777226, 'a bot', 0, 0, 1)").await;
    run("UPDATE accounts SET type = 4 WHERE id = 1").await;
    login(TOKEN, "Ana", NOW).await.unwrap();
    // A ban that is over keeps nobody out.
    run("INSERT INTO account_bans VALUES (1, 'testing', 0, 1700000000, 1)").await;
    login(TOKEN, "Ana", NOW).await.unwrap();
    run("DELETE FROM account_bans").await;
    run("DELETE FROM account_freezes").await;
    run("DELETE FROM ip_bans").await;
    run("UPDATE accounts SET type = 1 WHERE id = 1").await;
}

/// What the staff decides in the game holds for both the account and the
/// address, and who is in the game when the website decides is found.
async fn the_staff_bans_and_forgives(fixture: &Fixture) {
    let run = async |sql: &'static str| {
        sqlx::query(sql).execute(&fixture.website).await.unwrap();
    };
    let count = async |sql: &'static str| -> i64 {
        let count = sqlx::query_scalar(sql).fetch_one(&fixture.website);
        count.await.unwrap()
    };
    let Opened { storage, task, .. } = Storage::start(fixture.database().await).await.unwrap();
    let homes = ["10.0.0.200", "2001:db8::", "10.0.0.7"].map(|home| home.parse().unwrap());
    let ban = |name: &str, days, address| Ban {
        name: name.to_owned(),
        days,
        reason: "x".repeat(300),
        by: (2, 4),
        address,
    };
    let everyone = || Present {
        accounts: vec![1, 2],
        addresses: homes.to_vec(),
    };
    let nobody = Present::default();
    assert_eq!(storage.barred(everyone()).await.unwrap(), nobody);

    let unknown = storage.ban(ban("Zeca", 2, None)).await.unwrap();
    assert_eq!(unknown, Ruling::Nobody);
    run("UPDATE accounts SET type = 4 WHERE id = 1").await;
    let equal = storage.ban(ban("Ana", 2, None)).await.unwrap();
    assert_eq!(equal, Ruling::TooHigh);
    run("UPDATE accounts SET type = 3 WHERE id = 1").await;
    assert_eq!(count("SELECT COUNT(*) FROM account_bans").await, 0);

    // Another ban adds its days, as in the official game.
    let banned = |days| Ruling::Banned {
        account: 1,
        name: "Ana".to_owned(),
        days,
    };
    let first = storage.ban(ban("ana", 2, Some(homes[0]))).await.unwrap();
    assert_eq!(first, banned(2));
    let second = storage.ban(ban("Eva", 7, Some(homes[1]))).await.unwrap();
    let eva = Ruling::Banned {
        account: 1,
        name: "Eva".to_owned(),
        days: 9,
    };
    assert_eq!(second, eva);
    assert_eq!(count("SELECT COUNT(*) FROM account_ban_history").await, 1);
    let found = storage.barred(everyone()).await.unwrap();
    assert_eq!(found.accounts, [1]);
    assert!(found.addresses.len() == 2 && found.addresses.iter().all(|a| homes[..2].contains(a)));

    // Forgiven by the website, which knows nothing of the address.
    run("DELETE FROM account_bans").await;
    assert_eq!(storage.barred(everyone()).await.unwrap(), nobody);

    let for_good = storage.ban(ban("Ana", 0, None)).await.unwrap();
    assert_eq!(for_good, banned(0));
    let again = storage.ban(ban("Ana", 2, None)).await.unwrap();
    let name = "Ana".to_owned();
    assert_eq!(again, Ruling::BannedForGood { name });
    let pardon = async |name: &str| storage.pardon(name.to_owned()).await.unwrap();
    assert_eq!(pardon("Zeca").await, None);
    assert_eq!(pardon("Ana").await, Some(true));
    assert_eq!(pardon("Ana").await, Some(false));
    assert_eq!(storage.barred(everyone()).await.unwrap(), nobody);
    assert_eq!(count("SELECT COUNT(*) FROM account_ban_history").await, 2);

    // Decided by the website while they play; 10.0.0.7 as it writes it.
    run("INSERT INTO account_freezes VALUES (3, 1, 'economy', NULL), (4, 2, 'full', NULL)").await;
    run("INSERT INTO ip_bans VALUES (117440522, 'a bot', 0, 0, 1)").await;
    let found = storage.barred(everyone()).await.unwrap();
    assert_eq!(found.accounts, [2]);
    assert_eq!(found.addresses, [homes[2]]);

    // Who is frozen in any way neither spends nor gives.
    run("UPDATE accounts SET coins_transferable = 50 WHERE id = 1").await;
    assert_eq!(
        storage.charge(bill(10, Goods::InGame)).await.unwrap(),
        Charge::Frozen
    );
    let gift = Gift {
        from: (1, "Ana".to_owned()),
        to: "Beto".to_owned(),
        coins: 10,
    };
    assert_eq!(storage.gift(gift).await.unwrap(), GiftAnswer::Frozen);
    let kept = count("SELECT CAST(coins_transferable AS SIGNED) FROM accounts WHERE id = 1").await;
    assert_eq!(kept, 50);

    storage.note_deed(StaffDeed {
        character: 1,
        name: "Ana".to_owned(),
        words: "/ban Beto, 2, é".repeat(30),
        position: Position::new(100, 200, 7),
    });
    drop(storage);
    task.await.unwrap().unwrap();
    let noted = "SELECT COUNT(*) FROM staff_deeds WHERE character_id = 1 AND x = 100 \
                 AND CHAR_LENGTH(words) = 255";
    assert_eq!(fixture.count(noted).await, 1);
    run("DELETE FROM account_freezes").await;
    run("DELETE FROM ip_bans").await;
    run("DELETE FROM account_ban_history").await;
    run("UPDATE accounts SET type = 1, coins_transferable = 0 WHERE id = 1").await;
}

/// Converts a real database of a Canary server, and reads and saves everybody.
/// `KINETIX_TEST_COPY` names a copy of it on the test server, never the real
/// one, and `KINETIX_TEST_PYTHON` the Python to run the conversion with.
#[tokio::test]
#[ignore = "needs a copy of a real database"]
async fn converted_characters_are_whole() {
    let Ok(copy) = env::var("KINETIX_TEST_COPY") else {
        return;
    };
    let options: MySqlConnectOptions = env::var("KINETIX_TEST_DATABASE").unwrap().parse().unwrap();
    let server = MySqlPool::connect_with(options.clone()).await.unwrap();
    let game = format!("kinetix_test_real_{}", std::process::id());
    let sql = format!("CREATE DATABASE {game}");
    sqlx::query(AssertSqlSafe(sql))
        .execute(&server)
        .await
        .unwrap();
    let open = async || Fixture {
        game: MySqlPool::connect_with(options.clone().database(&game))
            .await
            .unwrap(),
        website: MySqlPool::connect_with(options.clone().database(&copy))
            .await
            .unwrap(),
    };
    // The tables have to be there, and nobody using them.
    let first = open().await;
    first.database().await;
    first.game.close().await;
    let root = concat!(env!("CARGO_MANIFEST_DIR"), "/../..");
    let done = std::process::Command::new(env::var("KINETIX_TEST_PYTHON").unwrap())
        .arg(format!("{root}/tools/tests/convert.py"))
        .args([&copy, &game])
        .status();
    assert!(done.unwrap().success());

    let fixture = open().await;
    let everyone: Vec<(i64, i64, String, i64)> = sqlx::query_as(
        "SELECT CAST(id AS SIGNED), CAST(account_id AS SIGNED), name, \
         (SELECT COUNT(*) FROM player_items WHERE player_id = players.id) \
         + (SELECT COUNT(*) FROM player_depotitems WHERE player_id = players.id) \
         + (SELECT COUNT(*) FROM player_inboxitems WHERE player_id = players.id) \
         + (SELECT COUNT(*) FROM player_rewards WHERE player_id = players.id) FROM players",
    )
    .fetch_all(&fixture.website)
    .await
    .unwrap();
    assert!(!everyone.is_empty());
    let Opened {
        storage,
        task: _task,
        data,
        estate,
        market,
        ..
    } = Storage::start(fixture.database().await).await.unwrap();
    println!("world: {} values", data.len());
    let (offers, deals) = (market.offers.len(), market.deals.len());
    println!("market: {offers} offers and {deals} deals");
    let furniture: usize = estate.houses.iter().map(|house| house.items.len()).sum();
    let owned = estate.houses.iter().filter(|it| it.record.owner.is_some());
    println!(
        "houses: {}, {} with an owner and {furniture} items",
        estate.houses.len(),
        owned.count()
    );
    for (id, account, name, items) in everyone {
        let pass = Pass {
            character: id.try_into().unwrap(),
            account: account.try_into().unwrap(),
            name,
            premium_until: 0,
            rank: 1,
            address: HOME,
        };
        let first = storage.load(pass.clone()).await.unwrap();
        assert_eq!(i64::try_from(first.items.len()).unwrap(), items, "{id}");
        storage.save(together(vec![CharacterSave {
            character: first.id,
            progress: first.progress.clone(),
            items: first.items.clone(),
            data: Vec::new(),
            purchases: Vec::new(),
            homecoming: None,
            leaving: true,
        }]));
        let again = storage.load(pass).await.unwrap();
        assert_eq!(again.progress, first.progress);
        assert_eq!((&again.items, &again.data), (&first.items, &first.data));
        println!("character {id}: {items} items, {} values", first.data.len());
    }
}

async fn who_comes_back_is_welcomed_once(fixture: &Fixture) {
    const DAY: u64 = 86_400;
    let start = async |days| {
        let database = fixture.database().await.welcoming_after(days);
        let Opened { storage, task, .. } = Storage::start(database).await.unwrap();
        (storage, task)
    };
    // Days since the account of a character was last here, everywhere.
    let leave = async |account: u32, days: u32| {
        sqlx::query(
            "UPDATE characters SET last_login_at = UTC_TIMESTAMP() - INTERVAL ? DAY, \
             last_logout_at = NULL WHERE account_id = ?",
        )
        .bind(days)
        .bind(account)
        .execute(&fixture.game)
        .await
        .unwrap();
        sqlx::query(
            "UPDATE players SET lastlogin = UNIX_TIMESTAMP() - ? * 86400, lastlogout = 0 \
             WHERE account_id = ?",
        )
        .bind(days)
        .bind(account)
        .execute(&fixture.website)
        .await
        .unwrap();
    };
    let premium = async || -> (i64, i32) {
        sqlx::query_as(
            "SELECT CAST(lastday AS SIGNED) - UNIX_TIMESTAMP(), premdays_purchased \
             FROM accounts WHERE id = 2",
        )
        .fetch_one(&fixture.website)
        .await
        .unwrap()
    };
    let is_about = |seconds: i64, days: u64| {
        let wanted = i64::try_from(days * DAY).unwrap();
        (wanted - 60..=wanted).contains(&seconds)
    };
    let clear =
        "UPDATE accounts SET lastday = 0, premdays = 0, premdays_purchased = 0 WHERE id = 2";
    sqlx::query(clear).execute(&fixture.website).await.unwrap();

    // Turned off, or not away for long enough.
    leave(2, 400).await;
    let (storage, task) = start(0).await;
    assert_eq!(storage.load(pass(2)).await.unwrap().homecoming, None);
    drop(storage);
    task.await.unwrap().unwrap();
    leave(2, 179).await;
    let (storage, task) = start(180).await;
    assert_eq!(storage.load(pass(2)).await.unwrap().homecoming, None);
    drop(storage);
    task.await.unwrap().unwrap();
    // Seen lately on the website only.
    leave(2, 400).await;
    let lately = "UPDATE players SET lastlogout = UNIX_TIMESTAMP() - 9 WHERE id = 2";
    sqlx::query(lately).execute(&fixture.website).await.unwrap();
    let (storage, task) = start(180).await;
    assert_eq!(storage.load(pass(2)).await.unwrap().homecoming, None);
    assert!(premium().await.0 < 0);

    leave(2, 181).await;
    let beto = storage.load(pass(2)).await.unwrap();
    let gift = beto.homecoming.unwrap();
    let (left, bought) = premium().await;
    assert!(is_about(left, 7) && bought == 0, "{left} {bought}");
    let ends: u32 = sqlx::query_scalar("SELECT lastday FROM accounts WHERE id = 2")
        .fetch_one(&fixture.website)
        .await
        .unwrap();
    assert_eq!(beto.premium_until, ends);
    drop(storage);
    task.await.unwrap().unwrap();

    // The server fell before the character was saved: it gets its part again,
    // and the account nothing more.
    let (storage, task) = start(180).await;
    let again = storage.load(pass(2)).await.unwrap();
    assert_eq!(again.homecoming, Some(gift));
    assert!(is_about(premium().await.0, 7));
    let mut save = save_of(&again, true);
    save.homecoming = again.homecoming;
    storage.save(together(vec![save]));
    // Even if its last visit was not noted.
    storage.load(pass(2)).await.unwrap();
    leave(2, 400).await;
    assert_eq!(storage.load(pass(2)).await.unwrap().homecoming, None);
    assert!(is_about(premium().await.0, 7));
    assert_eq!(fixture.count("SELECT COUNT(*) FROM returns").await, 1);

    // Much later it may come back once more, on top of what is left.
    sqlx::query("UPDATE returns SET at = at - 200 * 86400")
        .execute(&fixture.game)
        .await
        .unwrap();
    leave(2, 200).await;
    let later = storage.load(pass(2)).await.unwrap().homecoming;
    assert!(later.is_some_and(|later| later != gift));
    assert!(is_about(premium().await.0, 14));

    // Another character of an account that is welcomed gets nothing.
    leave(1, 300).await;
    assert!(storage.load(pass(1)).await.unwrap().homecoming.is_some());
    assert_eq!(storage.load(pass(5)).await.unwrap().homecoming, None);

    // Who never played is new.
    sqlx::query("DELETE FROM returns")
        .execute(&fixture.game)
        .await
        .unwrap();
    leave(2, 0).await;
    let never = "UPDATE characters SET last_login_at = NULL WHERE account_id = 2";
    sqlx::query(never).execute(&fixture.game).await.unwrap();
    let never = "UPDATE players SET lastlogin = 0 WHERE account_id = 2";
    sqlx::query(never).execute(&fixture.website).await.unwrap();
    assert_eq!(storage.load(pass(2)).await.unwrap().homecoming, None);
    drop(storage);
    task.await.unwrap().unwrap();
}
