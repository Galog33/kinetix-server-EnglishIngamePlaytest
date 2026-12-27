monster("Adventurer", {
	health = 65, experience = 0, speed = 53,
	outfit = { look = 129, head = 93, body = 15, legs = 72, feet = 80 },
	corpse = 18034,
	hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 922, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore swamp.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 65,
	avoids = { "fire", "energy", "poison" },

	immune = { "paralysis", "invisibility" },

	armor = 8, defense = 5, mitigation = 0.28,
})
