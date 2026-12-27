monster("Dorokoll the Mystic", {
	description = "Dorokoll the Mystic",
	health = 30000, experience = 50000, speed = 125,
	outfit = { look = 154, head = 115, body = 60, legs = 19, feet = 58, addons = 2 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "EssenceOfMaliceSpawnsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "mana drain", damage = { 0, 500 }, chance = 40, radius = 8, effect = "energy loss", aim = "target" },
	},

	armor = 35, defense = 50,
})
