monster("Mezlon the Defiler", {
	description = "Mezlon The Defiler",
	health = 30000, experience = 50000, speed = 125,
	outfit = { look = 144, head = 1, body = 38, legs = 1, feet = 60 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "EssenceOfMaliceSpawnsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,
	defenses = {
		{ "heal monster 9x9", chance = 40 },
	},
})
