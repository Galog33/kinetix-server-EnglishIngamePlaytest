monster("Sphere of Wrath", {
	health = 20000, experience = 0, speed = 60,
	outfit = { look = 979 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	steady = 95,

	resists = { physical = -1, holy = 1 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 0, 500 }, chance = 40, radius = 4, effect = "energy area" },
	},

	armor = 30, defense = 30,
})
