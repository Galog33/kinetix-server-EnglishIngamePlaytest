monster("The Masked Marauder", {
	description = "The Masked Marauder",
	health = 7320, experience = 3500, speed = 125,
	outfit = { look = 234 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "energy", "poison" },

	says = {
		"Didn't you leave your house door open?",
		"Oops, your shoelaces are open!",
		"Look! It's Ferumbras behind you!",
		"Stop! I give up!",
	},

	resists = { energy = 30, fire = 100, holy = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 640 } },
		{ element = "physical", damage = { 38, 150 }, chance = 40, missile = "throwing knife" },
	},

	armor = 25, defense = 35,
	defenses = {
		{ heals = { 75, 125 }, every = 1, chance = 50, effect = "blue magic" },
	},
})
