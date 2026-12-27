monster("Condensed Sins", {
	health = 1500, experience = 0, speed = 80,
	outfit = { look = 315 },
	race = "undead",
	corpse = 11317,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { energy = -10, earth = 100, fire = -10, ["life drain"] = 100, ice = 20, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 350, 600 }, every = 3.5, chance = 25, range = 3, radius = 4, effect = "poff" },
		{ "death blob curse", chance = 5, range = 5 },
		{ "boss lesser hex", every = 4, chance = 20, range = 7 },
	},

	armor = 10, defense = 10,
})
