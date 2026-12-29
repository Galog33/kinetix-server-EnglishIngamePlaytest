-- ASSUMED(15.40): what it does and about how much it hurts is told by the guides,
-- how often is not. What it leaves on the ground is in `scripts/fights/rotten_blood.lua`.
monster("Ichgahal", {
	description = "Ichgahal",
	health = 600000, experience = 3250000, speed = 250,
	outfit = { look = 1665, addons = 3 },
	race = "undead",
	corpse = 44018,
	reward_boss = true,

	boss = { number = 2364, rank = "archfoe" },

	retarget = { every = 10, chance = 20 },
	steady = 98,

	says = { "Rott!", "Putrefy!", "Decay!" },

	loot = {
		{ "crystal coin", chance = 12.13, count = 115 },
		{ "ultimate spirit potion", chance = 5.95, count = 153 },
		{ "mastermind potion", chance = 12.16, count = 45 },
		{ "yellow gem", chance = 7.672, count = 5 },
		{ "amber with a bug", chance = 5.996, count = 2 },
		{ "ultimate mana potion", chance = 10.904, count = 179 },
		{ "violet gem", chance = 11.991, count = 4 },
		{ "raw watermelon tourmaline", chance = 5.634, count = 2 },
		{ 3039, chance = 7.509 }, -- red gem
		{ "supreme health potion", chance = 12.147, count = 37 },
		{ "berserk potion", chance = 12.428, count = 45 },
		{ "amber with a dragonfly", chance = 5.37 },
		{ "gold ingot", chance = 9.479 },
		{ "blue gem", chance = 6.967 },
		{ "bullseye potion", chance = 11.44, count = 36 },
		{ "putrefactive figurine", chance = 9.475 },
		{ "ichgahal's fungal infestation", chance = 6.559 },
		{ "white gem", chance = 11.254, count = 3 },
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 14, energy = -5, earth = 30, fire = 5, ice = -5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2300 } },
		{ "largedeathring", damage = { 3800, 4700 }, chance = 10 },
		{ element = "agony", damage = { 500, 800 }, chance = 15, length = 8, effect = "agony" },
		{ element = "earth", damage = { 500, 700 }, chance = 20, radius = 4, effect = "green rings" },
		{ element = "physical", damage = { 1000, 1300 }, chance = 15, range = 7, radius = 3, effect = "explosion hit", aim = "target" },
		{ element = "mana drain", damage = { 700, 1100 }, chance = 20, length = 8, effect = "blue magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 105, defense = 105, mitigation = 7.11,
	defenses = {
		{ heals = { 800, 1200 }, every = 3, chance = 10, effect = 236 },
	},
})
