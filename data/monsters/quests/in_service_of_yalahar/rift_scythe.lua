monster("Rift Scythe", {
	health = 3600, experience = 2000, speed = 185,
	outfit = { look = 300 },
	race = "undead",

	retarget = { every = 5, chance = 10 },
	steady = 85,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 1, energy = -10, earth = 40, fire = -10, ice = 65, holy = -10, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 979 } },
		{ element = "death", damage = { 0, 200 }, chance = 60, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "life drain", damage = { 0, 600 }, chance = 50, length = 7, effect = "blood" },
		{ element = "physical", damage = { 0, 395 }, chance = 40, radius = 4, effect = "blood" },
		{ element = "physical", damage = { 0, 300 }, every = 3, chance = 60, length = 7, effect = "explosion" },
	},

	armor = 30, defense = 30, mitigation = 1.02,
	defenses = {
		{ heals = { 100, 195 }, every = 1, chance = 25, effect = "blue magic" },
	},
})
