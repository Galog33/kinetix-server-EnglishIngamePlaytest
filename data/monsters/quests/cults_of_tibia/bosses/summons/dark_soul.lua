monster("Dark Soul", {
	health = 5000, experience = 0, speed = 81,
	outfit = { look = 714 },
	race = "undead",
	corpse = 25774,
	illusionable = true, pushes_creatures = false,

	retarget = false,
	flees_below = 250,

	immune = { "paralysis", "invisibility" },

	armor = 10, defense = 15,
	defenses = {
		{ hastens = { by = 0.24, lasts = 20 }, chance = 8, effect = "green magic" },
		{ heals = { 200, 250 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
