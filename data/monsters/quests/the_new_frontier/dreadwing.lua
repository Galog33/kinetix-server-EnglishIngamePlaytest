monster("Dreadwing", {
	description = "Dreadwing",
	health = 8500, experience = 3750, speed = 122,
	outfit = { look = 307 },
	corpse = 8915,

	retarget = { every = 2, chance = 10 },
	flees_below = 100,

	says = { "More blood! More!" },

	resists = { earth = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 240 }, over_time = { condition = "poison", total = 6, every = 4 } },
		{ element = "earth", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ element = "drown", damage = { 130, 237 }, chance = 15, radius = 6, effect = "white sound" },
		{ "mutated bat curse", chance = 10 },
		-- poison
		{ over_time = { condition = "poison", total = 12, every = 2 }, chance = 15, length = 4, spread = 3, effect = "poison area" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
