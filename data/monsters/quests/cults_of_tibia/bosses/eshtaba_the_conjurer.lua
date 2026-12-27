monster("Eshtaba the Conjurer", {
	description = "Eshtaba the Conjurer",
	health = 30000, experience = 50000, speed = 125,
	outfit = { look = 149, head = 95, body = 68, legs = 68, feet = 68, addons = 3 },

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "EssenceOfMaliceSpawnsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 50,

	summons = {
		most = 5,
		{ "Dread Minion", chance = 20, most = 1 },
		{ "Dread Minion", chance = 30, most = 1 },
		{ "Dread Minion", chance = 20, most = 1 },
		{ "Dread Minion", chance = 30, most = 1 },
		{ "Dread Minion", chance = 20, most = 1 },
	},
})
