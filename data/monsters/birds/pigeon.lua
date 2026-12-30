monster("Pigeon", {
	health = 30, experience = 0, speed = 65,
	outfit = { look = 531 },
	corpse = 17429,
	hostile = false, prey = false,

	bestiary = {
		number = 915, class = "bird", kills = { 5, 10, 25 }, points = 1, stars = 0, occurrence = "uncommon",
		places = "Streets of Venore, Gardens of Night.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 30,
	avoids = { "fire", "energy", "poison" },

	says = { "Coooo! Cooo!", "Coo! Coooo! Coo! Cooo!", "Coo! Coo! Coooo!" },

	resists = { earth = -10, death = -10 },

	armor = 1, defense = 5, mitigation = 0.08,
})
