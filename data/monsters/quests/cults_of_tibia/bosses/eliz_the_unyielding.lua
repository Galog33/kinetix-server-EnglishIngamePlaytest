monster("Eliz the Unyielding", {
	description = "Eliz the Unyielding",
	health = 30000, experience = 50000, speed = 125,
	outfit = { look = 632, head = 1, body = 38, legs = 38, addons = 2 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "EssenceOfMaliceSpawnsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,
	defenses = {
		{ "cults of tibia armor buff", chance = 40 },
	},
})
