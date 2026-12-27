monster("Rift Worm", {
	health = 2800, experience = 1195, speed = 100,
	outfit = { look = 295 },
	pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 50,
	avoids = { "fire", "energy", "poison" },

	resists = { earth = -25, fire = -5, ice = -5, holy = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "mana drain", damage = { 500, 1000 }, chance = 10, range = 7 },
	},

	armor = 25, defense = 25,
	defenses = {
		{ invisible = 10, chance = 10, effect = "groundshaker" },
	},
})
