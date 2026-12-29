-- Four characters who already played, with a house, two guilds and the market.
-- The conversion of tools/tests/canary.sql has to give the same.
INSERT INTO characters (id, account_id, name, sex, vocation, town_id, experience, health, mana, soul,
  stamina_minutes, offline_training_seconds, x, y, z, look, look_head, look_body, look_legs, look_feet, look_addons,
  last_login_at, last_logout_at, charm_points, charm_echoes, charm_expansion, prey_cards, third_prey, boss_one,
  boss_removals, loot_to_backpack, dust, dust_limit, wheel_scrolls, wheel_began, gift_left) VALUES
  (1, 1, 'Ana', 1, 4, 8, 4200, 185, 90, 100, 2520, 43200, 32369, 32241, 7, 131, 1, 2, 3, 4, 0, '2023-11-14 22:13:20', '2023-11-14 22:15:00', 900, 100, 1, 7, 1, 300, 2, 1, 90, 140, 2, 1, 600),
  (2, 2, 'Beto', 1, 4, 8, 4200, 185, 90, 100, 2520, 43200, 32369, 32241, 7, 131, 1, 2, 3, 4, 0, '2023-11-14 22:13:20', '2023-11-14 22:15:00', 0, 0, 0, 7, 0, 0, 0, 1, 90, 140, 0, 0, 0),
  (5, 1, 'Eva', 1, 4, 8, 4200, 185, 90, 100, 2520, 43200, 32369, 32241, 7, 131, 1, 2, 3, 4, 0, '2023-11-14 22:13:20', '2023-11-14 22:15:00', 0, 0, 0, 7, 0, 0, 0, 1, 90, 140, 0, 0, 0),
  (6, 1, 'Davi', 1, 4, 8, 4200, 185, 90, 100, 2520, 43200, 32369, 32241, 7, 131, 1, 2, 3, 4, 0, '2023-11-14 22:13:20', '2023-11-14 22:15:00', 0, 0, 0, 7, 0, 0, 0, 1, 90, 140, 0, 0, 0);
INSERT INTO guilds (id, name, motto, bank, founded_at) VALUES
  (1, 'Knights', 'Hail!', 900, '2023-11-14 22:13:20'),
  (2, 'Mages', '', 0, '2023-11-14 22:13:20');
INSERT INTO guild_ranks (id, guild_id, name, level) VALUES
  (1, 1, 'Boss', 3),
  (2, 1, 'Second', 2),
  (3, 1, 'Member', 1),
  (4, 2, 'Member', 1);
INSERT INTO guild_wars (id, guild_id, enemy_id, guild_name, enemy_name, is_accepted, started_at, kill_limit) VALUES
  (1, 1, 2, 'Knights', 'Mages', 1, '2023-11-14 22:13:20', 2);
INSERT INTO houses (id, owner_id, paid_until, guests, subowners, due, offer_by, offer_price, offer_limit,
  offer_accepted) VALUES
  (1, 5, 1900000000, 'Beto', 'Davi', 0, NULL, 0, 0, 0),
  (2, NULL, 0, '', '', 1800009999, 6, 50, 200, 1),
  (3, NULL, 0, '', '', 0, NULL, 0, 0, 0),
  (4, NULL, 0, '', '', 0, NULL, 0, 0, 0);
INSERT INTO character_banks (character_id, balance) VALUES
  (1, 7),
  (2, 7),
  (5, 7),
  (6, 7);
INSERT INTO character_blessings (character_id, blessing, amount) VALUES
  (1, 1, 1),
  (1, 3, 2),
  (1, 8, 1),
  (2, 1, 1),
  (2, 3, 2),
  (2, 8, 1),
  (5, 1, 1),
  (5, 3, 2),
  (5, 8, 1),
  (6, 1, 1),
  (6, 3, 2),
  (6, 8, 1);
INSERT INTO character_charms (character_id, charm, tier, race) VALUES
  (1, 0, 2, 21);
INSERT INTO character_companions (character_id, kind, companion) VALUES
  (1, 1, 1),
  (1, 1, 3);
