monster("Flying Book", {
	health = 500, experience = 200, speed = 120,
	outfit = { look = 1060 },
	race = "ink",
	corpse = 28586,
	prey = false,

	bestiary = {
		number = 1654, class = "inkborn", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Secret Library (fire and energy sections).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "WOOOOSH!!!", "*rustle*" },

	resists = { physical = 10, energy = 5, earth = 50, fire = 15, ice = 30, holy = 90, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 180 }, every = 1, chance = 15, range = 7, missile = "ice" },
	},

	armor = 45, defense = 45, mitigation = 2.31,
})
