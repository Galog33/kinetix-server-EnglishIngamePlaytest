monster("Doomhowl", {
	description = "Doomhowl",
	health = 8500, experience = 3750, speed = 160,
	outfit = { look = 308 },
	corpse = 18326,

	retarget = false,

	resists = { physical = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "physical", damage = { 0, 645 }, chance = 50, radius = 3, effect = "blocked hit" },
		{ element = "physical", damage = 0, every = 4, chance = 20, effect = "green sound" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ hastens = { by = 0.39, lasts = 6 }, chance = 10, effect = "red magic" },
	},
})
