monster("Mind-Wrecking Dream", {
	health = 3900, experience = 0, speed = 130,
	outfit = { look = 300 },
	race = "undead",
	corpse = 8127,

	retarget = { every = 5, chance = 20 },
	steady = 80,
	events = { "dreamCourtsDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 } },
		{ element = "physical", damage = { 0, 165 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 350, 720 }, chance = 10, length = 8, effect = "death area" },
		{ element = "physical", damage = { 0, 300 }, chance = 15, length = 7, effect = "explosion" },
		{ element = "death", damage = { 225, 275 }, chance = 10, radius = 4, effect = "death area" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 130, 205 }, chance = 15 },
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
