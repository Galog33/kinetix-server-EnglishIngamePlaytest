monster("Muddy Earth Elemental", {
	health = 650, experience = 450, speed = 130,
	outfit = { look = 301 },
	race = "undead",
	corpse = 8105,
	illusionable = true, pushes_creatures = false,

	retarget = { every = 20, chance = 50 },
	flees_below = 1, steady = 80,

	loot = {
		{ "small stone", chance = 40, count = 5 },
		{ "gold coin", chance = 24.5, count = 80 },
		{ "gold coin", chance = 24.5, count = 47 },
		{ 3129, chance = 22 }, -- some leaves
		{ "lump of earth", chance = 20.4 },
		{ "natural soil", chance = 3.75 },
		{ "clay lump", chance = 0.859 },
		{ 12600, chance = 0.45 }, -- coal
	},

	resists = { energy = 85, earth = 100, fire = -15, ice = 20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "earth", damage = { 25, 155 }, chance = 15, range = 7, radius = 2, effect = "stones", aim = "target" },
		-- poison
		{ over_time = { condition = "poison", total = { 0, 26 }, every = 1 }, every = 1, chance = 10, length = 6, effect = "groundshaker" },
	},

	armor = 30, defense = 30,
})
