-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Attack spells of the sorcerer. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Buzz", {
	id = 177, words = "exori infir vis", group = "attack",
	vocations = { "sorcerer" }, level = 1, mana = 6,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 0.4, 0.7 }, plus = { 3, 5 } },
})

spell("Scorch", {
	id = 178, words = "exevo infir flam hur", group = "attack",
	vocations = { "sorcerer" }, level = 1, mana = 8,
	cooldown = 4,
	aim = "ahead", area = areas.wave3,
	element = "fire", effect = "burning",
	damage = { magic = { 0.3, 0.6 }, plus = { 2, 4 } },
})

spell("Death Strike", {
	id = 87, words = "exori mort", group = "attack",
	vocations = { "sorcerer" }, level = 16, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "death", effect = "death area", missile = "death",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})

spell("Fire Wave", {
	id = 19, words = "exevo flam hur", group = "attack",
	vocations = { "sorcerer" }, level = 18, mana = 25,
	cooldown = 4,
	aim = "ahead", area = areas.wave3,
	element = "fire", effect = "burning",
	damage = { magic = { 1.25, 2 }, plus = { 4, 12 } },
})

spell("Ignite", {
	id = 138, words = "utori flam", group = "attack",
	vocations = { "sorcerer" }, level = 26, mana = 30, premium = true,
	cooldown = 30,
	aim = "target", range = 3,
	element = "fire", effect = "burning", missile = "fire",
	over_time = { condition = "fire", every = 3, times = 25, each = 45 },
})

spell("Electrify", {
	id = 140, words = "utori vis", group = "attack",
	vocations = { "sorcerer" }, level = 34, mana = 30, premium = true,
	cooldown = 30,
	aim = "target", range = 3,
	element = "energy", effect = "energy area", missile = "energy",
	over_time = { condition = "energy", every = 3, times = 25, each = 45 },
})

spell("Great Fire Wave", {
	id = 240, words = "exevo gran flam hur", group = "attack",
	vocations = { "sorcerer" }, level = 38, mana = 120, premium = true,
	cooldown = 4,
	aim = "ahead", area = areas.wave4,
	element = "fire", effect = "burning",
	damage = { magic = { 2.8, 4.4 }, plus = { 16, 28 } },
})

spell("Rage of the Skies", {
	id = 119, words = "exevo gran mas vis", group = "attack", second_group = "focus",
	vocations = { "sorcerer" }, level = 55, mana = 600, premium = true,
	cooldown = 40, group_cooldown = 4, second_cooldown = 40,
	aim = "self", area = areas.circle6,
	element = "energy", effect = "big clouds",
	damage = { magic = { 7, 14 } },
})

spell("Hell's Core", {
	id = 24, words = "exevo gran mas flam", group = "attack", second_group = "focus",
	vocations = { "sorcerer" }, level = 60, mana = 1100, premium = true,
	cooldown = 40, group_cooldown = 4, second_cooldown = 40,
	aim = "self", area = areas.circle5,
	element = "fire", effect = "fire area",
	damage = { magic = { 10, 14 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 90 -> 125, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Strong Flame Strike", {
	id = 150, words = "exori gran flam", group = "attack", second_group = "special",
	vocations = { "sorcerer" }, level = 70, mana = 60, premium = true,
	cooldown = 8, second_cooldown = 8,
	aim = "target or ahead", range = 7,
	element = "fire", effect = "fire attack", missile = "fire",
	damage = { magic = { 2.8 * 125 / 90, 4.4 * 125 / 90 }, plus = { 16 * 125 / 90, 28 * 125 / 90 } },
})

spell("Curse", {
	id = 139, words = "utori mort", group = "attack",
	vocations = { "sorcerer" }, level = 75, mana = 30, premium = true,
	cooldown = 40,
	aim = "target", range = 3,
	element = "death", effect = "death area", missile = "death",
	over_time = {
		condition = "curse", every = 3,
		hits = {
			45, 40, 35, 34, 33, 33, 32, 32, 31, 31, 30, 30, 29, 29, 29, 25, 25, 25,
			24, 24, 24, 23, 23, 23, 23, 20, 20, 20, 20, 19, 19, 19, 19, 19, 15, 15,
			15, 15, 15, 10, 10, 10, 10, 10, 10, 5, 5, 5, 5, 5, 5, 5, 5, 5,
			5,
		},
	},
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 90 -> 125, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Strong Energy Strike", {
	id = 151, words = "exori gran vis", group = "attack", second_group = "special",
	vocations = { "sorcerer" }, level = 80, mana = 60, premium = true,
	cooldown = 8, second_cooldown = 8,
	aim = "target or ahead", range = 7,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 2.8 * 125 / 90, 4.4 * 125 / 90 }, plus = { 16 * 125 / 90, 28 * 125 / 90 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 150 -> 210, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Ultimate Flame Strike", {
	id = 154, words = "exori max flam", group = "attack", second_group = "ultimatestrikes",
	vocations = { "sorcerer" }, level = 90, mana = 100, premium = true,
	cooldown = 30, second_cooldown = 30,
	aim = "target or ahead", range = 7,
	element = "fire", effect = "fire attack", missile = "fire",
	damage = { magic = { 4.5 * 210 / 150, 7.3 * 210 / 150 }, plus = { 35 * 210 / 150, 55 * 210 / 150 } },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 150 -> 210, range 3 -> 7.
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Ultimate Energy Strike", {
	id = 155, words = "exori max vis", group = "attack", second_group = "ultimatestrikes",
	vocations = { "sorcerer" }, level = 100, mana = 100, premium = true,
	cooldown = 30, second_cooldown = 30,
	aim = "target or ahead", range = 7,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 4.5 * 210 / 150, 7.3 * 210 / 150 }, plus = { 35 * 210 / 150, 55 * 210 / 150 } },
})

