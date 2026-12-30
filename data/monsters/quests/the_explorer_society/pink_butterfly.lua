monster("Pink Butterfly", {
	name = "Butterfly",
	health = 2, experience = 0, speed = 160,
	outfit = { look = 213 },
	race = "venom",
	corpse = 4378,
	illusionable = true, pushes_items = false, pushable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 213, class = "vermin", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Ab'Dendriel, Ab'Dendriel Surroundings, Carlin, Cormaya, Edron Surroundings, Feyrist Meadows, Fibula, Fields of Glory, Green Claw Swamp, Issavi, Kazordoon Surroundings, Meriana, Outlaw Camp, Port Hope Surroundings, Stonehome, Thais Surroundings, Venore Southern Swamp, Venore Surroundings.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	distance = 6, flees_below = 2,
	avoids = { "fire", "energy", "poison" },

	armor = 0, defense = 5, mitigation = 0.56,
})
