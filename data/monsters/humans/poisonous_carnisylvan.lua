monster("Poisonous Carnisylvan", {
	health = 8000, experience = 4400, speed = 105,
	outfit = { look = 1418, head = 23, body = 98, legs = 22, feet = 61, addons = 1 },
	corpse = 36890,

	bestiary = {
		number = 2108, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Forest of Life.",
	},

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "platinum coin", chance = 70, count = 17 },
		{ "carnisylvan bark", chance = 12.04, count = 2 },
		{ "mushroom pie", chance = 8.64 },
		{ "carnisylvan finger", chance = 8.64, count = 4 },
		{ "emerald bangle", chance = 4.97 },
		{ "great spirit potion", chance = 6.81, count = 5 },
		{ "guardian halberd", chance = 4.97 },
		{ 23542, chance = 4.97 }, -- collar of blue plasma
		{ "terra rod", chance = 7.33 },
		{ "underworld rod", chance = 6.28 },
		{ "diamond sceptre", chance = 4.71 },
		{ "fire mushroom", chance = 3.14 },
		{ "knight axe", chance = 5.76 },
		{ "wand of starstorm", chance = 4.71 },
		{ "sacred tree amulet", chance = 2.88 },
		{ 281, chance = 2.09 }, -- giant shimmering pearl (green)
		{ "gemmed figurine", chance = 0.79 },
		{ "human teeth", chance = 0.52 },
	},

	resists = { earth = 25, fire = -15, ice = -5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 480 } },
		{ element = "earth", damage = { 350, 520 }, chance = 40, range = 5, radius = 4, effect = "poison area", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 350, 450 }, chance = 20, range = 5, effect = "poison area", missile = "small earth" },
	},

	armor = 37, defense = 37, mitigation = 1.13,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 8, effect = "green magic" },
	},

	summons = {
		most = 1,
		{ "Carnisylvan Sapling", chance = 70 },
	},
})
