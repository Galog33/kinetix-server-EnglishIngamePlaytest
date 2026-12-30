monster("Jagged Earth Elemental", {
	health = 1500, experience = 1300, speed = 140,
	outfit = { look = 285 },
	race = "undead",
	corpse = 8105,
	pushes_creatures = false,

	retarget = { every = 20, chance = 50 },
	flees_below = 1, steady = 80,

	shouts = { "*STOMP STOMP*" },

	loot = {
		{ "lump of earth", chance = 48.5 },
		{ "gold coin", chance = 27, count = 90 },
		{ "gold coin", chance = 27, count = 90 },
		{ "small stone", chance = 25, count = 10 },
		{ 3130, chance = 18 }, -- twigs
		{ "natural soil", chance = 9 },
		{ "small emerald", chance = 3.75, count = 2 },
		{ "seeds", chance = 1.6 },
		{ "gold coin", chance = 1.5, count = 10 },
		{ "clay lump", chance = 1.05 },
		{ "iron ore", chance = 0.8, count = 2 },
		{ 12600, chance = 0.45 }, -- coal
	},

	resists = { energy = 85, earth = 100, fire = -15, ice = 20, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 100, 250 }, every = 1, chance = 10, length = 6, effect = "stones" },
		{ element = "earth", damage = { 0, 200 }, every = 1, chance = 11, range = 7, radius = 6, effect = "poison area", missile = "small earth", aim = "target" },
	},

	armor = 25, defense = 25,
})
