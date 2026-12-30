monster("Red Butterfly", {
	name = "Butterfly",
	health = 2, experience = 0, speed = 160,
	outfit = { look = 228 },
	race = "venom",
	corpse = 4991,
	pushes_items = false, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 228, class = "vermin", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Banuta, Carlin Surroundings, Feyrist Meadows, Grimvale, Liberty Bay City, Liberty Bay Surroundings, Meriana, Plains of Havoc, Port Hope Surroundings, Yalahar Arena Quarter, Yalahar Centre, Yalahar Magician Quarter.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 60, random = 40 },
	distance = 6, flees_below = 2,
	avoids = { "fire", "energy", "poison" },

	armor = 0, defense = 5, mitigation = 0.56,
})
