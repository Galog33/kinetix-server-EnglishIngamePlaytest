-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of the druid. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Chill Out", {
	id = 173, words = "exevo infir frigo hur", group = "attack",
	vocations = { "druid" }, level = 1, mana = 8,
	cooldown = 4,
	aim = "ahead", range = 1, area = areas.wave3,
	element = "ice", effect = "ice area",
	damage = { magic_power = 10, spread = 0.33 },
})

spell("Mud Attack", {
	id = 172, words = "exori infir tera", group = "attack",
	vocations = { "druid" }, level = 1, mana = 6,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "earth", effect = "biting plant", missile = "small earth",
	damage = { magic = { 0.4, 0.7 }, plus = { 3, 5 } },
})

spell("Physical Strike", {
	id = 148, words = "exori moe ico", group = "attack",
	vocations = { "druid" }, level = 16, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "physical", effect = "explosion", missile = "explosion",
	damage = { magic_power = 50, spread = 0.22 },
})

spell("Ice Wave", {
	id = 121, words = "exevo frigo hur", group = "attack",
	vocations = { "druid" }, level = 18, mana = 25,
	cooldown = 4,
	aim = "ahead", area = areas.wave3,
	element = "ice", effect = "ice area",
	damage = { magic = { 0.81, 2 }, plus = { 4, 12 } },
})

spell("Terra Wave", {
	id = 120, words = "exevo tera hur", group = "attack",
	vocations = { "druid" }, level = 38, mana = 170,
	cooldown = 4,
	aim = "ahead", area = areas.narrow_wave,
	element = "earth", effect = "small plants",
	damage = { magic_power = 120, spread = 0.33 },
})

-- Base power 140 instead of 150 (tibia.com, news 8872; the spells of the client 15.40).
spell("Strong Ice Wave", {
	id = 43, words = "exevo gran frigo hur", group = "attack",
	vocations = { "druid" }, level = 40, mana = 170, premium = true,
	cooldown = 4,
	aim = "ahead", area = areas.short_wave,
	element = "ice", effect = "ice area",
	damage = { magic_power = 140, spread = 0.26 },
})

spell("Envenom", {
	id = 142, words = "utori pox", group = "attack",
	vocations = { "druid" }, level = 50, mana = 30, premium = true,
	cooldown = 40,
	aim = "target", range = 3,
	element = "earth", effect = "biting plant", missile = "small earth",
	over_time = { condition = "poison", every = 3, times = 25, each = 45 },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 150 -> 175 ("more consistent" damage: spread not published).
spell("Wrath of Nature", {
	id = 56, words = "exevo gran mas tera", group = "attack", second_group = "focus",
	vocations = { "druid" }, level = 55, mana = 700, premium = true,
	cooldown = 40, group_cooldown = 4, second_cooldown = 40,
	aim = "self", area = areas.circle6,
	element = "earth", effect = "small plants",
	damage = { magic_power = 175, spread = 0.33 },
})

spell("Eternal Winter", {
	id = 118, words = "exevo gran mas frigo", group = "attack", second_group = "focus",
	vocations = { "druid" }, level = 60, mana = 1050, premium = true,
	cooldown = 40, group_cooldown = 4, second_cooldown = 40,
	aim = "self", range = 5, area = areas.circle5,
	element = "ice", effect = "ice tornado",
	damage = { magic_power = 200, spread = 0.33 },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 90 -> 115, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Strong Terra Strike", {
	id = 153, words = "exori gran tera", group = "attack", second_group = "special",
	vocations = { "druid" }, level = 70, mana = 60, premium = true,
	cooldown = 8, second_cooldown = 8,
	aim = "target or ahead", range = 7,
	element = "earth", effect = "biting plant", missile = "small earth",
	damage = { magic = { 2.8 * 115 / 90, 4.4 * 115 / 90 }, plus = { 16 * 115 / 90, 28 * 115 / 90 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 90 -> 115, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Strong Ice Strike", {
	id = 152, words = "exori gran frigo", group = "attack", second_group = "special",
	vocations = { "druid" }, level = 80, mana = 60, premium = true,
	cooldown = 8, second_cooldown = 8,
	aim = "target or ahead", range = 7,
	element = "ice", effect = "ice attack", missile = "small ice",
	damage = { magic = { 2.8 * 115 / 90, 4.4 * 115 / 90 }, plus = { 16 * 115 / 90, 28 * 115 / 90 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 150 -> 195, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Ultimate Terra Strike", {
	id = 157, words = "exori max tera", group = "attack", second_group = "ultimatestrikes",
	vocations = { "druid" }, level = 90, mana = 100, premium = true,
	cooldown = 30, second_cooldown = 30,
	aim = "target or ahead", range = 7,
	element = "earth", effect = "biting plant", missile = "small earth",
	damage = { magic = { 4.5 * 195 / 150, 7.3 * 195 / 150 }, plus = { 35 * 195 / 150, 55 * 195 / 150 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 150 -> 195, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Ultimate Ice Strike", {
	id = 156, words = "exori max frigo", group = "attack", second_group = "ultimatestrikes",
	vocations = { "druid" }, level = 100, mana = 100, premium = true,
	cooldown = 30, second_cooldown = 30,
	aim = "target or ahead", range = 7,
	element = "ice", effect = "ice attack", missile = "small ice",
	damage = { magic = { 4.5 * 195 / 150, 7.3 * 195 / 150 }, plus = { 35 * 195 / 150, 55 * 195 / 150 } },
})

spell("Forked Thorns", {
	id = 318, words = "exevo fur tera", group = "attack",
	vocations = { "druid" }, level = 80, mana = 180, premium = true,
	cooldown = 6,
	aim = "target", range = 7, chain = { targets = 6, reach = 4, effect = "forked thorns" },
	element = "earth",
	damage = { magic_power = 97 },
})

-- The target and up to six others, one more than the thorns (tibia.com, news 8833).
spell("Forked Glacier", {
	id = 317, words = "exevo fur frigo", group = "attack",
	vocations = { "druid" }, level = 90, mana = 180, premium = true,
	cooldown = 6,
	aim = "target", range = 7, chain = { targets = 7, reach = 4, effect = "forked glacier" },
	element = "ice",
	damage = { magic_power = 90 },
})

spell("Terra Burst", {
	id = 262, words = "exevo ulus tera", group = "attack",
	vocations = { "druid" }, level = 0, mana = 230, premium = true, learned = true,
	cooldown = 22, second_group = "burstsofnature", second_cooldown = 22,
	aim = "self", area = areas.ring,
	element = "earth", effect = "small plants",
	damage = { magic_power = 115, spread = 0.2 },
})

spell("Ice Burst", {
	id = 263, words = "exevo ulus frigo", group = "attack",
	vocations = { "druid" }, level = 0, mana = 230, premium = true, learned = true,
	cooldown = 22, second_group = "burstsofnature", second_cooldown = 22,
	aim = "self", area = areas.ring,
	element = "ice", effect = "ice attack",
	damage = { magic_power = 115, spread = 0.2 },
})
