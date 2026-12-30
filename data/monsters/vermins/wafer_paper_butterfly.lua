monster("Wafer Paper Butterfly", {
	health = 2, experience = 0, speed = 160,
	outfit = { look = 1735 },
	corpse = 4993,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, hostile = false, prey = false,

	bestiary = {
		number = 2544, class = "vermin", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Candia, Carlin, Edron Surroundings, Thais.",
	},

	flees_below = 2, avoids = { "fire", "energy", "poison" },

	armor = 0, defense = 5, mitigation = 0.56,
})
