monster("Spider", {
	health = 20, experience = 12, speed = 76,
	outfit = { look = 30 },
	race = "venom",
	corpse = 5961,
	mana = 210, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 30, class = "vermin", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Almost everywhere, in grass areas, sewers like Carlin sewers, caves like as Ancient Temple, Rookgaard and the Tiquanda Tarantula Caves.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 5,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 65.15, count = 5 },
		{ "spider fangs", chance = 0.96 },
	},

	resists = { fire = -20 },

	attacks = {
		{ "melee", damage = { 0, 9 } },
	},

	armor = 2, defense = 2, mitigation = 0.08,
})
