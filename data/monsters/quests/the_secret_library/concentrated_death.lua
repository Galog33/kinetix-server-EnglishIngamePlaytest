monster("Concentrated Death", {
	description = "Concentrated Death",
	health = 10000, experience = 0, speed = 175,
	outfit = { look = 315 },
	race = "undead",
	corpse = 28601,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	avoids = { "energy" },
	events = { "ghuloshDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
