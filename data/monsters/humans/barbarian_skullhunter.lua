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
		{ "gold coin", chance = 75, count = 30 },
		{ 2920, chance = 61 }, -- torch
		{ "brass helmet", chance = 20.2 },
		{ "knife", chance = 14.9 },
		{ "viking helmet", chance = 8.08 },
		{ "scale armor", chance = 4.08 },
		{ 3114, chance = 3 }, -- skull
		{ 50150, chance = 1.3 }, -- ring of orange plasma
		{ "health potion", chance = 0.837 },
		{ "brown piece of cloth", chance = 0.5 },
		{ 3052, chance = 0.3 }, -- life ring
		{ "crystal sword", chance = 0.1 },
		{ "fur boots", chance = 0.1 },
		{ "ragnir helmet", chance = 0.1 },
	},

	resists = { physical = 10, energy = 20, earth = -10, ice = 50, holy = 10, death = -5 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 60 } },
	},

	armor = 8, mitigation = 0.52,
})
