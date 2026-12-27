monster("Malkhar Deathbringer", {
	description = "Malkhar Deathbringer",
	health = 30000, experience = 50000, speed = 125,
	outfit = { look = 134, head = 19, body = 94, legs = 41, feet = 57 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "EssenceOfMaliceSpawnsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "death", damage = { 0, 500 }, chance = 40, range = 8, radius = 8, effect = "death area", missile = "death", aim = "target" },
	},

	armor = 35, defense = 50,
})
