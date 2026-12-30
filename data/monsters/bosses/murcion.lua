-- ASSUMED(15.40): what it does and about how much it hurts is told by the guides,
-- how often is not. What it leaves on the ground is in `scripts/fights/rotten_blood.lua`.
monster("Murcion", {
	description = "Murcion",
	health = 600000, experience = 3250000, speed = 250,
	outfit = { look = 1664, addons = 3 },
	race = "undead",
	corpse = 44015,
	reward_boss = true,

	boss = { number = 2362, rank = "archfoe" },

	retarget = { every = 10, chance = 20 },
	steady = 98,

	loot = {
		{ "giant emerald", chance = 34.5 },
		{ "yellow gem", chance = 25.5 },
		{ "violet gem", chance = 20 },
		{ "berserk potion", chance = 18.2, count = 16 },
		{ "amber with a bug", chance = 12.11 },
		{ "crystal coin", chance = 10.223, count = 91 },
		{ 3039, chance = 9.044, count = 2 }, -- red gem
		{ "bullseye potion", chance = 8.981, count = 44 },
		{ "mastermind potion", chance = 7.913, count = 15 },
		{ "ultimate mana potion", chance = 7.292, count = 29 },
		{ "ultimate spirit potion", chance = 7.29, count = 161 },
		{ "green gem", chance = 6.443, count = 4 },
		{ "supreme health potion", chance = 5.156, count = 102 },
		{ "amber with a dragonfly", chance = 4.486 },
		{ 43962, chance = 3.64 }, -- putrefactive figurine
		{ "dragon figurine", chance = 3.64 },
		{ 44048, chance = 2.67 }, -- spiritual horseshoe
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 10, energy = 35, earth = 25, ice = -15, holy = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 2300 } },
		{ "largedeathring", damage = { 2000, 2400 }, chance = 10 },
		{ element = "death", damage = { 2500, 3200 }, chance = 10, radius = 4, effect = "death area" },
		{ element = "agony", damage = { 500, 800 }, chance = 15, length = 8, effect = "agony" },
		{ element = "mana drain", damage = { 400, 600 }, chance = 20, radius = 4, effect = "blue magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 800, 1500 }, every = 3, chance = 10, effect = 236 },
	},
})
