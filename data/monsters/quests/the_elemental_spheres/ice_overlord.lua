monster("Ice Overlord", {
	description = "Ice Overlord",
	health = 4000, experience = 2800, speed = 195,
	outfit = { look = 11 },
	race = "undead",
	corpse = 8137,
	light = { level = 4, color = 143 },
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "energy" },

	loot = {
		{ "flawless ice crystal" },
		{ "gold coin", chance = 50, count = 38 },
		{ "platinum coin", chance = 50, count = 3 },
		{ "crystalline armor", chance = 0.79 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = -25, earth = 100, fire = 100, drown = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ slows = { by = 0.8, lasts = 5 }, chance = 18, radius = 6, effect = "ice tornado" },
		{ element = "ice", damage = { 50, 400 }, every = 1, chance = 9, range = 7, effect = "ice attack", missile = "small ice" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
