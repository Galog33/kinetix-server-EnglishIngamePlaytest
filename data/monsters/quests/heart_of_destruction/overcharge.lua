monster("Overcharge", {
	health = 8000, experience = 0, speed = 180,
	outfit = { look = 290 },
	race = "venom",
	pushes_creatures = false,

	retarget = { every = 4, chance = 15 },
	avoids = { "fire", "energy", "poison" },
	events = { "OverchargeDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "physical", damage = { 200, 500 }, chance = 15, radius = 5, effect = "energy loss", missile = "energy ball", aim = "target" },
		{ element = "physical", damage = { 200, 400 }, chance = 20, radius = 7, effect = "poff" },
		{ element = "physical", damage = { 300, 670 }, chance = 20, length = 9, effect = "teleport" },
	},

	armor = 80, defense = 80,
})
