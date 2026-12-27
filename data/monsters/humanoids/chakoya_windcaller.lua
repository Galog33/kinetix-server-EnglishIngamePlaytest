monster("Chakoya Windcaller", {
	health = 84, experience = 48, speed = 71,
	outfit = { look = 260 },
	corpse = 7320,
	mana = 305, convinceable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 329, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Inukaya, Chyllfroest, Chakoya Iceberg.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Siqsiq ji jusipa!", "Jagura taluka taqua!", "Mupi! Si siyoqua jinuma!", "Quatu nguraka!" },

	loot = {
		{ "gold coin", chance = 71.17, count = 27 },
		{ "brass helmet", chance = 4.39 },
		{ "bone shield", chance = 0.96 },
		{ 3578, chance = 30.79, count = 3 }, -- fish
		{ "northern pike", chance = 0.04 },
		{ "rainbow trout", chance = 0.04 },
		{ "green perch", chance = 0.11 },
		{ "fireproof horn", chance = 0.41 },
	},

	resists = { energy = -15, fire = 50, ice = 100, holy = 20, death = -8 },

	attacks = {
		{ "melee", damage = { 0, 22 } },
		{ element = "ice", damage = { 16, 32 }, chance = 15, range = 7, missile = "ice" },
		-- freeze
		{ over_time = { condition = "freezing", total = { 130, 160 }, every = 2 }, chance = 10, radius = 3, effect = "ice area" },
		{ element = "ice", damage = { 9, 30 }, chance = 10, length = 5, spread = 2, effect = "ice area" },
	},

	armor = 7, defense = 10, mitigation = 0.38,
	defenses = {
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
