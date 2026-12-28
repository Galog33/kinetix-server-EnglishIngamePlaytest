monster("Eliz The Unyielding Stop", {
	name = "Eliz The Unyielding",
	description = "Eliz The Unyielding",
	health = 15000, experience = 0, speed = 0,
	outfit = { look = 632, head = 1, body = 38, legs = 38, addons = 2 },
	events = { "HealthPillar" },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,
	defenses = {
		{ "cults of tibia armor buff", chance = 40 },
	},
})
