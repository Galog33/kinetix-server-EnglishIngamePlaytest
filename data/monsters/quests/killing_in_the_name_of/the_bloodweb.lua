monster("The Bloodweb", {
	description = "The Bloodweb",
	health = 1750, experience = 1450, speed = 170,
	outfit = { look = 263 },
	race = "undead",
	corpse = 7344,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 20, chance = 8 },
	steady = 60,
	avoids = { "energy" },

	says = { "Screeech!" },

	loot = {
		{ 237 }, -- strong mana potion
		{ "platinum coin", chance = 82, count = 9 }, -- ASSUMED(15.40): the chance
		{ 5879, chance = 50 }, -- spider silk
		{ 829, chance = 33.333 }, -- glacier mask
		{ 823, chance = 33.333 }, -- glacier kilt
		{ 10389, chance = 20 }, -- sai
		{ 7437, chance = 20 }, -- sapphire hammer
		{ 5801, chance = 7.692 }, -- jewelled backpack
		{ 3370, chance = 7.692 }, -- knight armor
		{ 3371, chance = 5.555 }, -- knight legs
		{ 7441, chance = 5.1 }, -- ice cube. ASSUMED(15.40): the chance
		{ 7290, chance = 3.703 }, -- shard
		{ 3053, chance = 3.703 }, -- time ring
	},

	resists = { energy = -20, earth = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ "melee", skill = 40, attack = 100, over_time = { condition = "poison", total = 8, every = 4 } },
		{ slows = { by = 0.85, lasts = 8 }, chance = 20, range = 7, radius = 7, effect = "poff" },
		{ element = "energy", damage = { 60, 150 }, every = 1, chance = 25, range = 7, effect = "energy hit", missile = "energy" },
	},

	armor = 25, defense = 20, mitigation = 2.87,
	defenses = {
		{ hastens = { by = 0.38, lasts = 80 }, every = 3, chance = 40, effect = "red magic" },
	},
})
