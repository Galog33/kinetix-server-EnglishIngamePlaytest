monster("Spirit of Fire", {
	health = 2210, experience = 950, speed = 110,
	outfit = { look = 242 },
	corpse = 7349,
	light = { level = 5, color = 206 },
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "Feel the heat.", "I will turn you into ashes." },

	resists = { energy = 20, fire = 100, ice = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ leaves = "fire field", every = 1, chance = 15, range = 7, radius = 4, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 50, 300 }, every = 1, chance = 20, range = 7, missile = "fire" },
	},
})
