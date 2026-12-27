monster("Spirit of Earth", {
	health = 1200, experience = 800, speed = 90,
	outfit = { look = 67 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy" },

	says = {
		"Show your strength ... or perish.",
		"You're so soft and vulnerable.",
		"When the dust settles there will only be one.",
	},

	resists = { energy = 50, ice = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
	},
})
