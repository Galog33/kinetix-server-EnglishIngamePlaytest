monster("Containment Crystal", {
	health = 20000, experience = 0, speed = 0,
	outfit = { item = 7805 },
	race = "undead",

	retarget = { every = 4, chance = 20 },
	steady = 95,

	resists = { energy = 95, fire = -10, death = 95 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 100, 220 }, chance = 40, radius = 3, effect = "purple energy" },
	},

	armor = 35, defense = 50,
})
