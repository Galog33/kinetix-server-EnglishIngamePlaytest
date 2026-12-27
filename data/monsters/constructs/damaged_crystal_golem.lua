monster("Damaged Crystal Golem", {
	health = 500, experience = 0, speed = 134,
	outfit = { look = 508 },
	race = "venom",
	corpse = 16176,
	prey = false,

	bestiary = {
		number = 874, class = "construct", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Golem Workshop in Gnomebase Alpha",
	},

	flees_below = 500,

	resists = { physical = 20, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 30, defense = 5, mitigation = 0.86,
})
