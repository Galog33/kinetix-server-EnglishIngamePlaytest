monster("Cosmic Energy Prism D", {
	description = "a cosmic energy prism D",
	health = 1000, experience = 840, speed = 0,
	outfit = { item = 2187 },
	race = "undead",
	pushes_items = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	events = { "EnergyPrismHealthChange", "EnergyPrismDeath" },

	says = { "*Zap!*" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 71 } },
	},

	armor = 50, defense = 50, mitigation = 0.71,
	defenses = {
		{ heals = 1000, chance = 15, effect = "red magic" },
	},
})
