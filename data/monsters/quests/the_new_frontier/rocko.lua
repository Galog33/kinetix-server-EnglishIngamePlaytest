monster("Rocko", {
	description = "Rocko",
	health = 10000, experience = 3400, speed = 90,
	outfit = { look = 67 },
	corpse = 6005,

	retarget = { every = 2, chance = 9 },

	resists = { physical = 15, energy = 25, earth = 100, fire = 30, ice = 20, holy = 10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 28, attack = 100 },
		{ element = "earth", damage = { 0, 125 }, chance = 20, length = 8, spread = 3, effect = "poison area" },
		{ element = "physical", damage = { 0, 411 }, chance = 20, length = 8, spread = 3, effect = "groundshaker" },
	},

	armor = 10, defense = 18,
})
