monster("Sand Vortex", {
	health = 20000, experience = 0, speed = 70,
	outfit = { item = 23482 },
	race = "venom",
	pushes_items = false, pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	steady = 95,
	avoids = { "energy", "poison" },

	reflects = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 200 }, chance = 10, radius = 4, effect = "poff" },
		{ slows = { by = 0.65, lasts = 5 }, chance = 20, radius = 4, effect = "poff" },
		{ drunk = 5, chance = 10, range = 1 },
	},

	armor = 30, defense = 30,
})
