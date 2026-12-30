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

spell("Flurry of Blows", {
	id = 287, words = "exori mas pug", group = "attack",
	vocations = { "monk" }, level = 35, mana = 110, premium = true,
	cooldown = 4, harmony = "gathers",
	aim = "ahead", area = areas.small_flurry, wider = areas.wide_flurry,
	element = "physical", effect = "white whirlwind",
	damage = { power = 55 },
})

-- By how far the fists are beyond 110, more and more.
local steps = {
	{ 250, 0.043 }, { 230, 0.039 }, { 210, 0.037 }, { 190, 0.035 }, { 160, 0.033 }, { 140, 0.029 }, { 130, 0.026 },
	{ 120, 0.024 }, { 110, 0.022 },
}

spell("Sweeping Takedown", {
	id = 294, words = "exori mas nia", group = "attack",
	vocations = { "monk" }, level = 60, mana = 195, premium = true,
	cooldown = 8, harmony = "spends",
	aim = "ahead", range = 1, area = areas.sweep_middle,
	element = "physical", effect = "white blow",
	damage = function(caster)
		local amount = caster.skill * caster.attack * 48 / 1000 + caster.base
		for _, step in ipairs(steps) do
			if caster.skill > step[1] then
				amount = amount + (caster.skill - 110) ^ 2 * step[2]
				break
			end
		end
		return amount * 1.3, amount * 1.7
	end,
	cast = function(cast)
		cast:strike()
		cast:strike({ area = areas.sweep_edge, times = 0.75 })
	end,
})

-- ASSUMED(15.40): the client calls its chain CHAIN_LIGHTNING_DEATH, whose number
-- is not confirmed.
spell("Chained Penance", {
	id = 288, words = "exori med pug", group = "attack",
	vocations = { "monk" }, level = 70, mana = 180, premium = true,
	cooldown = 4, harmony = "gathers",
	aim = "self", chain = { targets = 3, reach = 4, effect = "white spark" },
	element = "physical",
	damage = { power = 70 },
})

spell("Thousand Fist Blows", {
	id = 301, words = "exori mas amp pug", group = "attack",
	vocations = { "monk" }, level = 120, mana = 145, premium = true,
	cooldown = 8, harmony = "gathers",
	aim = "spot", range = 7, area = areas.circle3,
	element = "physical", effect = "thousand fists",
	damage = { power = 62 },
})

spell("Spiritual Outburst", {
	id = 295, words = "exori gran mas nia", group = "attack",
	vocations = { "monk" }, level = 0, mana = 425, premium = true, learned = true,
	cooldown = 24, harmony = "spends",
	aim = "self", chain = { targets = 8, reach = 3, effect = "white chain" },
	element = "physical",
	damage = { power = 42 },
	cast = function(cast)
		if cast.player:harmony() == 5 then
			-- Once more, stronger with each stage of the Wheel.
			local times = (37.5 + 12.5 * (cast.stage - 1)) / 100
			-- Of the original damage: what the harmony added still counts,
			-- though it is spent by then.
			local full = cast.player:harmony_bonus()
			after(1000, function()
				cast:strike({ times = times * full / cast.player:harmony_bonus() })
			end)
		end
	end,
})
