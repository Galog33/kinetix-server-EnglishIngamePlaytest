monster("Animated Feather", {
	health = 13000, experience = 9860, speed = 210,
	outfit = { look = 1058 },
	race = "ink",
	corpse = 28578,
	light = { level = 4, color = 179 },

	bestiary = {
		number = 1671, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "The Secret Library (ice section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire" },

	says = { "*scribble scribble*", "*scraaaatch*" },

	loot = {
		{ "platinum coin", chance = 87, count = 21 },
		{ "small sapphire", chance = 39.8, count = 12 },
		{ "ultimate mana potion", chance = 17.4, count = 2 },
		{ 7441, chance = 14.2 }, -- ice cube
		{ "quill", chance = 13.5 },
		{ 3051, chance = 8.7 }, -- energy ring
		{ 3051, chance = 8.7 }, -- energy ring
		{ "glacier mask", chance = 7.53 },
		{ "small diamond", chance = 4.72, count = 12 },
		{ "diamond sceptre", chance = 4.63 },
		{ "life crystal", chance = 3.65 },
		{ "glacier amulet", chance = 3 },
		{ "crystal mace", chance = 2.89 },
		{ "golden mug", chance = 2.6 },
		{ "hailstorm rod", chance = 2.53 },
		{ "glacial rod", chance = 0.965 },
		{ "sapphire hammer", chance = 0.888 },
		{ 28570, chance = 0.5, count = 10 }, -- glowing rune
		{ "glowing rune", chance = 0.5, count = 10 },
		{ "leviathan's amulet", chance = 0.367 },
		{ "crystalline armor", chance = 0.188 },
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

	armor = 79, defense = 40, mitigation = 3.22,
})
