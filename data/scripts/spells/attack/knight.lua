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
	-- The second augment of the Wheel adds the tiles beside the knight (TibiaWiki "Updates/15.25.3a4a52").
	wider = {
		". . . . .",
		". x o x .",
		". x . x .",
	},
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

-- Those that hit with the shield: by the shielding of the knight and the
-- defense of the shield. Whoever is hit does less with the next blow.
local WEAK_FOR = 10 -- seconds

local function by_shield(power)
	return function(caster)
		local defense = caster.player:shield_defense() or 0
		local amount = power * caster.player:skill("shielding") / 100 * defense / 10 + caster.base
		return amount * 0.9, amount * 1.1
	end
end

local function has_shield(cast)
	if not cast.player:shield_defense() then
		return cast:refuse("You need to wield a shield to use this spell.")
	end
end

spell("Shield Bash", {
	id = 315, words = "exori ico scu", group = "attack",
	vocations = { "knight" }, level = 18, mana = 30, premium = true,
	cooldown = 4,
	aim = "target", range = 1,
	element = "physical", effect = "shield slam",
	damage = by_shield(55),
	cast = function(cast)
		if has_shield(cast) == false or not cast:strike() then
			return false
		end
		cast.target:weaken(50, WEAK_FOR)
	end,
})

spell("Shield Slam", {
	id = 316, words = "exori scu", group = "attack",
	vocations = { "knight" }, level = 30, mana = 110, premium = true,
	cooldown = 6,
	aim = "self", area = areas.square1,
	element = "physical", effect = "shield slam",
	damage = by_shield(52),
	cast = has_shield,
	reached = function(_, other, wheel)
		other:weaken(wheel.upgrades >= 2 and 75 or 50, WEAK_FOR)
	end,
})

spell("Executioner's Throw", {
	id = 261, words = "exori amp kor", group = "attack",
	vocations = { "knight" }, level = 0, mana = 225, premium = true, learned = true, weapon = true,
	cooldown = 18,
	aim = "target", range = 5, chain = { targets = 3, reach = 3 },
	element = "physical", missile = "weapon",
	damage = { skill_attack = { 0.17, 0.2 }, plus = { 17, 40 }, times = 1.28 },
	cast = function(cast)
		-- One more with each stage of the Wheel.
		cast:strike({ targets = 2 + cast.stage })
	end,
})
