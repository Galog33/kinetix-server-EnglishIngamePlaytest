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
		{ 3377, chance = 10 }, -- scale armor
		{ 1781, chance = 20, count = 5 }, -- small stone
		{ 3283, chance = 2.5 }, -- carlin sword
	},

	resists = { physical = 30, energy = 20, earth = 100, fire = -10, holy = 20, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 75, attack = 60 },
		{ element = "physical", damage = { 150, 200 }, every = 1, chance = 15, range = 7, missile = "large rock" },
	},

	armor = 15, defense = 25, mitigation = 1.6,
	defenses = {
		{ heals = { 100, 150 }, every = 1, chance = 25, effect = "blue magic" },
		{ hastens = { by = 0.27, lasts = 6 }, every = 1, chance = 6, effect = "red magic" },
	},
})
