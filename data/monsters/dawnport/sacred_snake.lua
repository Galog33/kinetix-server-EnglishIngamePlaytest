monster("Sacred Snake", {
	health = 10, experience = 0, speed = 60,
	outfit = { look = 28 },
	corpse = 21474,
	illusionable = true, pushes_creatures = false,

	retarget = false,

	loot = {
		{ "eggs of a sacred snake", count = 20 },
	},

	resists = { energy = 20, earth = 40, fire = -10, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 8 }, over_time = { condition = "poison", total = 1, every = 4 } },
	},

	defense = 5, mitigation = 0.03,
})
