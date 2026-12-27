monster("Liquor Spirit", {
	health = 7000, experience = 0, speed = 125,
	outfit = { look = 986 },
	pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	steady = 95,
	events = { "Evaporate" },

	resists = { death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 35, defense = 35,
})
