monster("Brother Worm", {
	description = "Brother Worm",
	health = 290000, experience = 30000, speed = 250,
	outfit = { look = 295 },
	race = "undead",
	corpse = 8119,
	reward_boss = true, pushes_creatures = false,

	retarget = false,
	flees_below = 1, steady = 95,

	-- What The Unwelcome resists, it does not.
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 600, 800 }, over_time = { condition = "poison", total = 4, every = 4 } },
		{ element = "earth", damage = { 1125, 2250 }, chance = 30, radius = 6, effect = "biting plant" },
	},

	armor = 10, defense = 15,
	defenses = {
		{ hastens = { by = 0.51, lasts = 20 }, every = 10, chance = 40, effect = "green magic" },
		{ heals = { 350, 600 }, chance = 60, effect = "blue magic" },
	},
})
