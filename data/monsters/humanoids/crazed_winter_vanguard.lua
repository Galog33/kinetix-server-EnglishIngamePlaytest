monster("Crazed Winter Vanguard", {
	health = 5800, experience = 5400, speed = 190,
	outfit = { look = 1137, head = 8, body = 67, legs = 8, feet = 1, addons = 1 },
	corpse = 30122,

	bestiary = {
		number = 1730, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Winter, Dream Labyrinth.",
	},

	avoids = { "fire", "energy", "poison" },

	says = {
		"Nobody will ever escape from this place, muwahaha!!!",
		"These voices… they never stop!",
		" I am getting crazy here...Wa wa wahhh!!!",
	},

	loot = {
		{ "platinum coin", chance = 85, count = 13 },
		{ 30058, chance = 13 }, -- ice flower
		{ "small enchanted ruby", chance = 13.3 },
		{ "miraculum", chance = 10.1 },
		{ "ultimate health potion", chance = 9.3 },
		{ "dream essence egg", chance = 8.5 },
		{ "tiger eye", chance = 6.9 },
		{ "northwind rod", chance = 6 },
		{ "glacier amulet", chance = 5 },
		{ "ice rapier", chance = 6.25 },
		{ "glacier robe", chance = 2.5 },
		{ "elven amulet", chance = 0.72 },
		{ "blue gem", chance = 0.2 },
	},

	resists = { energy = -20, earth = -15, fire = -30, ice = 50, death = 15 },
	reflects = { ice = 70 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "ice", damage = { 100, 300 }, every = 2.5, chance = 30, range = 5, radius = 1, effect = "ice area", aim = "target" },
		{ element = "ice", damage = { 100, 300 }, every = 3, chance = 20, length = 4, effect = "giant ice" },
		{ element = "ice", damage = { 250, 300 }, every = 3.5, chance = 20, radius = 3, effect = "ice area" },
	},

	armor = 77, defense = 20, mitigation = 3.45,
})
