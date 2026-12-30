-- ASSUMED(15.40): what it does and about how much it hurts is told by the guides,
-- how often is not. What it leaves on the ground is in `scripts/fights/rotten_blood.lua`.
monster("Bakragore", {
	description = "Bakragore",
	health = 660000, experience = 15000000, speed = 250,
	outfit = { look = 1671, addons = 3 },
	race = "undead",
	corpse = 44012,
	reward_boss = true,

	boss = { number = 2367, rank = "nemesis" },

	retarget = { every = 10, chance = 20 },
	steady = 98,

	says = { "Blood ... will ... be ... mine!!", "Revenge! ... Rise! ... Revive!", "World ... to ... devour!" },

	loot = {
		{ "giant emerald", chance = 4.1, count = 4 }, -- ASSUMED(15.40): the chance
		{ 49271, chance = 18, count = { 27, 61 } }, -- transcendence potion. ASSUMED(15.40): the chance
		{ "supreme health potion", chance = 35, count = { 68, 110 } }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5, count = { 4, 8 } }, -- ASSUMED(15.40): the chance
		{ "dragon figurine", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "bullseye potion", chance = 16, count = 28 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5.1, count = 9 }, -- ASSUMED(15.40): the chance
		{ "berserk potion", chance = 15, count = 81 }, -- ASSUMED(15.40): the chance
		{ "crystal coin", chance = 8.938, count = 165 },
		{ "ultimate mana potion", chance = 11.433, count = 198 },
		{ "giant amethyst", chance = 10.57, count = 4 },
		{ "giant topaz", chance = 10.57, count = 6 },
		{ "ultimate spirit potion", chance = 11.433, count = 45 },
		{ "giant ruby", chance = 10.57 },
		{ "giant sapphire", chance = 10.57 },
		{ "mastermind potion", chance = 10.938, count = 23 },
		{ 3039, chance = 10.57, count = 3 }, -- red gem
		{ "violet gem", chance = 10.97, count = 8 },
		{ "yellow gem", chance = 10.97, count = 9 },
		-- { name = "figurine of bakragore", chance = 10970 },
		-- { name = "bakragore's amalgamation", chance = 570 },
		{ "spiritual horseshoe", chance = 0.47 },
		{ 43895, chance = 0.36 }, -- Bag you covet
	},

	resists = { earth = -5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 3000 } },
		{ "largedeathring", damage = { 2500, 3500 }, chance = 10 },
		{ element = "agony", damage = { 700, 1000 }, chance = 15, length = 8, effect = "agony" },
		{ element = "death", damage = { 1000, 2500 }, chance = 15, length = 8, effect = "death area" },
		{ element = "ice", damage = { 950, 2400 }, chance = 15, range = 7, radius = 3, effect = 240, missile = "small ice", aim = "target" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 135, defense = 135,
	defenses = {
		{ heals = { 1200, 4300 }, every = 3, chance = 10, effect = 236 },
		{ hastens = { by = 0.7, lasts = 6 }, every = 4, chance = 80, effect = "red magic" },
	},
})
