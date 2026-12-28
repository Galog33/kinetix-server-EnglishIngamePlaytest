-- A small database of a Canary server, to try the conversion on.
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
  skull TINYINT DEFAULT 4, skulltime BIGINT DEFAULT 1900000000,
  blessings1 TINYINT DEFAULT 1, blessings2 TINYINT DEFAULT 0, blessings3 TINYINT DEFAULT 2, blessings4 TINYINT DEFAULT 0,
  blessings5 TINYINT DEFAULT 0, blessings6 TINYINT DEFAULT 0, blessings7 TINYINT DEFAULT 0, blessings8 TINYINT DEFAULT 1);
ALTER TABLE players ADD COLUMN group_id INT NOT NULL DEFAULT 1, ADD COLUMN quickloot_fallback TINYINT(1) DEFAULT 1;
CREATE TABLE player_deaths (player_id INT, time BIGINT UNSIGNED, level INT, killed_by VARCHAR(255), is_player TINYINT(1),
  mostdamage_by VARCHAR(100), mostdamage_is_player TINYINT(1), unjustified TINYINT(1), mostdamage_unjustified TINYINT(1));
INSERT INTO player_deaths VALUES (1, UNIX_TIMESTAMP() - 60, 40, 'a rat', 0, 'Beto', 1, 0, 1),
  (1, 5, 8, 'a troll', 0, 'a troll', 0, 0, 0), (2, UNIX_TIMESTAMP() - 90, 50, 'Ana', 1, 'Ana', 1, 1, 1);
CREATE TABLE account_viplist (account_id INT, player_id INT, description VARCHAR(128), icon TINYINT UNSIGNED, notify TINYINT(1));
CREATE TABLE account_vipgroups (id INT, account_id INT, name VARCHAR(128), customizable TINYINT(1));
CREATE TABLE account_vipgrouplist (account_id INT, player_id INT, vipgroup_id INT);
INSERT INTO account_viplist VALUES (1, 2, 'owes me', 3, 1);
CREATE TABLE player_kills (player_id INT, time BIGINT UNSIGNED, target INT, unavenged TINYINT DEFAULT 0);
INSERT INTO player_kills (player_id, time, target) VALUES (1, 1799999000, 2), (1, 1799999000, 3);
CREATE TABLE player_items (player_id INT, pid INT, sid INT, itemtype INT, count INT, attributes BLOB NOT NULL,
  PRIMARY KEY (player_id, pid, sid));
CREATE TABLE player_depotitems LIKE player_items;
CREATE TABLE player_inboxitems LIKE player_items;
CREATE TABLE player_rewards LIKE player_items;
CREATE TABLE player_stash (player_id INT, item_id INT, item_count INT, PRIMARY KEY (player_id, item_id));
INSERT INTO player_stash VALUES (1, 3031, 70000), (1, 236, 3);
INSERT INTO player_depotitems VALUES (1, 4, 101, 2853, 1, ''), (1, 101, 102, 3031, 7, X'0F07'), (1, 0, 103, 3265, 1, '');
INSERT INTO player_inboxitems VALUES (1, 0, 101, 3504, 1, ''),
  (1, 0, 102, 29432, 1, X'2501000000000000000800486972656C696E67020700000000000000');
CREATE TABLE player_hirelings (id INT PRIMARY KEY, player_id INT, name VARCHAR(255), active TINYINT UNSIGNED, sex TINYINT UNSIGNED,
  posx INT, posy INT, posz INT, lookbody INT, lookfeet INT, lookhead INT, looklegs INT, looktype INT);
-- One in its lamp, one that was out, and one of somebody else.
INSERT INTO player_hirelings VALUES (7, 1, 'Rosa', 0, 2, 0, 0, 0, 2, 4, 1, 3, 1125), (8, 1, 'Otto', 1, 1, 9, 9, 7, 0, 0, 0, 0, 136),
  (9, 2, 'Ivo', 1, 1, 0, 0, 0, 0, 0, 0, 0, 1108);
CREATE TABLE player_storage (player_id INT, `key` INT UNSIGNED, value INT, PRIMARY KEY (player_id, `key`));
CREATE TABLE global_storage (`key` VARCHAR(32), value TEXT);
CREATE TABLE kv_store (key_name VARCHAR(191) PRIMARY KEY, timestamp BIGINT, value LONGBLOB);
CREATE TABLE player_charms (player_id INT, max_charm_points SMALLINT, max_minor_charm_echoes SMALLINT,
  charm_expansion BOOLEAN, charms BLOB, `tracker list` BLOB);
ALTER TABLE players ADD COLUMN prey_wildcard BIGINT NOT NULL DEFAULT 7,
  ADD COLUMN task_points BIGINT NOT NULL DEFAULT 0,
  ADD COLUMN forge_dusts BIGINT NOT NULL DEFAULT 90, ADD COLUMN forge_dust_level BIGINT NOT NULL DEFAULT 121,
  ADD COLUMN animus_mastery MEDIUMBLOB DEFAULT NULL;
