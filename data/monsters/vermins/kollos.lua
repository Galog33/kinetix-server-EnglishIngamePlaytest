monster("Kollos", {
	health = 3800, experience = 2400, speed = 115,
	outfit = { look = 458 },
	race = "venom",
	corpse = 13937,

	bestiary = {
		number = 788, class = "vermin", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Hive, Hive Outpost.",
	},

	prefers = { nearest = 100 },
	steady = 95,
	avoids = { "energy" },

	says = { "Kropp!", "Flzlzlzlzlzlzlz!" },

	loot = {
		{ "platinum coin", chance = 66, count = 3 },
		{ "gold coin", chance = 50, count = 97 },
		{ "gold coin", chance = 49, count = 100 },
		{ "compound eye", chance = 15.72 },
		{ "kollos shell", chance = 15.39 },
		{ "tarsal arrow", chance = 10.21, count = 5 },
		{ "great mana potion", chance = 8.95, count = 4 },
		{ "small ruby", chance = 8.18, count = 2 },
		{ "gold ingot", chance = 5.16 },
		{ "ultimate health potion", chance = 4, count = 3 },
		{ 3098, chance = 3.27 }, -- ring of healing
		{ 282, chance = 2.52 }, -- giant shimmering pearl
		{ "hive scythe", chance = 0.7 },
		{ "buggy backpack", chance = 0.46 },
		{ "calopteryx cape", chance = 0.36 },
		{ "carapace shield", chance = 0.31 },
		{ "steel boots", chance = 0.13 },
	},

	resists = { energy = 10, earth = 100, fire = 30, ice = -7, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 315 } },
		{ element = "physical", damage = { 0, 500 }, chance = 15, range = 7, radius = 3, effect = "explosion hit", missile = "explosion", aim = "target" },
	},

	armor = 52, defense = 35, mitigation = 2.71,
})
