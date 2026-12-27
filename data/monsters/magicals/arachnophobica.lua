monster("Arachnophobica", {
	health = 5000, experience = 4700, speed = 200,
	outfit = { look = 1135 },
	corpse = 30073,

	bestiary = {
		number = 1729, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Buried Cathedral, Haunted Cellar, Court of Summer, Court of Winter, Dream Labyrinth.",
	},

	retarget = false,

	says = { "Tip tap tip tap!", "Zip zip zip!!!" },

	loot = {
		{ "platinum coin", count = 14 },
		{ "great spirit potion", count = 3 },
		{ "essence of a bad dream", chance = 15 },
		{ 3051, chance = 12.05 }, -- energy ring
		{ "silver amulet", chance = 15 },
		{ 3091, chance = 11.05 }, -- sword ring
		{ "spider fangs", chance = 11.8 },
		{ "mind stone", chance = 17.8 },
		{ "wand of cosmic energy", chance = 17.8 },
		{ "magma amulet", chance = 8.9 },
		{ "elven amulet", chance = 8.1, count = 2 },
		{ 23544, chance = 10.59 }, -- collar of red plasma
		{ "sacred tree amulet", chance = 7.5 },
		{ "spider silk", chance = 6.5 },
		{ 3052, chance = 5.56 }, -- life ring
		{ "orb", chance = 7.8 },
		{ "underworld rod", chance = 7.12 },
		{ 23529, chance = 1 }, -- ring of blue plasma
		{ 3098, chance = 9.12 }, -- ring of healing
		{ "strange talisman", chance = 8.11 },
		{ 3092, chance = 7.22 }, -- axe ring
		{ 3050, chance = 6.08 }, -- power ring
		{ 6299, chance = 7.502 }, -- death ring
		{ "garlic necklace", chance = 7.55 },
		{ "platinum amulet", chance = 7.65 },
		{ 23543, chance = 10.59 }, -- collar of green plasma
		{ "strange symbol", chance = 2.64 },
		{ "stone skin amulet", chance = 2.6 },
		{ "necklace of the deep", chance = 1.8 },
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

	armor = 70, mitigation = 1.94,
	defenses = {
		{ heals = { 150, 250 }, chance = 10, effect = "blue magic" },
	},
})
