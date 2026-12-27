monster("Calamary", {
	health = 75, experience = 0, speed = 100,
	outfit = { look = 451 },
	race = "undead",
	corpse = 13853,
	illusionable = true, hostile = false, pushes_items = false, prey = false,

	bestiary = {
		number = 780, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Fiehonja.",
	},

	retarget = { every = 4, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 75, steady = 95,
	avoids = { "energy" },

	says = { "Bubble!", "Bobble!" },

	loot = {
		{ "shrimp", chance = 12.27, count = 2 },
	},

	resists = { physical = -5, energy = -5, earth = 100, fire = 100, drown = 100 },
	immune = { "invisibility" },

	armor = 13, defense = 5, mitigation = 0.36,
})
