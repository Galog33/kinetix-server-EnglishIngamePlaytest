monster("Orchid Frog", {
	health = 60, experience = 20, speed = 160,
	outfit = { look = 226, head = 71, body = 14, legs = 71, feet = 70 },
	corpse = 6079,
	pushes_items = false, mana = 305, convinceable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 271, class = "amphibic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Meriana, Laguna Islands, and other Shattered Isles.",
	},

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Ribbit!", "Ribbit! Ribbit!" },

	loot = {
		{ "gold coin", chance = 73.23, count = 10 },
		{ "worm", chance = 8 },
	},

	resists = { fire = -10, ice = 10 },

	attacks = {
		{ "melee", damage = { 0, 24 }, effect = "blood" },
	},

	armor = 8, defense = 5, mitigation = 0.44,
})
