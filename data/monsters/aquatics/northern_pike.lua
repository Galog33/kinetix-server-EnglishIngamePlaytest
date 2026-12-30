monster("Northern Pike", {
	health = 95, experience = 0, speed = 105,
	outfit = { look = 454 },
	race = "undead",
	corpse = 3580,
	pushable = true, mana = 315, convinceable = true, illusionable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 783, class = "aquatic", kills = { 5, 10, 25 }, points = 1, stars = 0, occurrence = "uncommon",
		places = "Fiehonja.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 95, steady = 95,
	avoids = { "energy" },

	says = { "Blub!", "Blib!" },

	resists = { physical = -5, energy = -5, earth = 100, fire = 100, drown = 100 },
	immune = { "invisibility" },

	armor = 9, defense = 5, mitigation = 0.16,
})
