monster("Energy Overlord", {
	description = "Energy Overlord",
	health = 4000, experience = 2800, speed = 145,
	outfit = { look = 290 },
	race = "undead",
	corpse = 8138,
	light = { level = 4, color = 203 },
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,

	loot = {
		{ "gold coin", count = 64 },
		{ "pure energy" },
		{ "platinum coin", chance = 25, count = 2 },
		{ "voltage armor", chance = 0.45 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 100, earth = -10, fire = 20, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "energy", damage = { 0, 800 }, chance = 25, length = 7, effect = "purple energy" },
		{ element = "energy", damage = { 0, 200 }, every = 1, chance = 11, range = 3, effect = "purple energy" },
		{ element = "earth", damage = { 50, 200 }, every = 1, chance = 9, radius = 5, effect = "big plants" },
	},

	armor = 40, defense = 40,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
