monster("Haunter", {
	description = "Haunter",
	health = 8500, experience = 4000, speed = 135,
	outfit = { look = 320 },
	corpse = 9001,

	retarget = { every = 2, chance = 9 },

	says = { "Surrender and I'll end it quick." },

	resists = { death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "energy", damage = { 0, 130 }, chance = 16, radius = 3, effect = "energy hit" },
		-- poison
		{ chance = 16, range = 7, effect = "poison area", missile = "poison" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 25, defense = 20,
	defenses = {
		{ heals = { 100, 155 }, chance = 16, effect = "blue magic" },
		{ hastens = { by = 0.36, lasts = 80 }, chance = 16, effect = "red magic" },
	},
})
