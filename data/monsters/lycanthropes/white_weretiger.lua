monster("White Weretiger", {
	health = 6100, experience = 5200, speed = 120,
	outfit = { look = 1646, head = 19, body = 59, legs = 113, feet = 94, addons = 2 },
	corpse = 43762,

	bestiary = {
		number = 2387, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 20 },
		{ "weretiger tooth", chance = 13.4 },
		{ "beastslayer axe", chance = 3.97 },
		{ "ham", chance = 5.5, count = 2 },
		{ "moonlight crystals", chance = 7 },
		{ "white gem", chance = 1.65 },
		{ "silver moon coin", chance = 2 },
		{ "blue robe", chance = 1.16 },
		{ "moon pin", chance = 0.66 },
		{ "crystal mace", chance = 0.5 },
		{ 43915, chance = 0.61 }, -- weretiger trophy
	},

	resists = { physical = -5, energy = 25, earth = -20, fire = -15, ice = 40, holy = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 585 } },
		{ "white weretiger ice ring", damage = { 300, 425 }, every = 3.7, chance = 20 },
		{ "energy ring", damage = { 300, 425 }, every = 4.3, chance = 40 },
		{ element = "ice", damage = { 200, 375 }, every = 2.3, chance = 15, radius = 2, effect = "ice area" },
	},

	armor = 83, defense = 30, mitigation = 2.25,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
