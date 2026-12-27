monster("Gnorre Chyllson", {
	description = "Gnorre Chyllson",
	health = 7150, experience = 4000, speed = 185,
	outfit = { look = 251, head = 9, body = 7, legs = 10, feet = 85, addons = 1 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "I am like the merciless northwind.", "Snow will be your death shroud.", "Feel the wrath of father chyll!" },

	resists = { physical = -1, energy = -10, earth = 100, fire = 100, ice = 100, holy = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 455 } },
		{ "melee", damage = { 500, 800 }, every = 3, chance = 50 },
		{ element = "ice", damage = { 170, 200 }, every = 1, chance = 15, range = 7, missile = "snowball" },
	},

	armor = 51, defense = 52,
})
