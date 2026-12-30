monster("Grorlam", {
	description = "Grorlam",
	health = 3000, experience = 2400, speed = 120,
	outfit = { look = 205 },
	corpse = 6005,
	reward_boss = true,

	boss = { number = 205, rank = "nemesis" },

	retarget = { every = 5, chance = 3 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 20 }, -- gold coin
		{ "platinum coin", chance = 82, count = 6 }, -- ASSUMED(15.40): the chance
		{ 1781, chance = 20, count = 5 }, -- small stone
		{ "sulphurous stone", chance = 13 }, -- ASSUMED(15.40): the chance
		{ 3377, chance = 10 }, -- scale armor
		{ "small amethyst", chance = 8.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "shiny stone", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "iron ore", chance = 2.6 }, -- ASSUMED(15.40): the chance
		{ 3283, chance = 2.5 }, -- carlin sword
		{ 3050, chance = 2.2 }, -- power ring. ASSUMED(15.40): the chance
		{ "steel shield", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
		{ "steel boots", chance = 0.91 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, energy = 20, earth = 100, fire = -10, holy = 20, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 75, attack = 60 },
		{ element = "physical", damage = { 150, 200 }, every = 1, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 15, defense = 25, mitigation = 2.55,
	defenses = {
		{ heals = { 100, 150 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 0.27, lasts = 6 }, every = 1, chance = 6, effect = "red magic" },
	},
})