CREATE TABLE player_prey (player_id INT, slot TINYINT(1), state TINYINT(1), raceid VARCHAR(250), `option` TINYINT(1),
  bonus_type TINYINT(1), bonus_rarity TINYINT(1), bonus_percentage VARCHAR(250), bonus_time VARCHAR(250), free_reroll BIGINT, monster_list BLOB);
INSERT INTO player_prey VALUES (1, 0, 2, '21', 1, 2, 9, '37', '3600', 1795943100000, NULL), (1, 2, 3, '0', 0, 4, 1, '5', '0', 0, X'15001600');
CREATE TABLE player_bosstiary (player_id INT, bossIdSlotOne INT, bossIdSlotTwo INT, removeTimes INT, tracker BLOB);
INSERT INTO player_bosstiary VALUES (1, 300, 0, 3, X'2C01');
INSERT INTO player_charms VALUES (1, 900, 250, TRUE, X'150002000000000000', X'1500FF00');
INSERT INTO player_storage VALUES (1, 61305021, 40), (1, 61305300, 7), (1, 30001, 2), (2, 30001, -1), (1, 10001001, 8585219), (1, 10002001, 5);
INSERT INTO global_storage VALUES ('14110', '1795943100');
INSERT INTO kv_store VALUES ('player.1.boss.cooldown', 0, X'109601'), ('player.10.boss.cooldown', 0, X'1001'),
  ('raids.rats.done', 0, X'3001'), ('migrations.old', 0, X'3001');
CREATE TABLE guilds (id INT PRIMARY KEY, name VARCHAR(255), creationdata INT, motd VARCHAR(255), balance BIGINT UNSIGNED);
CREATE TABLE guild_ranks (id INT PRIMARY KEY, guild_id INT, name VARCHAR(255), level INT);
CREATE TABLE guild_membership (player_id INT PRIMARY KEY, guild_id INT, rank_id INT, nick VARCHAR(15));
CREATE TABLE guild_invites (player_id INT, guild_id INT);
CREATE TABLE guild_wars (id INT PRIMARY KEY, guild1 INT, guild2 INT, status TINYINT UNSIGNED, started BIGINT, ended BIGINT,
  frags_limit SMALLINT UNSIGNED);
CREATE TABLE guildwar_kills (killer VARCHAR(50), target VARCHAR(50), killerguild INT, warid INT, time BIGINT);
INSERT INTO guilds VALUES (1, 'Knights', 1700000000, 'Hail!', 900), (2, 'Mages', 1700000000, '', 0);
INSERT INTO guild_ranks VALUES (1, 1, 'Boss', 3), (2, 1, 'Second', 2), (3, 1, 'Member', 1), (4, 2, 'Member', 1);
INSERT INTO guild_membership VALUES (1, 1, 1, 'Chief'), (2, 2, 4, ''), (6, 1, 3, '');
INSERT INTO guild_invites VALUES (5, 1);
INSERT INTO guild_wars VALUES (1, 1, 2, 1, 1700000000, 0, 2), (2, 2, 1, 4, 1600000000, 1600000100, 9);
INSERT INTO guildwar_kills VALUES ('Ana', 'Beto', 1, 1, 1700000500), ('Beto', 'Ana', 2, 2, 1600000050);
CREATE TABLE houses (id INT PRIMARY KEY, owner INT, paid INT UNSIGNED DEFAULT 0, warnings INT DEFAULT 0, guildid INT,
  bidder INT DEFAULT 0, highest_bid BIGINT UNSIGNED DEFAULT 0, internal_bid BIGINT UNSIGNED DEFAULT 0,
  bid_end_date INT DEFAULT 0, state SMALLINT UNSIGNED DEFAULT 0, transfer_status TINYINT(1) DEFAULT 0, bid_guild INT UNSIGNED DEFAULT 0);
CREATE TABLE house_lists (house_id INT, listid INT, version BIGINT DEFAULT 0, list TEXT, PRIMARY KEY (house_id, listid));
CREATE TABLE tile_store (house_id INT, data LONGBLOB);
INSERT INTO houses (id, owner, paid, state) VALUES (1, 5, 1900000000, 2);
INSERT INTO houses (id, owner, bidder, highest_bid, internal_bid, bid_end_date) VALUES (2, 0, 6, 50, 200, 1800009999);
INSERT INTO houses (id, owner) VALUES (3, 99), (4, 0);
INSERT INTO house_lists (house_id, listid, list) VALUES (1, 256, 'Beto'), (1, 257, 'Davi'), (1, 2, 'Ana'), (4, 256, 'x');
-- A bag with 5 coins under a sword, and one coin in a house of nobody.
INSERT INTO tile_store VALUES (1, X'0A0014000702000000C00C00260B1701000000D70B0F050000'), (4, X'0A0014000701000000D70B0F0500');
CREATE TABLE market_offers (id INT AUTO_INCREMENT PRIMARY KEY, player_id INT, sale TINYINT(1), itemtype INT UNSIGNED,
  amount SMALLINT UNSIGNED, created BIGINT UNSIGNED, anonymous TINYINT(1), price BIGINT UNSIGNED, tier TINYINT UNSIGNED);
