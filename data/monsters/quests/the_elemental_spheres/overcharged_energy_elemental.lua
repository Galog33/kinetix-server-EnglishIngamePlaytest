monster("Overcharged Energy Elemental", {
	health = 1200, experience = 1300, speed = 150,
	outfit = { look = 290 },
	race = "undead",
	corpse = 8138,
	pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "fire", "energy", "poison" },

	says = { "BZZZZZZZZZZ" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 56 },
		{ "small amethyst", chance = 10, count = 2 },
		{ "berserk potion", chance = 2.173 },
		{ "great health potion", chance = 10 },
		{ "energy soil", chance = 14.285 },
	},

	resists = { energy = 100, earth = -20, fire = 100, ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "energy", damage = { 0, 250 }, every = 1, chance = 11, radius = 4, effect = "purple energy", missile = "energy" },
		{ element = "energy", damage = { 0, 300 }, every = 1, chance = 12, range = 3, effect = "purple energy" },
		{ element = "physical", damage = { 0, 200 }, every = 1, chance = 12, radius = 4, effect = "poff" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
