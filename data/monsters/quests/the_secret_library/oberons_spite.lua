monster("Oberon's Spite", {
	description = "Oberon's Spite",
	health = 10000, experience = 20000, speed = 0,
	outfit = { item = 11212 },

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 800 }, every = 1.4 },
	},

	armor = 82, defense = 50,
	defenses = {
		{ heals = { 400, 550 }, every = 1.4, chance = 20, effect = "blue magic" },
	},
})
