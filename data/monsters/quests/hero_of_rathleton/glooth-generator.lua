monster("Glooth-Generator", {
	health = 12000, experience = 0, speed = 0,
	outfit = { item = 20710 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 2, chance = 5 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "energy", damage = { 200, 600 }, chance = 18, radius = 2, effect = "energy area" },
	},

	armor = 50, defense = 50,
	defenses = {
		{ "glooth-generator summon", every = 1 },
	},
})
