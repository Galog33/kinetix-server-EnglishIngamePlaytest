monster("Avalanche", {
	description = "Avalanche",
	health = 550, experience = 305, speed = 104,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Puny warmblood.", "You will pay for imprisoning me here.", "You're not cool." },

	resists = { energy = -10, earth = 100, fire = 30, ice = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 180 } },
		{ element = "drown", damage = { 10, 50 }, every = 1, length = 5, spread = 6, effect = "energy area" },
		{ slows = { by = 0.4, lasts = 10 }, every = 4, radius = 3, effect = "poff" },
		{ element = "physical", damage = { 0, 40 }, every = 6, range = 5, radius = 1, missile = "large rock", aim = "target" },
	},

	armor = 26, defense = 27,
})
