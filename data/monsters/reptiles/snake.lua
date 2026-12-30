monster("Snake", {
	health = 15, experience = 10, speed = 60,
	outfit = { look = 28 },
	corpse = 3998,
	mana = 205, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 28, class = "reptile", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In almost all grassy areas of Tibia. Also found in Rookgaard.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Zzzzzzt" },

	resists = { energy = 20, earth = 40, fire = -10, ice = -10 },

	attacks = {
		{ "melee", damage = { 0, 8 }, over_time = { condition = "poison", total = 15, every = 4 } },
	},

	defense = 5, mitigation = 0.04,
})
