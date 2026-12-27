monster("Weeper", {
	health = 6800, experience = 5800, speed = 170,
	outfit = { look = 489 },
	race = "fire",
	corpse = 15907,
	light = { level = 5, color = 157 },
	pushes_items = false, prey = false,

	bestiary = {
		number = 882, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 2.",
	},

	prefers = { nearest = 80, random = 20 },
	steady = 70,
	avoids = { "energy" },

	says = { "Moooaaan" },

	loot = {
		{ "small ruby", chance = 15.69, count = 3 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 99 },
		{ 3035, count = 7 }, -- platinum coin
		{ "fire sword", chance = 3.28 },
		{ "fire axe", chance = 2.15 },
		{ "great mana potion", chance = 14.8, count = 2 },
		{ "magma legs", chance = 0.79 },
		{ "magma coat", chance = 0.79 },
		{ "ultimate health potion", chance = 15.44, count = 2 },
		{ "fiery heart", chance = 13.57 },
		{ 12600, chance = 1.32 }, -- coal
		{ "wand of everblazing", chance = 1.48 },
		{ "violet crystal shard", chance = 5.43 },
		{ "brown crystal splinter", chance = 12.1, count = 2 },
		{ "red crystal fragment", chance = 8.88 },
		{ "magma clump", chance = 13.24 },
		{ "blazing bone", chance = 14.89 },
		{ "eye of a weeper", chance = 15.87 },
		{ "prismatic bolt", chance = 10.9, count = 5 },
	},

	resists = { physical = -5, earth = 100, fire = 100, ice = -5, death = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 400, 1000 }, chance = 15, length = 8, effect = "fire attack" },
		{ element = "fire", damage = { 80, 250 }, every = 3, radius = 3, effect = "burning" },
		{ slows = { by = 0.6, lasts = 30 }, chance = 10, length = 5, effect = "blocked hit" },
	},

	armor = 76, defense = 50, mitigation = 2.19,
	defenses = {
		{ invisible = 10, chance = 5, effect = "red magic" },
	},
})
