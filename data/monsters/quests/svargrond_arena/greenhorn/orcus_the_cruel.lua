monster("Orcus the Cruel", {
	description = "Orcus the Cruel",
	health = 480, experience = 280, speed = 115,
	outfit = { look = 59 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = { "Ocrus will rule!", "I'll kill you slow and painful." },

	resists = { energy = 20, earth = -20, fire = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
		{ element = "physical", damage = { 0, 70 }, chance = 40, range = 5, radius = 1, missile = "throwing knife", aim = "target" },
	},

	armor = 39, defense = 40,
})
