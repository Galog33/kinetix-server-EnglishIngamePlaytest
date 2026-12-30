-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of the paladin. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Lesser Ethereal Spear", {
	id = 270, words = "exori infir con", group = "attack",
	vocations = { "paladin" }, level = 0, mana = 6,
	cooldown = 8,
	aim = "target", range = 7,
	element = "physical", effect = "hit area", missile = "ethereal spear",
	damage = { distance = { 1 / 3, 1 }, plus = { 9 / 3, 9 } },
})

spell("Ethereal Spear", {
	id = 111, words = "exori con", group = "attack",
	vocations = { "paladin" }, level = 23, mana = 25,
	cooldown = 2,
	aim = "target", range = 7,
	element = "physical", effect = "hit area", missile = "ethereal spear",
	damage = { distance = { 1 / 3, 1 }, plus = { 25 / 3, 25 } },
})

spell("Divine Missile", {
	id = 122, words = "exori san", group = "attack",
	vocations = { "paladin" }, level = 40, mana = 20, premium = true,
	cooldown = 2,
	aim = "target or ahead", range = 4,
	element = "holy", effect = "holy", missile = "small holy",
	damage = { magic = { 1.79, 3 }, plus = { 11, 18 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 140 -> 150 (160 in June, 150 since the patch of July 7, 2026).
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Divine Caldera", {
	id = 124, words = "exevo mas san", group = "attack",
	vocations = { "paladin" }, level = 50, mana = 160, premium = true,
	cooldown = 4,
	aim = "self", area = areas.circle3,
	element = "holy", effect = "holy area",
	damage = { magic = { 4 * 150 / 140, 6 * 150 / 140 } },
})

spell("Holy Flash", {
	id = 143, words = "utori san", group = "attack",
	vocations = { "paladin" }, level = 70, mana = 30, premium = true,
	cooldown = 40,
	aim = "target", range = 3,
	element = "holy", effect = "holy", missile = "small holy",
	over_time = { condition = "dazzle", every = 3, fewest = 7, times = 11, each = 20 },
})

spell("Strong Ethereal Spear", {
	id = 57, words = "exori gran con", group = "attack",
	vocations = { "paladin" }, level = 90, mana = 55, premium = true,
	cooldown = 8,
	aim = "target", range = 7,
	element = "physical", effect = "hit area", missile = "ethereal spear",
	damage = { distance = { 4.6, 6.6 }, plus = { 7, 13 } },
})

spell("Ethereal Barrage", {
	id = 303, words = "exori dir moe", group = "attack",
	vocations = { "paladin" }, level = 60, mana = 135, premium = true, weapon = true,
	cooldown = 4,
	aim = "spot", range = 7, area = areas.circle2,
	element = "physical", effect = "ethereal barrage", missile = "ethereal spear",
	damage = { power = 40 },
})

spell("Divine Barrage", {
	id = 302, words = "exori dir san", group = "attack",
	vocations = { "paladin" }, level = 70, mana = 175, premium = true,
	cooldown = 4,
	aim = "spot", range = 7, area = areas.circle2,
	element = "holy", effect = "divine barrage", missile = "small holy",
	damage = { magic_power = 130 },
})

-- The Wheel of Destiny makes it stronger and the wait shorter.
spell("Divine Grenade", {
	id = 258, words = "exevo tempo mas san", group = "attack",
	vocations = { "paladin" }, level = 0, mana = 160, premium = true, learned = true,
	cooldown = 26,
	aim = "spot", range = 4, area = areas.circle2,
	element = "holy", effect = "holy",
	damage = { magic = { 4, 6 } },
	cast = function(cast)
		world.effect(cast.at, "divine grenade")
		after(3000, function()
			world.end_effect(cast.at, "divine grenade")
			cast:strike()
		end)
		return true
	end,
})
