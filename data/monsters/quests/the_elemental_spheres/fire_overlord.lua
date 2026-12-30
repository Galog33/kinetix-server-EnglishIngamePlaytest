monster("Fire Overlord", {
	description = "Fire Overlord",
	health = 4000, experience = 2800, speed = 150,
	outfit = { look = 243 },
	race = "fire",
	corpse = 8136,
	light = { level = 5, color = 212 },
	reward_boss = true,

	retarget = { every = 5, chance = 8 },

	loot = {
		{ "eternal flames" },
		{ "fiery heart" },
		{ "gold coin", chance = 50, count = 75 },
		{ "platinum coin", chance = 50, count = 3 },
		{ "lavos armor", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ 12600, chance = 1.4 }, -- coal. ASSUMED(15.40): the chance
		{ "magma coat", chance = 0.819 },
	},

	resists = { physical = 1, energy = 20, earth = 80, fire = 100, ice = -25, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 }, over_time = { condition = "fire", total = 650, every = 9 } },
		{ leaves = "fire field", chance = 15, range = 7, radius = 4, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 300, 900 }, every = 1, chance = 15, length = 1, effect = "fire attack" },
		{ element = "fire", damage = { 200, 350 }, every = 1, chance = 13, radius = 4, effect = "fire area", aim = "target" },
	},

	armor = 25, defense = 25,
})
