-- ASSUMED(15.40): what it does and about how much it hurts is told by the guides,
-- how often is not. What it leaves on the ground is in `scripts/fights/rotten_blood.lua`.
monster("Vemiath", {
	description = "Vemiath",
	health = 600000, experience = 3250000, speed = 250,
	outfit = { look = 1668, addons = 3 },
	race = "undead",
	corpse = 44021,
	reward_boss = true,

	boss = { number = 2365, rank = "archfoe" },

	retarget = { every = 10, chance = 20 },
	steady = 98,

	says = { "The ... light ... that ... drains!", "Light ... that ... isn't!", "Darkness ... devours!" },

	loot = {
		{ "blue gem", chance = 11.74, count = 5 },
		{ "dragon figurine", chance = 9.547 },
		{ "ultimate mana potion", chance = 9.41, count = 211 },
		{ "giant topaz", chance = 9.289 },
		{ "gold ingot", chance = 9.019 },
		{ "berserk potion", chance = 7.798, count = 45 },
		{ "raw watermelon tourmaline", chance = 7.721 },
		{ "ultimate spirit potion", chance = 7.649, count = 25 },
		{ 3039, chance = 7.424 }, -- red gem
		{ "crystal coin", chance = 7.347, count = 125 },
		{ "yellow gem", chance = 7.141, count = 5 },
		{ "giant amethyst", chance = 7.077 },
		{ "supreme health potion", chance = 6.96, count = 179 },
		{ "vemiath's infused basalt", chance = 6.569 },
		{ "violet gem", chance = 5.984 },
		{ "bullseye potion", chance = 5.42, count = 26 },
		{ "giant emerald", chance = 5.331 },
		{ "green gem", chance = 5.163, count = 4 },
		{ "mastermind potion", chance = 4.731, count = 44 },
		{ 43503, chance = 2.41 }, -- essence of vemiath
		{ 43961, chance = 2.41 }, -- darklight figurine
		{ 43895, chance = 0.299 }, -- Bag you covet
	},

	resists = { physical = 15, energy = 15, earth = 15, fire = 15, ice = 15, holy = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 2500 } },
		{ "largepinkring", damage = { 2000, 3500 }, chance = 10 },
		{ element = "death", damage = { 500, 700 }, chance = 20, radius = 4, effect = "death area" },
		{ element = "physical", damage = { 100, 500 }, chance = 20, range = 7, radius = 3, effect = "explosion hit", aim = "target" },
		{ element = "death", damage = { 1000, 1500 }, chance = 15, length = 8, effect = "death area" },
		{ element = "mana drain", damage = { 400, 600 }, chance = 20, radius = 4, effect = "blue magic" },
		{ slows = { by = 0.6, lasts = 15 }, chance = 20, radius = 7, effect = "green magic" },
	},

	armor = 105, defense = 105,
	defenses = {
		{ heals = { 800, 1500 }, every = 3, chance = 10, effect = 236 },
	},
})
