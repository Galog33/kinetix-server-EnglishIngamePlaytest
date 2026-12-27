monster("Condensed Sin", {
	health = 12000, experience = 0, speed = 160,
	outfit = { look = 315 },
	race = "undead",

	retarget = false,
	prefers = { nearest = 100 },

	resists = { energy = -10, earth = 100, fire = -10, ["life drain"] = 100, ice = 20, death = 100 },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "mana drain", damage = { 450, 550 }, every = 5, chance = 40, length = 3, effect = "sleep" },
		{ element = "death", damage = { 250, 450 }, chance = 30, range = 1, missile = "death" },
		{ element = "earth", damage = { 250, 450 }, chance = 30, range = 1, missile = "poison" },
		{ element = "earth", damage = { 600, 800 }, every = 4, chance = 50, range = 3, radius = 2, effect = "poison hit" },
		{ "boss lesser hex", every = 4, chance = 20, range = 7 },
	},

	armor = 10, defense = 10,
})
