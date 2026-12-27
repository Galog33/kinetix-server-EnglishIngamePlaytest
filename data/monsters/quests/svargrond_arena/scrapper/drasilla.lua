monster("Drasilla", {
	description = "Drasilla",
	health = 1260, experience = 700, speed = 85,
	outfit = { look = 34 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	flees_below = 100, steady = 95,
	avoids = { "energy", "poison" },

	shouts = { "FCHHHHHHHH", "GROOOOAAAAAAAAR", "DIRTY LITTLE HUMANS", "YOU CAN'T KEEP ME HERE FOREVER" },

	resists = { energy = 20, earth = 80, fire = 100, ice = -1 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "fire", damage = { 100, 180 }, every = 6, chance = 60, length = 8, spread = 3, effect = "fire area" },
		{ element = "fire", damage = { 70, 115 }, every = 3, chance = 50, range = 10, radius = 5, effect = "fire area", aim = "target" },
	},

	armor = 32, defense = 33,
	defenses = {
		{ heals = { 20, 50 }, every = 6, chance = 65, effect = "blue magic" },
	},
})
