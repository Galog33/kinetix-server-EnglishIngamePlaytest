monster("Yellow Butterfly", {
	name = "Butterfly",
	health = 2, experience = 0, speed = 160,
	outfit = { look = 10 },
	race = "venom",
	corpse = 5013,
	pushable = true, hostile = false, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 235, class = "vermin", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Ab'Dendriel, Carlin Surroundings, Cormaya, Feyrist Meadows, Grimvale, Issavi, Kazordoon Surroundings, Liberty Bay City, Liberty Bay Surroundings, Meriana, Plains of Havoc, Port Hope Surroundings, Yalahar Arena Quarter, Yalahar Centre, Yalahar Magician Quarter.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 60, random = 40 },
	distance = 6, flees_below = 2,
	avoids = { "fire", "energy", "poison" },

	armor = 10, defense = 5,
})
