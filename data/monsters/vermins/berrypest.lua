-- ASSUMED(15.40): the health, the speed and the charm points
monster("Berrypest", {
	health = 500, experience = 0, speed = 105,
	outfit = { look = 349 },
	pushable = true,
	race = "venom",
	pushes_items = false, prey = false,

	bestiary = {
		number = 691, class = "vermin", kills = { 2, 3, 5 }, points = 5, stars = 0, occurrence = "very rare",
		places = "In the vat of the Winterberry cellar during the Annual Autumn Vintage.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Narghnarghnargh..." },

	armor = 0, defense = 1,
})
