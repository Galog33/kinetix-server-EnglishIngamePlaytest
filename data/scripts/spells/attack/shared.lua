-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of more than one vocation, or of none. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Practise Fire Wave", {
	id = 167, words = "exevo dis flam hur", group = "attack",
	vocations = { "none" }, level = 1, mana = 5,
	cooldown = 4,
	aim = "only ahead", area = areas.wave3,
	element = "fire", effect = "burning",
	damage = function()
		return 11, 14
	end,
})

spell("Apprentice's Strike", {
	id = 169, words = "exori min flam", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 6, mana = 6,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "fire", effect = "fire attack", missile = "fire",
	damage = { magic = { 0.4, 0.7 }, plus = { 3, 5 } },
})

spell("Flame Strike", {
	id = 89, words = "exori flam", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 8, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "fire", effect = "fire attack", missile = "fire",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})

spell("Ice Strike", {
	id = 112, words = "exori frigo", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 8, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "ice", effect = "ice attack", missile = "small ice",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})

spell("Energy Strike", {
	id = 88, words = "exori vis", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 12, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})

spell("Terra Strike", {
	id = 113, words = "exori tera", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 13, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "earth", effect = "biting plant", missile = "small earth",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})

spell("Inflict Wound", {
	id = 141, words = "utori kor", group = "attack",
	vocations = { "knight", "monk" }, level = 40, mana = 30, premium = true,
	cooldown = 30,
	aim = "target", range = 1,
	element = "physical", effect = "blood", missile = "weapon",
	over_time = { condition = "bleeding", every = 2, times = 15, each = 50 },
})