CREATE TABLE market_history (id INT AUTO_INCREMENT PRIMARY KEY, player_id INT, sale TINYINT(1), itemtype INT UNSIGNED,
  amount SMALLINT UNSIGNED, price BIGINT UNSIGNED, expires_at BIGINT UNSIGNED, inserted BIGINT UNSIGNED,
  state TINYINT(1) UNSIGNED, tier TINYINT UNSIGNED);
INSERT INTO market_offers (player_id, sale, itemtype, amount, created, anonymous, price, tier) VALUES
  (5, 1, 3031, 50, 1800000000, 0, 5, 0), (6, 0, 3264, 1, 1800000000, 1, 999999999999, 2), (99, 1, 3031, 1, 1800000000, 0, 1, 0);
INSERT INTO market_history (player_id, sale, itemtype, amount, price, expires_at, inserted, state, tier) VALUES
  (1, 1, 3031, 9, 4, 0, UNIX_TIMESTAMP() - 60, 3, 0), (6, 0, 3031, 9, 4, 0, UNIX_TIMESTAMP() - 60, 255, 0),
  (1, 1, 3031, 9, 4, 0, 1000, 3, 0);
CREATE TABLE player_wheeldata (player_id INT PRIMARY KEY, slot BLOB NOT NULL);
INSERT INTO player_wheeldata VALUES (1, X'0F3200160A00010000');
INSERT INTO player_storage VALUES (1, 43200, 600);
INSERT INTO kv_store VALUES ('player.1.echo-wardens-defeated', 0, X'2A140A080A023231120230010A080A02333412023001'),
  ('player.1.wheel-of-destiny.scrolls.basic', 0, X'3001'),
  ('player.1.wheel-of-destiny.gems.initialGems', 0, X'3001'), ('player.1.wheel-of-destiny.gems.Lesser.31.grade', 0, X'1002'),
  ('player.1.wheel-of-destiny.gems.active.vessel1', 0, X'0A026232'),
  ('player.1.wheel-of-destiny.gems.revealed.b2', 0, X'2A7E0A0C0A047575696412040A0262320A0C0A066C6F636B6564120230010A0E0A08616666696E697479120210020A0D0A077175616C697479120210010A140A0E62617369634D6F64696669657231120210050A140A0E62617369634D6F64696669657232120210070A150A0F73757072656D654D6F64696669657212021009');
INSERT INTO kv_store VALUES ('player.1.weapon-proficiency.3264', 0, X'2A84020A120A0A657870657269656E636512041090BF050A0E0A086D61737465726564120230000A5F0A057065726B73125622540A282A260A0B0A05696E646578120210030A0A0A0474797065120210040A0B0A056C6576656C120210010A282A260A0B0A05696E646578120210010A0A0A0474797065120210040A0B0A056C6576656C120210000A7D0A06736861706564127322710A372A350A0B0A056C6576656C120210010A0B0A05696E646578120210030A0D0A066F7074696F6E1203109D020A0A0A0472616E6B120210040A362A340A0B0A056C6576656C120210020A0B0A05696E646578120210000A0C0A066F7074696F6E120210090A0A0A0472616E6B12021001'),
  ('player.1.weapon-proficiency.none', 0, X'1001');
CREATE TABLE player_spells (player_id INT, name VARCHAR(255));
INSERT INTO player_spells VALUES (1, 'Light Healing'), (1, 'light healing');
INSERT INTO accounts (id, lastday) VALUES (1, 1800086400), (2, 0);
INSERT INTO players (id, account_id, name) VALUES (1, 1, 'Ana'), (2, 2, 'Beto'), (3, 1, 'Orphan'), (4, 1, 'Broken'),
  (5, 1, 'Eva'), (6, 1, 'Davi');
UPDATE players SET animus_mastery = X'03007261740B00647261676F6E206C6F7264' WHERE id = 1;
INSERT INTO player_items VALUES
  (1, 3, 101, 2854, 1, X'240126000000802C00000080'), (1, 6, 102, 3264, 1, ''),
  (1, 101, 103, 3031, 100, X'0F64'), (1, 101, 104, 2853, 1, ''), (1, 104, 105, 35283, 1755, X'16DB06'),
  (5, 3, 101, 2854, 1, ''), (6, 3, 101, 2854, 1, ''), (6, 6, 102, 3264, 1, ''),
  (2, 3, 101, 2854, 1, ''),
  (3, 3, 101, 2854, 1, ''), (3, 150, 102, 3031, 5, X'0F05'),
  (4, 3, 101, 2854, 1, X'C8');
