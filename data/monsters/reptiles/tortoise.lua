monster("Tortoise", {
	health = 185, experience = 90, speed = 65,
	outfit = { look = 197 },
	corpse = 6072,
	mana = 445, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 258, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Laguna Islands, Fenrock, Port Hope and also can be found behind a wall below the center of Liberty Bay. These cannot be reached.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 59, count = 30 },
		{ "battle hammer", chance = 0.73 },
		{ "plate shield", chance = 2.85 },
		{ 3578, chance = 4.6 }, -- fish
		{ "tortoise egg", chance = 0.77, count = 2 },
		{ 5899, chance = 1.3 }, -- turtle shell
		{ "tortoise shield", chance = 0.2 },
	},

	resists = { physical = 20, earth = 20, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 22, defense = 30, mitigation = 0.51,
})
