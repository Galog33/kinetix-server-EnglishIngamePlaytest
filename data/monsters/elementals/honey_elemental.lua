monster("Honey Elemental", {
	health = 2560, experience = 2400, speed = 100,
	outfit = { look = 1733 },
	race = "undead",
	corpse = 48112,


	bestiary = {
		number = 2551, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Chocolate Mines",
	},

	avoids = { "energy" },

	says = { "*Squelch*", "**Slurp**" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 85, count = 8 },
		{ "strong health potion", chance = 4.62 },
		{ 5902, chance = 3.87 }, -- honeycomb
		{ "small emerald", chance = 3.76, count = 2 },
		{ "small diamond", chance = 3.01 },
		{ "might ring", chance = 2.45 },
		{ 48253, chance = 1.18 }, -- beijinho
		{ 818, chance = 1.07 }, -- magma boots
		{ 821, chance = 0.756 }, -- magma legs
		{ "terra amulet", chance = 0.54 },
		{ 48250, chance = 0.433, count = 6 }, -- dark chocolate coin
		{ 3280, chance = 0.43 }, -- fire sword
	},

	resists = { physical = 30, energy = -10, earth = 20, fire = 20, ice = -5, holy = 5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 260 } },
		{ element = "fire", damage = { 125, 235 }, chance = 20, radius = 4, effect = "yellow rings" },
	},

	armor = 34, defense = 20, mitigation = 1.61,
})