spell("Energy Beam", {
	id = 22, words = "exevo vis lux", group = "attack",
	vocations = { "sorcerer" }, level = 23, mana = 40,
	cooldown = 4,
	aim = "ahead", area = areas.beam[5], wider = areas.beam[7],
	element = "energy", effect = "energy hit",
	damage = { magic = { 1.8, 3 }, plus = { 11, 19 } },
})

-- ASSUMED(15.40): the power went from 170 to 155 and the formula is not public,
-- so the old one is made smaller by as much. The same for the Great Death Beam.
local WEAKER = 155 / 170

spell("Great Energy Beam", {
	id = 23, words = "exevo gran vis lux", group = "attack",
	vocations = { "sorcerer" }, level = 29, mana = 110,
	cooldown = 6, second_group = "greatbeams", second_cooldown = 6,
	aim = "ahead", area = areas.beam[8], wider = areas.beam[10],
	element = "energy", effect = "energy area",
	damage = { magic = { 4 * WEAKER, 7 * WEAKER } },
})

-- A regular spell since the Vocation Adjustments Update 2026, no longer one of
-- the Wheel. TibiaWiki and tibia.gg: it still asks for the promotion.
spell("Great Death Beam", {
	id = 260, words = "exevo max mort", group = "attack",
	vocations = { "master sorcerer" }, level = 66, mana = 140, premium = true,
	cooldown = 6, second_group = "greatbeams", second_cooldown = 6,
	aim = "ahead", area = areas.beam[6],
	element = "death", effect = "death area",
	damage = { magic = { 5.5 * WEAKER, 9 * WEAKER } },
	cast = function(cast)
		-- One tile longer with each stage of the Wheel.
		cast:strike({ area = areas.beam[5 + math.max(1, cast.stage)] })
	end,
})

spell("Energy Wave", {
	id = 13, words = "exevo vis hur", group = "attack",
	vocations = { "sorcerer" }, level = 38, mana = 170,
	cooldown = 8,
	aim = "ahead", area = areas.narrow_wave, wider = areas.wave4,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 4.5, 9 } },
})

-- ASSUMED(15.40): the power went from 70 to 110; the old formula is made
-- stronger by as much.
local STRONGER = 110 / 70

spell("Lightning", {
	id = 149, words = "exori amp vis", group = "attack",
	vocations = { "sorcerer" }, level = 55, mana = 60, premium = true,
	cooldown = 8, second_group = "special", second_cooldown = 8,
	aim = "target or ahead", range = 7, chain = { targets = 3, reach = 3, effect = "purple chain" },
	element = "energy", effect = "energy area",
	damage = { magic = { 2.2 * STRONGER, 3.4 * STRONGER }, plus = { 12 * STRONGER, 21 * STRONGER } },
})

spell("Death Echo", {
	id = 310, words = "exevo mort ora", group = "attack",
	vocations = { "sorcerer" }, level = 120, mana = 150, premium = true,
	cooldown = 6,
	aim = "spot", range = 7, area = areas.square2,
	element = "death", effect = "death echo",
	damage = { magic_power = 75 },
	cast = function(cast)
		cast:strike()
		after(1000, function()
			cast:strike({ times = 0.5 })
		end)
	end,
})
