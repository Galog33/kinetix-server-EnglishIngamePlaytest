monster("Furious Scorpion", {
	health = 15000, experience = 12000, speed = 125,
	outfit = { look = 398 },
	race = "undead",
	corpse = 12512,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "energy" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "gold coin", count = 100 },
		{ "daramian mace", chance = 19.6 },
		{ "steel helmet", chance = 17.6 },
		{ "small emerald", chance = 9.8, count = { 3, 3 } },
		{ "black shield", chance = 3.92 },
	},

	resists = { earth = 70, fire = 20, ice = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
