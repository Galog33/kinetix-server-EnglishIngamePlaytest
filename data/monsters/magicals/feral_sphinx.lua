monster("Feral Sphinx", {
	health = 9800, experience = 8800, speed = 160,
	outfit = { look = 1188, head = 76, body = 75, legs = 57, addons = 2 },
	corpse = 31658,

	bestiary = {
		number = 1807, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh, south of Issavi.",
	},

	prefers = { nearest = 100 },

	says = { "I am not as kind as my sisters!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "green crystal shard", chance = 8.74 },
		{ "cyan crystal fragment", chance = 8.62 },
		{ 3039, chance = 8.39 }, -- red gem
		{ "magma amulet", chance = 6.06 },
		{ "wand of inferno", chance = 5.71 },
		{ "small sapphire", chance = 5.59, count = 2 },
		{ "dragon necklace", chance = 5.59 },
		{ "blue gem", chance = 5.48 },
		{ "sphinx feather", chance = 5.48 },
		{ "sphinx tiara", chance = 5.24 },
		{ "fire axe", chance = 4.2 },
		{ "wand of draconia", chance = 2.91 },
		{ "green gem", chance = 2.68 },
		{ "magma monocle", chance = 1.4 },
		{ "magma boots", chance = 1.28 },
		{ "small enchanted emerald", chance = 1.05, count = 2 },
		{ "magma legs", chance = 0.93 },
	},

	resists = { fire = 20, ice = -15, holy = 20, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ "fire wave", damage = { 350, 500 }, chance = 15 },
		{ element = "energy", damage = { 300, 500 }, chance = 25, radius = 4, effect = "energy area" },
		{ element = "fire", damage = { 350, 550 }, chance = 20, range = 1, missile = "fire" },
		{ element = "holy", damage = { 400, 580 }, chance = 18, length = 6, spread = 3, effect = "holy area" },
	},

	armor = 90, defense = 90, mitigation = 2.69,
	defenses = {
		{ heals = { 200, 425 }, chance = 20, effect = "blue magic" },
	},
})
