monster("Angry Plant", {
	health = 10000, experience = 0, speed = 55,
	outfit = { look = 120 },
	race = "venom",
	corpse = 2983,

	retarget = { every = 2, chance = 5 },
	events = { "AngryPlantDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50, over_time = { condition = "poison", total = 95, every = 4 } },
	},

	armor = 26, defense = 20,
})
