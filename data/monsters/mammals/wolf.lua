monster("Wolf", {
	health = 25, experience = 18, speed = 82,
	outfit = { look = 27 },
	corpse = 5968,
	mana = 255, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 27, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In almost all grass areas in Tibia, also found in Rookgaard and Dawnport.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	says = { "Yoooohhuuuu!", "Grrrrrrr" },

	loot = {
		{ "meat", chance = 70.2, count = 2 },
		{ "wolf paw", chance = 0.98 },
	},

	resists = { ice = -10, holy = 30, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 1, defense = 5, mitigation = 0.08,
})
