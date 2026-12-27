monster("Biting Cold", {
	description = "Biting Cold",
	health = 10000, experience = 0, speed = 70,
	outfit = { look = 53 },
	corpse = 5998,
	reward_boss = true,

	retarget = false,
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
