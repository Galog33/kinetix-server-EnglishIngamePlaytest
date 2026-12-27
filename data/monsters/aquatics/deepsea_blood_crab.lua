monster("Deepsea Blood Crab", {
	health = 320, experience = 180, speed = 190,
	outfit = { look = 200 },
	corpse = 6075,
	illusionable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 437, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Svargrond Sea Serpent Area, Drefia. There is also one under Rookgaard Academy, however it is unreachable.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 87, count = 20 },
		{ 3578, chance = 10.45 }, -- fish
		{ "bloody pincers", chance = 6.98 },
		{ "chain armor", chance = 5.02 },
		{ "brass legs", chance = 2.72 },
		{ "white pearl", chance = 0.62 },
	},

	resists = { physical = 5, energy = -5, earth = 100, fire = -10, drown = 100, ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 115 }, effect = "blood" },
	},

	armor = 28, defense = 28, mitigation = 0.56,
})
