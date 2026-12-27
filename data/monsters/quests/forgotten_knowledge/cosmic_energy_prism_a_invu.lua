monster("Cosmic Energy Prism A Invu", {
	name = "Cosmic Energy Prism A",
	description = "cosmic energy prism A",
	health = 1000, experience = 840, speed = 0,
	outfit = { item = 2187 },
	race = "venom",
	attackable = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,

	says = { "*Zap!*" },

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ice = 50, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	armor = 50, defense = 50,
})