INSERT INTO character_data (character_id, name, `value`) VALUES
  (1, 'boss.cooldown', '150'),
  (1, 'spell.light healing', '1'),
  (1, 'storage.30001', '2'),
  (2, 'storage.30001', '-1');
INSERT INTO character_falls (character_id, position, fell_at, level, fell_by) VALUES
  (1, 0, UNIX_TIMESTAMP() - 60, 40, 'a rat and by Beto'),
  (2, 0, UNIX_TIMESTAMP() - 90, 50, 'Ana');
INSERT INTO character_gems (character_id, number, quality, first_mod, second_mod, supreme_mod, is_locked, vessel) VALUES
  (1, 1, 1, 5, 7, 0, 1, 2);
INSERT INTO character_hunts (character_id, race, kills, tracked, mastered, warden) VALUES
  (1, 21, 40, 1, 1, 1),
  (1, 34, 0, 0, 0, 1),
  (1, 39, 0, 0, 1, 0),
  (1, 300, 7, 1, 0, 0);
INSERT INTO character_kills (character_id, position, killed_at) VALUES
  (1, 0, 1799999000),
  (1, 1, 1799999000);
INSERT INTO character_mods (character_id, is_supreme, number, grade) VALUES
  (1, 0, 31, 2);
INSERT INTO character_outfits (character_id, look, addons) VALUES
  (1, 131, 3);
INSERT INTO character_preys (character_id, slot, race, bonus, stars, seconds, renewal, free_at, choices) VALUES
  (1, 0, 21, 2, 9, 3600, 1, 1795943100, ''),
  (1, 1, 0, 0, 0, 0, 0, 0, ''),
  (1, 2, 0, 0, 0, 0, 0, 0, X'15001600');
INSERT INTO character_skills (character_id, skill, level, tries) VALUES
  (1, 0, 5, 0),
  (2, 0, 5, 0),
  (5, 0, 5, 0),
  (6, 0, 5, 0),
  (1, 1, 10, 0),
  (2, 1, 10, 0),
  (5, 1, 10, 0),
  (6, 1, 10, 0),
  (1, 2, 10, 0),
  (2, 2, 10, 0),
  (5, 2, 10, 0),
  (6, 2, 10, 0),
  (1, 3, 80, 7),
  (2, 3, 80, 7),
  (5, 3, 80, 7),
  (6, 3, 80, 7),
  (1, 4, 10, 0),
  (2, 4, 10, 0),
  (5, 4, 10, 0),
  (6, 4, 10, 0),
  (1, 5, 10, 0),
  (2, 5, 10, 0),
  (5, 5, 10, 0),
  (6, 5, 10, 0),
  (1, 6, 10, 0),
  (2, 6, 10, 0),
  (5, 6, 10, 0),
  (6, 6, 10, 0),
  (1, 7, 12, 0),
  (2, 7, 12, 0),
  (5, 7, 12, 0),
  (6, 7, 12, 0);
INSERT INTO character_skulls (character_id, skull, ends_at) VALUES
  (1, 4, 1900000000),
  (2, 4, 1900000000),
  (5, 4, 1900000000),
  (6, 4, 1900000000);
INSERT INTO character_stash (character_id, type_id, amount) VALUES
  (1, 236, 3),
  (1, 3031, 70000);
INSERT INTO character_victims (character_id, position, killed_at, name, fair) VALUES
  (1, 0, UNIX_TIMESTAMP() - 90, 'Beto', 0),
  (2, 0, UNIX_TIMESTAMP() - 60, 'Ana', 0);
INSERT INTO character_weapons (character_id, type_id, experience) VALUES
  (1, 3264, 90000);
INSERT INTO character_weapon_perks (character_id, type_id, level, place, shape, shape_rank) VALUES
  (1, 3264, 0, 1, 0, 0),
  (1, 3264, 1, 3, 285, 4);
INSERT INTO character_wheel (character_id, slice, points) VALUES
  (1, 15, 50),
  (1, 22, 10);
INSERT INTO guild_invitations (character_id, guild_id) VALUES
  (5, 1);
