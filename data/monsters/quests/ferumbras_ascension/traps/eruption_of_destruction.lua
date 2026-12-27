monster("Eruption of Destruction", {
	health = 8500, experience = 0, speed = 60,
	outfit = { item = 391 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ slows = { by = 0.6, lasts = 15 }, chance = 25, radius = 7, effect = "energy loss" },
		{ "eruption of destruction explosion", damage = { 1800, 2200 }, every = 10 },
	},

	armor = 30, defense = 30,
})
