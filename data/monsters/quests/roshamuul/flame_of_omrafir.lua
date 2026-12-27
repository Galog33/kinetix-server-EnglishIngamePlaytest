monster("Flame of Omrafir", {
	health = 800, experience = 550, speed = 95,
	outfit = { look = 49 },
	race = "fire",
	corpse = 8136,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	resists = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 65, 205 }, every = 1, chance = 13, radius = 5, effect = "fire area" },
		{ element = "fire", damage = { 110, 150 }, every = 1, chance = 12, range = 7, radius = 5, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", every = 1, chance = 15, range = 7, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 20, defense = 20,
})
