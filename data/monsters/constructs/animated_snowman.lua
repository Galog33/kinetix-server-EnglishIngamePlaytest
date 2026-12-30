monster("Animated Snowman", {
	health = 450, experience = 400, speed = 115,
	outfit = { look = 1159 },
	race = "venom",
	corpse = 30335,
	prey = false,

	bestiary = {
		number = 1751, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Percht Island.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	loot = {
		{ "gold coin", count = 50 },
		{ "twig arms", chance = 91.77 },
		{ "shiver arrow", chance = 7.31 },
		{ "ice rapier", chance = 4.75 },
		{ "glacier mask", chance = 4.57 },
		{ 2992, chance = 4, count = 5 }, -- snowball
		{ "hailstorm rod", chance = 3.47 },
		{ "glacier mask", chance = 0.25 },
		{ "glacier amulet", chance = 3.29 },
		{ "moonlight rod", chance = 1.83 },
		{ "glacier kilt", chance = 1.1 },
	},

	resists = { fire = -20, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "energy", damage = { 10, 40 }, chance = 10, range = 7, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
	},

	armor = 25, defense = 25, mitigation = 1.22,
})
