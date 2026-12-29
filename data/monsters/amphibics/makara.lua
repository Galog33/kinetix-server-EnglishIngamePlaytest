monster("Makara", {
	health = 5050, experience = 5720, speed = 175,
	outfit = { look = 1565, addons = 3 },
	corpse = 39366,

	bestiary = {
		number = 2262, class = "amphibic", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Temple of the Moon Goddess.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "waddle waddle", "Nihahaha!" },

	loot = {
		{ "platinum coin", count = 18 },
		{ "makara tongue", chance = 10.16 },
		{ "makara fin", chance = 7.42, count = 2 },
		{ "meat", chance = 7.03, count = 2 },
		{ "cyan crystal fragment", chance = 4.3 },
		{ "yellow gem", chance = 4.1 },
		{ "rainbow quartz", chance = 3.32, count = 2 },
		{ "small diamond", chance = 2.34, count = 3 },
		{ "blue gem", chance = 2.15 },
		{ "green crystal shard", chance = 1.95 },
		{ "green crystal fragment", chance = 1.17 },
		{ "sea horse figurine", chance = 0.2 },
	},

	resists = { physical = -10, energy = -15, earth = -15, fire = 5, ice = 25, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 145, 390 } }, -- basic_attack
		{ element = "earth", damage = { 305, 390 }, every = 2.5, chance = 25, radius = 3, effect = "stones", missile = "earth", aim = "target" }, -- stone_shower_ball
		{ element = "earth", damage = { 305, 390 }, every = 3, chance = 20, radius = 5, effect = "stones", missile = "earth", aim = "target" }, -- great_stone_shower_ball
		{ element = "ice", damage = { 360, 390 }, every = 3.5, chance = 20, range = 7, effect = "ice attack", missile = "small ice" }, -- ice_strike
		{ "makarawatersplash", damage = { 380, 455 }, every = 4, chance = 25 }, -- short_water_cone-wave
	},

	armor = 74, defense = 74, mitigation = 1.99,
})
