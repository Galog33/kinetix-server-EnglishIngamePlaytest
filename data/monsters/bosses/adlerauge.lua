-- ASSUMED(15.40): how it attacks, its speed, armor, like the Raubritter Marksman.
monster("Adlerauge", {
	description = "Adlerauge",
	health = 45000, experience = 75000, speed = 170,
	outfit = { look = 1901, head = 94, body = 38, legs = 67, feet = 19, addons = 2 },
	corpse = 52688,
	prey = false,

	boss = { number = 2754, rank = "bane" },

	distance = 4,

	says = {
		"Aiming...",
		"Bull's Eye!",
		"Got to change my position...",
	},

	loot = {
		{ "platinum coin", chance = 86, count = { 10, 50 } }, -- ASSUMED(15.40): the chance
		{ "stag parchment", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "crystalline arrow", chance = 13, count = { 20, 20 } }, -- ASSUMED(15.40): the chance
		{ "prismatic bolt", chance = 12, count = { 14, 18 } }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "dark armor", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "assassin star", chance = 9.1, count = { 10, 19 } }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4, count = { 4, 5 } }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 7.1, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ 52819, chance = 1 }, -- personal letter of adlerauge i. ASSUMED(15.40): the chance
		{ "assassin dagger", chance = 0.99 }, -- ASSUMED(15.40): the chance
		{ "terra mantle", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ 52821, chance = 0.3 }, -- personal letter of adlerauge iii. ASSUMED(15.40): the chance
		{ 52820, chance = 0.3 }, -- personal letter of adlerauge ii. ASSUMED(15.40): the chance
		{ 52781, chance = 0.1 }, -- stag shield refinement plans. ASSUMED(15.40): the chance
		{ "composite hornbow", chance = 0.19 }, -- ASSUMED(15.40): the chance
		-- https://otservers.online/wiki/others/stag-shield-refinement-plans
		{ 52781, chance = 5 }, -- community loot estimate, not an official rate
	},

	resists = { physical = -16, energy = 12, earth = -12, fire = -12, ice = 15, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 536 } },
		{ element = "physical", damage = { 805, 1521 }, chance = 22, range = 7, effect = "explosion hit", missile = "piercing bolt" },
		{ element = "physical", damage = { 894, 1789 }, chance = 12, range = 7, radius = 3, effect = "explosion", missile = "burst arrow", aim = "target" },
		{ element = "energy", damage = { 626, 1163 }, chance = 14, length = 7, effect = "energy area" },
	},

	armor = 90, defense = 90, mitigation = 3.45,
})
