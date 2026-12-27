monster("Mean Minion", {
	health = 10000, experience = 0, speed = 200,
	outfit = { look = 237 },
	corpse = 6363,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 50, fire = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
