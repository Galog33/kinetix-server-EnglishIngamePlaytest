monster("Fish", {
	health = 25, experience = 0, speed = 70,
	outfit = { look = 455 },
	race = "undead",
	corpse = 3578,
	pushable = true, mana = 305, convinceable = true, illusionable = true, pushes_items = false, prey = false,

	bestiary = {
		number = 784, class = "aquatic", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Fiehonja.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25, steady = 95,
	avoids = { "energy" },

	says = { "Blib!", "Blub!" },

	resists = { physical = -5, energy = -5, earth = 100, fire = 100, drown = 100 },
	immune = { "invisibility" },

	armor = 9, defense = 5, mitigation = 0.16,
})
