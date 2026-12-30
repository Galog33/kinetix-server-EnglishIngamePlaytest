monster("Defiler", {
	health = 3650, experience = 3700, speed = 80,
	outfit = { look = 238 },
	race = "venom",
	corpse = 6532,
	light = { level = 3, color = 30 },

	bestiary = {
		number = 289, class = "slime", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Pits of Inferno, The Inquisition Quest (The Vats) and Grounds of Plague.",
	},

	flees_below = 85, steady = 80,
	avoids = { "fire", "energy" },

	says = { "Blubb", "Blubb Blubb" },

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 72 },
		{ "platinum coin", chance = 95, count = 6 },
		{ "demonic essence", chance = 20.32 },
		{ "soul orb", chance = 20 },
		{ "glob of acid slime", chance = 14.21 },
		{ "glob of tar", chance = 12 },
		{ "talon", chance = 5.71 },
		{ "small emerald", chance = 5.366, count = 3 },
		{ 6299, chance = 3.03 }, -- death ring
		{ "small ruby", chance = 3, count = 2 },
		{ "small diamond", chance = 2.439, count = 2 },
		{ 3039, chance = 1.538 }, -- red gem
		{ "yellow gem", chance = 1.219 },
		{ "blue gem", chance = 0.834 },
		{ "green gem", chance = 0.613 },
	},

	resists = { energy = 10, earth = 100, fire = -25, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 150, every = 4 } },
		{ element = "earth", damage = { 160, 270 }, chance = 20, range = 7, missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 400, 640 }, every = 2 }, chance = 15, range = 7, radius = 7, effect = "poison hit" },
		{ element = "earth", damage = { 120, 170 }, chance = 20, radius = 3, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 500, 1000 }, every = 2 }, chance = 10, length = 8, spread = 3, effect = "small plants" },
		{ slows = { by = 0.7, lasts = 15 }, chance = 15, length = 8, spread = 3, effect = "small clouds" },
	},

	armor = 60, defense = 20, mitigation = 2.09,
	defenses = {
		{ heals = { 280, 350 }, chance = 10, effect = "blue magic" },
	},
})
