monster("Shadow Fiend", {
	health = 3200, experience = 500, speed = 180,
	outfit = { look = 320 },
	race = "undead",
	corpse = 24256,

	retarget = { every = 0.01, chance = 8 },

	resists = { energy = -10, fire = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "life drain", damage = { 200, 300 }, chance = 20, range = 7, effect = "death area" },
		{ "nightstalker paralyze", chance = 19, range = 7 },
	},

	armor = 30, defense = 35, mitigation = 1.18,
	defenses = {
		{ heals = { 150, 185 }, chance = 13, effect = "blue magic" },
	},
})
