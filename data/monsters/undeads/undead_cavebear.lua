monster("Undead Cavebear", {
	health = 450, experience = 600, speed = 109,
	outfit = { look = 384 },
	race = "undead",
	corpse = 12336,
	prey = false,

	bestiary = {
		number = 696, class = "undead", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Lich Hell.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Grrrrrrrrrrrr", "Groooowl" },

	loot = {
		{ "gold coin", chance = 31.82, count = 80 },
		{ "maxilla", chance = 13.64 },
		{ "cavebear skull", chance = 2.6 },
		{ "stone skin amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "health potion", chance = 1.3 },
	},

	resists = { earth = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 28, defense = 27, mitigation = 1.14,
})
