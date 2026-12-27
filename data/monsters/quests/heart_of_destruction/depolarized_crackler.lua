monster("Depolarized Crackler", {
	health = 15000, experience = 30000, speed = 180,
	outfit = { look = 290 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	events = { "DepolarizedTransform", "DepolarizedDeath" },

	resists = { energy = 100, earth = -1, holy = -9, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 400 } },
		{ element = "physical", damage = { 180, 500 }, chance = 20, radius = 6, effect = "energy loss", missile = "energy ball", aim = "target" },
		{ element = "physical", damage = { 300, 700 }, chance = 15, length = 10, effect = "teleport" },
		{ element = "physical", damage = { 180, 350 }, chance = 20, radius = 8, effect = "poff" },
	},

	armor = 80, defense = 80,
})
