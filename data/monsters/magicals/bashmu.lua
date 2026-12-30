monster("Bashmu", {
	health = 8200, experience = 5000, speed = 200,
	outfit = { look = 1408, body = 50, legs = 42, feet = 79, addons = 3 },
	corpse = 36804,

	bestiary = {
		number = 2100, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Salt Caves.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	steady = 70,

	says = { "Hsssssss!", "Hiss!", "*rattle*" },

	loot = {
		{ "platinum coin", chance = 69.35, count = 24 },
		{ "guardian halberd", chance = 9.16 },
		{ "bashmu feather", chance = 5.32 },
		{ "bashmu tongue", chance = 4.95 },
		{ "sacred tree amulet", chance = 4.28 },
		{ "great spirit potion", chance = 3.84 },
		{ "green crystal shard", chance = 3.47 },
		{ "blue crystal shard", chance = 2.95 },
		{ "small diamond", chance = 2.95 },
		{ "violet gem", chance = 2.73 },
		{ "bashmu fang", chance = 2.07 },
		{ "rainbow quartz", chance = 1.77 },
		{ "terra amulet", chance = 1.77 },
		{ "glacier amulet", chance = 0.96 },
		{ "glorious axe", chance = 0.81 },
		{ 23544, chance = 0.66 }, -- collar of red plasma
		{ "haunted blade", chance = 0.59 },
		{ "magma amulet", chance = 0.52 },
		{ 23542, chance = 0.44 }, -- collar of blue plasma
	},

	resists = { physical = 5, energy = 5, earth = 20, ice = -5, holy = -10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "energy", damage = { 400, 800 }, chance = 50, length = 4, effect = "energy area" },
		{ element = "energy", damage = { 400, 500 }, chance = 40, range = 3, radius = 3, effect = "energy hit" },
		{ element = "earth", damage = { 400, 800 }, chance = 20, range = 7, missile = "earth arrow" },
	},

	armor = 72, defense = 72, mitigation = 3.45,
	defenses = {
		{ heals = { 250, 500 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.34, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
