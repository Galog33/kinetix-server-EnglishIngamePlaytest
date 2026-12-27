monster("Agrestic Chicken", {
	health = 15, experience = 0, speed = 64,
	outfit = { look = 111 },
	corpse = 6042,
	illusionable = true, hostile = false, pushes_creatures = false,

	bestiary = {
		number = 1979, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Bounac, the Order of the Lion settlement.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 2.12, count = 2 },
		{ 3606, chance = 0.98, count = 2 }, -- egg
		{ "worm", chance = 11, count = 3 },
		{ "chicken feather", chance = 19, count = 2 },
	},

	immune = { "paralysis", "invisibility" },

	armor = 1, defense = 5, mitigation = 0.05,
})
