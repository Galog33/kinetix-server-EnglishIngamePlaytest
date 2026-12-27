monster("Cosmic Energy Prism B Invu", {
	name = "Cosmic Energy Prism B",
	description = "cosmic energy prism B",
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