INSERT INTO guild_members (character_id, guild_id, rank_id, nick) VALUES
  (1, 1, 1, 'Chief'),
  (2, 2, 4, ''),
  (6, 1, 3, '');
INSERT INTO guild_war_kills (war_id, guild_id, killer, victim, killed_at) VALUES
  (1, 1, 'Ana', 'Beto', '2023-11-14 22:21:40');
INSERT INTO house_doors (house_id, door, guests) VALUES
  (1, 2, 'Ana');
INSERT INTO items (id, character_id, house_id, container_id, kept_in, position, type_id, count, attributes, x, y, z) VALUES
  (17, NULL, 1, NULL, NULL, 0, 3264, 1, NULL, 10, 20, 7),
  (18, NULL, 1, NULL, NULL, -1, 2854, 1, NULL, 10, 20, 7),
  (19, NULL, 1, 18, NULL, 0, 3031, 5, NULL, NULL, NULL, NULL),
  (1, 1, NULL, NULL, NULL, 3, 2854, 1, '{"open_window": 1, "loot_categories": 2147483648, "obtain_categories": 2147483648}', NULL, NULL, NULL),
  (2, 1, NULL, NULL, NULL, 6, 3264, 1, NULL, NULL, NULL, NULL),
  (3, 1, NULL, 1, NULL, -1, 3031, 100, NULL, NULL, NULL, NULL),
  (4, 1, NULL, 1, NULL, 0, 2853, 1, NULL, NULL, NULL, NULL),
  (5, 1, NULL, 4, NULL, 0, 35283, 1755, NULL, NULL, NULL, NULL),
  (6, 1, NULL, NULL, 4, 0, 2853, 1, NULL, NULL, NULL, NULL),
  (7, 1, NULL, 6, NULL, 0, 3031, 7, NULL, NULL, NULL, NULL),
  (8, 1, NULL, NULL, 20, 0, 3265, 1, NULL, NULL, NULL, NULL),
  (9, 1, NULL, NULL, 100, -2, 3504, 1, NULL, NULL, NULL, NULL),
  (10, 1, NULL, NULL, 100, -1, 29432, 1, '{"hireling.look": 4831905513985, "hireling.male": false, "hireling.name": "Rosa"}', NULL, NULL, NULL),
  (11, 1, NULL, NULL, 100, 0, 29432, 1, '{"hireling.look": 584115552256, "hireling.male": true, "hireling.name": "Otto"}', NULL, NULL, NULL),
  (12, 2, NULL, NULL, NULL, 3, 2854, 1, NULL, NULL, NULL, NULL),
  (13, 2, NULL, NULL, 100, 0, 29432, 1, '{"hireling.look": 4758823763968, "hireling.male": true, "hireling.name": "Ivo"}', NULL, NULL, NULL),
  (14, 5, NULL, NULL, NULL, 3, 2854, 1, NULL, NULL, NULL, NULL),
  (15, 6, NULL, NULL, NULL, 3, 2854, 1, NULL, NULL, NULL, NULL),
  (16, 6, NULL, NULL, NULL, 6, 3264, 1, NULL, NULL, NULL, NULL);
INSERT INTO market_deals (character_id, at, sells, type_id, tier, amount, price, ended) VALUES
  (1, UNIX_TIMESTAMP() - 60, 1, 3031, 0, 9, 4, 2),
  (6, UNIX_TIMESTAMP() - 60, 0, 3031, 0, 9, 4, 3);
INSERT INTO market_offers (ends_at, number, character_id, sells, type_id, tier, amount, price, anonymous) VALUES
  (1802592000, 1, 5, 1, 3031, 0, 50, 5, 0),
  (1802592000, 2, 6, 0, 3264, 2, 1, 999999999999, 1);
INSERT INTO world_data (name, `value`) VALUES
  ('raids.rats.done', 'true'),
  ('storage.14110', '1795943100');
INSERT INTO account_friends (account_id, character_id, name, description, icon, notify) VALUES
  (1, 2, 'Beto', 'owes me', 3, 1);
