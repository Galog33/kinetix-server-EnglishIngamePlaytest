monster("Barbarian Headsplitter", {
	health = 100, experience = 85, speed = 84,
	outfit = { look = 253, head = 115, body = 86, legs = 119, feet = 113 },
	corpse = 18062,
	mana = 450, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 333, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Krimhorn, Bittermor, Ragnir, and Fenrock.",
	},

	retarget = false,
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "I will regain my honor with your blood!", "Surrender is not option!", "Its you or me!", "Die! Die! Die!" },

	loot = {
		{ 2920, chance = 60.3 }, -- torch
		{ "gold coin", chance = 75.6, count = 30 },
		{ 3052, chance = 0.23 }, -- life ring
		{ "knife", chance = 14.89 },
		{ "brass helmet", chance = 20.14 },
		{ "viking helmet", chance = 5.02 },
		{ 3114, chance = 8, count = 2 }, -- skull
		{ "scale armor", chance = 4.06 },
		{ "brown piece of cloth", chance = 0.98 },
		{ "fur boots", chance = 0.09 },
		{ "krimhorn helmet", chance = 0.11 },
		{ "health potion", chance = 0.56 },
	},

	resists = { energy = 20, earth = -10, ice = 50, holy = 20, death = -10 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "physical", damage = { 0, 60 }, chance = 15, range = 7, radius = 1, missile = "whirling axe", aim = "target" },
	},

	armor = 7, mitigation = 0.56,
})
