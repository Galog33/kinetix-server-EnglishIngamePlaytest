monster("Malkhar Deathbringer Stop", {
	name = "Malkhar Deathbringer",
	description = "Malkhar Deathbringer",
	health = 15000, experience = 0, speed = 0,
	outfit = { look = 134, head = 19, body = 94, legs = 41, feet = 57 },
	events = { "HealthPillar" },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "death", damage = { 0, 500 }, chance = 40, range = 6, radius = 8, effect = "death area", missile = "death", aim = "target" },
	},

	armor = 35, defense = 50,
})
