-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of the monk. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Swift Jab", {
	id = 284, words = "exori infir pug", group = "attack",
	vocations = { "monk" }, level = 0, mana = 3,
	cooldown = 2, harmony = "gathers",
	aim = "target", range = 1,
	element = "physical", effect = "hit area",
	damage = { power = 12 },
})

spell("Tiger Clash", {
	id = 291, words = "exori infir nia", group = "attack",
	vocations = { "monk" }, level = 0, mana = 18,
	cooldown = 8, harmony = "spends",
	aim = "target", range = 1,
	element = "physical", effect = "white claw",
	damage = { power = 15, at_least = { 5, 10 } },
})

-- Lesser Mystic Repulse (15.12): a weaker Mystic Repulse. Base power 25. A builder spell of the monk.
spell("Lesser Mystic Repulse", {
	id = 300, words = "exori infir amp pug", group = "attack",
	vocations = { "monk" }, level = 6, mana = 30,
	cooldown = 20, harmony = "gathers",
	aim = "target", range = 7,
	element = "physical", effect = "white pulse",
	damage = { power = 25 },
})

spell("Double Jab", {
	id = 285, words = "exori pug", group = "attack",
	vocations = { "monk" }, level = 14, mana = 30,
	cooldown = 4, harmony = "gathers",
	aim = "target", range = 1,
	element = "physical", effect = "hit area",
	damage = { power = 40 },
})

spell("Greater Tiger Clash", {
	id = 292, words = "exori nia", group = "attack",
	vocations = { "monk" }, level = 18, mana = 50, premium = true,
	cooldown = 8, harmony = "spends",
	aim = "target", range = 1,
	element = "physical", effect = "white claw",
	damage = { power = 44 },
})

-- spells.json of the official 15.40 client: mean (base power) 85.
spell("Mystic Repulse", {
	id = 290, words = "exori amp pug", group = "attack",
	vocations = { "monk" }, level = 30, mana = 150, premium = true, learned = true,
	cooldown = 8, harmony = "gathers",
	aim = "target", range = 7,
	element = "physical", effect = "white pulse",
	damage = { power = 85 },
})

spell("Greater Flurry of Blows", {
	id = 289, words = "exori gran mas pug", group = "attack",
	vocations = { "monk" }, level = 90, mana = 300, premium = true,
	cooldown = 16, harmony = "gathers",
	aim = "ahead", area = areas.flurry,
	element = "physical", effect = "white whirlwind",
	damage = { power = 86 },
})

spell("Forceful Uppercut", {
	id = 286, words = "exori gran pug", group = "attack",
	vocations = { "monk" }, level = 110, mana = 325, premium = true, learned = true,
	cooldown = 60, harmony = "gathers",
	aim = "target", range = 1,
	element = "physical", effect = "hit area",
	damage = { power = 130 },
})

spell("Devastating Knockout", {
	id = 293, words = "exori gran nia", group = "attack",
	vocations = { "monk" }, level = 125, mana = 210, premium = true,
	cooldown = 8, harmony = "spends",
	aim = "target", range = 7,
	element = "physical", effect = "white claw",
	damage = { power = 62 },
})
