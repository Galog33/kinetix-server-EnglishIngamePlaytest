-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of the knight. How to write one: scripts/spells/README.md.
-- ASSUMED(15.40): the official formulas are not public; `times` comes from the
-- scripts of Canary, which had it as an estimate.
local areas = include("areas")

spell("Lesser Front Sweep", {
	id = 271, words = "exori infir min", group = "attack",
	vocations = { "knight" }, level = 0, mana = 6, weapon = true,
	cooldown = 6,
	aim = "ahead", area = areas.front,
	element = "physical", effect = "hit area",
	damage = { skill_attack = { 0.02, 0.04 }, plus = { 7, 14 }, times = 1.1 },
})

spell("Brutal Strike", {
	id = 61, words = "exori ico", group = "attack",
	vocations = { "knight" }, level = 16, mana = 30, weapon = true,
	cooldown = 6,
	aim = "target", range = 1,
	element = "physical", effect = "hit area", missile = "weapon",
	damage = { skill_attack = { 0.02, 0.04 }, plus = { 4, 9 }, times = 1.28 },
})

spell("Whirlwind Throw", {
	id = 107, words = "exori hur", group = "attack",
	vocations = { "knight" }, level = 28, mana = 40, premium = true, weapon = true,
	cooldown = 6,
	aim = "target", range = 5,
	element = "physical", effect = "hit area", missile = "weapon",
	damage = { skill = { 1 / 3, 1 }, attack = { 1 / 3, 1 }, times = 1.28 },
})

spell("Groundshaker", {
	id = 106, words = "exori mas", group = "attack",
	vocations = { "knight" }, level = 33, mana = 200, premium = true, weapon = true,
	cooldown = 8,
	aim = "self", area = areas.circle3,
	element = "physical", effect = "groundshaker",
	damage = { skill = { 0.5, 1.1 }, attack = { 0.5, 1.1 }, times = 1.28 },
})

spell("Berserk", {
	id = 80, words = "exori", group = "attack",
	vocations = { "knight" }, level = 35, mana = 125, premium = true, weapon = true,
	cooldown = 4,
	aim = "self", area = areas.square1,
	element = "physical", effect = "hit area",
	damage = { skill = { 0.5, 1.5 }, attack = { 0.5, 1.5 }, times = 1.1 },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 72 -> 80.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Front Sweep", {
	id = 59, words = "exori min", group = "attack",
	vocations = { "knight" }, level = 70, mana = 200, premium = true, weapon = true,
	cooldown = 6,
	aim = "ahead", area = areas.front,
	element = "physical", effect = "hit area",
	damage = { skill_attack = { 0.04 * 80 / 72, 0.08 * 80 / 72 }, plus = { 31 * 80 / 72, 45 * 80 / 72 }, times = 1.1 },
})

spell("Fierce Berserk", {
	id = 105, words = "exori gran", group = "attack",
	vocations = { "knight" }, level = 90, mana = 360, premium = true, weapon = true,
	cooldown = 6,
	aim = "self", area = areas.square1,
	element = "physical", effect = "hit area",
	damage = { skill = { 1.1, 3 }, attack = { 2.2, 6 }, times = 1.1 },
})

spell("Annihilation", {
	id = 62, words = "exori gran ico", group = "attack",
	vocations = { "knight" }, level = 110, mana = 300, premium = true, weapon = true,
	cooldown = 30,
	aim = "target", range = 1,
	element = "physical", effect = "hit area", missile = "weapon",
	damage = { skill_attack = { 0.17, 0.20 }, plus = { 13, 34 }, times = 1.28 },
})
