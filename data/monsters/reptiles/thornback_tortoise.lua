monster("Thornback Tortoise", {
	health = 300, experience = 150, speed = 75,
	outfit = { look = 198 },
	corpse = 6073,
	mana = 490, convinceable = true, illusionable = true,

	bestiary = {
		number = 259, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Laguna Islands, Meriana Gargoyle Cave and one on Nargor.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "white pearl", chance = 1.6 },
		{ "black pearl", chance = 0.8 },
		{ "gold coin", chance = 89.5, count = 48 },
		{ "war hammer", chance = 0.26 },
		{ 3578, chance = 10.8, count = 2 }, -- fish
		{ "white mushroom", chance = 1.2 },
		{ "brown mushroom", chance = 0.7 },
		{ "tortoise egg", chance = 0.79, count = 3 },
		{ 5899, chance = 0.8 }, -- turtle shell
		{ "health potion", chance = 1.6 },
		{ "thorn", chance = 15.98 },
	},

	resists = { physical = 30, earth = 20, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 110 }, over_time = { condition = "poison", total = 40, every = 4 } },
	},

	armor = 24, defense = 40, mitigation = 1.09,
})
