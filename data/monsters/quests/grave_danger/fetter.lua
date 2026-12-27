monster("Fetter", {
	health = 13500, experience = 0, speed = 140,
	outfit = { look = 235, head = 20 },
	race = "undead",

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },
	events = { "fetter_death" },

	resists = { physical = 90, energy = -8, earth = 100, fire = -8, ["life drain"] = 100, drown = 100, ice = 1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 308 }, over_time = { condition = "poison", total = 300, every = 4 } },
		{ drunk = 6, chance = 15, radius = 4, effect = "purple sound" },
		{ "spectre drown", chance = 15 },
		{ element = "mana drain", damage = { 100, 600 }, chance = 15, range = 7 },
		{ element = "life drain", damage = { 300, 850 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 100, 700 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.29, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
