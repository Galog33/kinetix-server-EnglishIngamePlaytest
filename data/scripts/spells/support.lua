-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that light the way. How to write one: scripts/spells/README.md.

spell("Light", {
	id = 10, words = "utevo lux", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 8, mana = 20,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 6, color = 215, lasts = 370 },
})

spell("Great Light", {
	id = 11, words = "utevo gran lux", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 13, mana = 60,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 8, color = 215, lasts = 695 },
})

spell("Ultimate Light", {
	id = 75, words = "utevo vis lux", group = "support",
	vocations = { "druid", "sorcerer" }, level = 26, mana = 140, premium = true,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 8, color = 215, lasts = 1990 },
})
