monster("Swarmer Hatchling", {
	health = 5, experience = 0, speed = 280,
	outfit = { look = 460 },
	corpse = 13973,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 2, chance = 50 },
	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Flzlzlzlzlzlzlz?" },

	resists = { drown = -100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 99 } },
		{ element = "drown", damage = { 15, 100 }, every = 1, chance = 11, range = 5, effect = "energy loss", missile = "spear" },
	},

	armor = 12, defense = 20, mitigation = 0.11,
})
