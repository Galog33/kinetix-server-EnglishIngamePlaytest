monster("Exotic Cave Spider", {
	description = "a exotic cave spider",
	health = 1900, experience = 1400, speed = 132,
	outfit = { look = 1344 },
	race = "venom",
	corpse = 35358,

	bestiary = {
		number = 2024, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Exotic cave spider cave.",
	},

	prefers = { nearest = 70, weakest = 20, random = 10 },
	steady = 70,
	avoids = { "fire" },

	loot = {
		{ "platinum coin" },
		{ "poison arrow", chance = 14.6, count = 15 },
		{ "great health potion", chance = 9.6 },
		{ "silver amulet", chance = 4.55 },
		{ "terra boots", chance = 4.4 },
		{ "spider silk", chance = 2.85 },
		{ "terra mantle", chance = 0.85 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 }, over_time = { condition = "poison", total = 250, every = 4 } },
		{ element = "earth", damage = 0, chance = 10, range = 7, radius = 1, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "earth", damage = { 90, 150 }, chance = 20, range = 7, radius = 3, effect = "poison area", aim = "target" },
	},

	armor = 40, defense = 40, mitigation = 2.54,
})
