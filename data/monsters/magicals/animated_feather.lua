monster("Animated Feather", {
	health = 13000, experience = 9860, speed = 210,
	outfit = { look = 1058 },
	race = "ink",
	corpse = 28578,
	light = { level = 4, color = 179 },

	bestiary = {
		number = 1671, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	loot = {
		{ "small sapphire", chance = 8.7, count = 5 },
		{ "platinum coin", chance = 87, count = 50 },
		{ 28570, chance = 0.5, count = 10 }, -- glowing rune
		{ 3051, chance = 8.7 }, -- energy ring
		{ 7441, chance = 4 }, -- ice cube
		{ "shard", chance = 0.25, count = 3 },
		{ "glacier mask", chance = 0.25 },
		{ "hailstorm rod", chance = 0.25 },
		{ "life crystal", chance = 8.7 },
		{ "great mana potion", chance = 0.9, count = 6 },
		{ "golden mug", chance = 0.5 },
		{ "glowing rune", chance = 0.5, count = 10 },
		{ 3051, chance = 8.7 }, -- energy ring
		{ "quill", chance = 0.25 },
		{ "small diamond", chance = 0.5, count = 5 },
	},

	resists = { fire = -18, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 200 }, every = 1, chance = 15, range = 7, missile = "ice" },
		{ element = "ice", damage = { 200, 780 }, every = 1, chance = 10, range = 7, effect = "ice attack", missile = "small ice" },
		{ element = "ice", damage = { 200, 275 }, every = 1, chance = 10, length = 3, spread = 2, effect = "ice attack" },
		{ element = "ice", damage = { 230, 680 }, every = 1, chance = 12, range = 7, radius = 3, effect = "ice tornado", missile = "small ice" },
	},

	armor = 79, defense = 40, mitigation = 2.02,
})
