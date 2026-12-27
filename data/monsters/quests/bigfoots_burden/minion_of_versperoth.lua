monster("Minion of Versperoth", {
	description = "a minion of Versperoth",
	health = 9000, experience = 0, speed = 155,
	outfit = { look = 491 },
	race = "fire",
	pushes_items = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, random = 20 },
	avoids = { "energy" },

	says = { "Grrrrunt" },

	resists = { physical = 30, energy = 30, earth = 100, fire = 100, ice = -5, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 390 } },
		{ element = "fire", damage = { 350, 700 }, chance = 15, length = 8, effect = "fire attack" },
		{ element = "mana drain", damage = { 600, 1300 }, chance = 10, length = 8, effect = "death area" },
		{ "lava golem soulfire", chance = 15 },
		{ element = "fire", damage = { 220, 350 }, chance = 15, radius = 4, effect = "fire area", aim = "target" },
		{ slows = { by = 0.3, lasts = 10 }, chance = 10, length = 5, spread = 3, effect = "blocked hit" },
		{ element = "fire", damage = { 280, 350 }, chance = 30, radius = 3, effect = "burning" },
	},

	armor = 60, defense = 60,
})
