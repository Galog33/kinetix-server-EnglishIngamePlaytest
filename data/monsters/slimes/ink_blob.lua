monster("Ink Blob", {
	health = 9500, experience = 14450, speed = 190,
	outfit = { look = 1064 },
	race = "ink",
	corpse = 28601,
	pushes_creatures = false,

	bestiary = {
		number = 1658, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (earth, fire and ice sections)",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	steady = 85,
	avoids = { "energy" },

	says = { "*sluurp!*", "*blip, blub*" },

	loot = {
		{ "platinum coin", chance = 120, count = 4 },
		{ "envenomed arrow", chance = 69.5, count = 50 },
		{ "small diamond", chance = 66.8, count = 7 },
		{ "small topaz", chance = 49.7, count = 3 },
		{ 28568, chance = 43.9, count = 4 }, -- inkwell
		{ "poisonous slime", chance = 35.5, count = 9 },
		{ 282, chance = 15.5, count = 3 }, -- giant shimmering pearl (brown)
		{ "terra hood", chance = 5.67 },
		{ "terra boots", chance = 5.24 },
		{ "blue gem", chance = 4.7 },
		{ "terra legs", chance = 2.86 },
		{ "protection amulet", chance = 1.2, count = 4 },
		{ "sacred tree amulet", chance = 1.2, count = 4 },
		{ "stone skin amulet", chance = 1.2, count = 4 },
		{ "clay lump", chance = 1.2, count = 4 },
		{ "springsprout rod", chance = 0.79, count = 4 },
		{ "terra mantle", chance = 0.55, count = 4 },
		{ "terra amulet", chance = 0.397, count = 4 },
		{ "swamplair armor", chance = 0.113 },
	},

	resists = { energy = -8, earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 45, attack = 40, over_time = { condition = "poison", total = 280, every = 4 } },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 580 }, every = 2 }, chance = 13, radius = 4, effect = "poison area" },
		{ element = "earth", damage = { 285, 480 }, chance = 11, radius = 3, effect = "green rings", missile = "envenomed arrow", aim = "target" },
		{ element = "earth", damage = { 260, 505 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 70, defense = 15, mitigation = 3.22,
	defenses = {
		{ heals = { 20, 30 }, chance = 5, effect = "blue magic" },
	},
})
