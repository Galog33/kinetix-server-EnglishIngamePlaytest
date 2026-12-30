monster("Infected Weeper", {
	health = 3000, experience = 1200, speed = 170,
	outfit = { look = 489 },
	race = "fire",
	corpse = 15906,
	light = { level = 5, color = 157 },
	pushes_items = false, prey = false,

	bestiary = {
		number = 897, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Warzone 2.",
	},

	prefers = { nearest = 80, random = 20 },
	steady = 80,
	avoids = { "energy" },

	says = { "Moooaaan" },

	loot = {
		{ "gold coin", count = 198 },
		{ "platinum coin", count = 7 },
		{ 12600, chance = 1.46 }, -- coal
	},

	resists = { physical = 50, energy = 25, earth = 100, fire = 100, ice = -10, death = 30 },
	absorbs = { fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "life drain", damage = { 250, 700 }, chance = 15, length = 5, spread = 3, effect = "red magic" },
		{ element = "fire", damage = { 80, 250 }, chance = 30, radius = 3, effect = "burning" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 10, length = 5, spread = 3, effect = "blocked hit" },
	},

	armor = 76, defense = 45, mitigation = 3.5,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 6,
		{ "Parasite", chance = 10 },
	},
})
