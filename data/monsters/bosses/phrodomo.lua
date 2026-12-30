-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Apocalypse.
monster("Phrodomo", {
	description = "Phrodomo",
	health = 150000, experience = 50000, speed = 350,
	outfit = { look = 12, head = 114, body = 80, legs = 79, feet = 114 },
	race = "fire",
	corpse = 6068,
	prey = false,

	boss = { number = 648, rank = "nemesis" },

	says = {
		"NOTHING IS STRONGER THAN MY PURE HATRED.",
		"MORS CERTA, HORA CERTA.",
		"MY RANCOUR WILL DEVOUR YOU.",
	},

	resists = { physical = 20, energy = 100, earth = 100, ice = 60, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2000 } },
	},

	armor = 188, defense = 188,
	defenses = {
		{ hastens = { by = 0.3, lasts = 5 }, chance = 12, effect = "red magic" },
	},
})
