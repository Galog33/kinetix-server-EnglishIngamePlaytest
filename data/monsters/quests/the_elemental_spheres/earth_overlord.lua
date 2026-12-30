monster("Earth Overlord", {
	description = "Earth Overlord",
	health = 4000, experience = 2800, speed = 165,
	outfit = { look = 285 },
	race = "undead",
	corpse = 8105,
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 20, chance = 30 },
	flees_below = 1, steady = 80,

	loot = {
		{ "gold coin", count = 100 },
		{ "gold coin", count = 68 },
		{ "mother soil" },
		{ "platinum coin", chance = 33.333, count = 3 },
		{ "lump of earth", chance = 33.333 },
		{ "shiny stone", chance = 8.333 },
		{ "terra mantle", chance = 1.923 },
		{ 12600, chance = 0.552 }, -- coal
		{ "swamplair armor", chance = 0.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = -25, ice = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 800 }, every = 1, chance = 10, length = 7, effect = "stones" },
		{ element = "earth", damage = { 0, 490 }, every = 1, chance = 9, radius = 6, effect = "big plants" },
		{ slows = { by = 0.75, lasts = 4 }, chance = 20, range = 7, effect = "red magic" },
	},

	armor = 30, defense = 30,
})
