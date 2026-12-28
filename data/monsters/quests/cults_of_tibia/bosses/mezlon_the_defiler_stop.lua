monster("Mezlon The Defiler Stop", {
	name = "Mezlon The Defiler",
	description = "Mezlon The Defiler",
	health = 15000, experience = 0, speed = 0,
	outfit = { look = 144, head = 1, body = 38, legs = 1, feet = 60 },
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
		{ "heal monster 9x9", chance = 40 },
	},
})
