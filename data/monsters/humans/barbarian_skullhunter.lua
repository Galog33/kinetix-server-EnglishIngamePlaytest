monster("Barbarian Skullhunter", {
	health = 135, experience = 85, speed = 84,
	outfit = { look = 254, body = 77, legs = 96, feet = 114 },
	corpse = 18066,
	mana = 450, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 322, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ragnir, Krimhorn, Bittermor, and Fenrock.",
	},

	retarget = false,
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	says = { "You will become my trophy.", "Fight harder, coward.", "Show that you are a worthy opponent." },

	loot = {
		{ 2920, chance = 6.68 }, -- torch
		{ "gold coin", chance = 8.24, count = 30 },
		{ 3052, chance = 0.3 }, -- life ring
		{ 3114, chance = 3 }, -- skull
		{ "knife", chance = 1.067 },
		{ "brass helmet", chance = 2.2 },
		{ "viking helmet", chance = 0.86 },
		{ "scale armor", chance = 0.44 },
		{ "brown piece of cloth", chance = 0.5 },
		{ "crystal sword", chance = 0.1 },
		{ "fur boots", chance = 0.1 },
		{ "ragnir helmet", chance = 0.1 },
		{ "health potion", chance = 0.1 },
	},

	resists = { physical = 10, energy = 20, earth = -10, ice = 50, holy = 10, death = -5 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 8, mitigation = 0.33,
})
