monster("Agrestic Chicken", {
	health = 15, experience = 0, speed = 64,
	outfit = { look = 111 },
	corpse = 6042,
	illusionable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1979, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Bounac, the Order of the Lion settlement.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "chicken feather", chance = 19, count = 2 },
		{ "worm", chance = 11 },
		{ "meat", chance = 2.12 },
		{ 3606, chance = 0.98, count = 2 }, -- egg
	},

	immune = { "paralysis", "invisibility" },

	armor = 1, defense = 5, mitigation = 0.08,
})
