monster("Modified Gnarlhound", {
	health = 1500, experience = 0, speed = 225,
	outfit = { look = 515 },
	corpse = 10333,
	hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 877, class = "mammal", kills = { 5, 10, 25 }, points = 1, stars = 0, occurrence = "uncommon",
		places = "South of Stonehome, deep under Telas's house.",
	},

	retarget = { every = 2, chance = 20 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 1500,
	avoids = { "fire", "energy" },

	says = { "Gnarllll!" },

	resists = { physical = 90, energy = 90, earth = 100, fire = 90, ice = 90, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 200, defense = 5, mitigation = 6.85,
})
