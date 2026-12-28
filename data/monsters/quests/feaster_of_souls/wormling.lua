monster("Wormling", {
	health = 5000, experience = 0, speed = 220,
	outfit = { look = 1275 },
	race = "venom",
	corpse = 32733,

	retarget = false,
	prefers = { nearest = 100 },
	steady = 70,

	-- They heal it instead.
	resists = { earth = 100, death = 100 },
	absorbs = { earth = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "physical", damage = { 0, 350 }, every = 1, chance = 40, radius = 2, effect = "poison hit", missile = "small earth" },
		{ drunk = 10, every = 1, chance = 70, range = 7, effect = "energy area", missile = "small earth" },
	},

	armor = 10, defense = 15, mitigation = 0.28,
	defenses = {
		{ hastens = { by = 0.51, lasts = 5 }, every = 10, chance = 40, effect = "green magic" },
	},
})
