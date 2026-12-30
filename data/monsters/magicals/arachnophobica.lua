monster("Arachnophobica", {
	health = 5000, experience = 4700, speed = 200,
	outfit = { look = 1135 },
	corpse = 30073,

	bestiary = {
		number = 1729, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Buried Cathedral, Haunted Cellar, Court of Summer, Court of Winter, Dream Labyrinth.",
	},

	retarget = false,
	flees_below = 6,

	says = { "Tip tap tip tap!", "Zip zip zip!!!" },

	loot = {
		{ "platinum coin", count = 14 },
		{ "great spirit potion", count = 3, chance = 37.1 },
		{ "spider fangs", chance = 11.8 },
		{ "essence of a bad dream", chance = 9.24 },
		{ "silver amulet", chance = 8.34 },
		{ 3091, chance = 6.94 }, -- sword ring
		{ "mind stone", chance = 5.95 },
		{ "wand of cosmic energy", chance = 5.58 },
		{ 3051, chance = 4.71 }, -- energy ring
		{ 3052, chance = 3.67 }, -- life ring
		{ 3092, chance = 3.52 }, -- axe ring
		{ 3050, chance = 3.02 }, -- power ring
		{ "elven amulet", chance = 2.91, count = 2 },
		{ "underworld rod", chance = 2.76 },
		{ "magma amulet", chance = 2.72 },
		{ "orb", chance = 2.48 },
		{ 6299, chance = 2.44 }, -- death ring
		{ "sacred tree amulet", chance = 2 },
		{ 23544, chance = 1.72 }, -- collar of red plasma
		{ "platinum amulet", chance = 1.66 },
		{ "spider silk", chance = 1.42 },
		{ 3098, chance = 1.3 }, -- ring of healing
		{ "garlic necklace", chance = 1.17 },
		{ "stone skin amulet", chance = 1.06 },
		{ 23529, chance = 1 }, -- ring of blue plasma
		{ "strange talisman", chance = 0.964 },
		{ "necklace of the deep", chance = 0.87 },
		{ "strange symbol", chance = 0.643 },
		{ 23543, chance = 0.491 }, -- collar of green plasma
	},

	resists = { energy = 50, holy = -40, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ "arachnophobicawavedice", damage = { 250, 350 }, chance = 20 },
		{ "arachnophobicawaveenergy", damage = { 250, 350 }, chance = 20 },
		{ element = "physical", damage = { 250, 350 }, chance = 10, radius = 4, effect = "blocked hit", aim = "target" },
		{ element = "death", damage = { 200, 300 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
	},

	armor = 70, mitigation = 3.08,
	defenses = {
		{ heals = { 150, 250 }, chance = 10, effect = "blue magic" },
	},
})
