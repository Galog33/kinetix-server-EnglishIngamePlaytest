monster("Sun-Marked Goanna", {
	health = 7800, experience = 7600, speed = 95,
	outfit = { look = 1195 },
	corpse = 31405,
	pushes_items = false,

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "goanna hide with sun symbol" },
		{ "platinum coin", count = 3 },
		{ "envenomed arrow", chance = 50, count = 29 },
		{ "poison dagger", chance = 50 },
		{ "scared frog", chance = 50 },
		{ "earth arrow", chance = 16 }, -- ASSUMED(15.40): the chance
		{ "terra rod", chance = 7.8 }, -- ASSUMED(15.40): the chance
		{ "terra hood", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "terra amulet", chance = 2.9 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 }, over_time = { condition = "poison", total = 19, every = 4 } },
		{ "wave t", damage = { 250, 380 }, chance = 10 },
		{ element = "earth", damage = { 450, 550 }, chance = 12, range = 3, radius = 1, effect = "explosion hit", missile = "earth", aim = "target" },
		{ element = "earth", damage = { 210, 300 }, chance = 15, radius = 5, effect = "groundshaker" },
	},

	armor = 84, defense = 84, mitigation = 4.14,
	defenses = {
		{ hastens = { by = 0.5, lasts = 5 }, chance = 5, effect = "red magic" },
	},
})
