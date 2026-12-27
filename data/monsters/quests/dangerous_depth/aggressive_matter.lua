monster("Aggressive Matter", {
	health = 5000, experience = 0, speed = 115,
	outfit = { look = 615 },
	race = "venom",

	retarget = false,

	resists = { earth = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 58, attack = 50, over_time = { condition = "poison", total = 280, every = 4 } },
		{ element = "earth", damage = { 150, 250 }, chance = 13, range = 7, radius = 3, effect = "poison area", missile = "glooth spear", aim = "target" },
		{ element = "earth", damage = { 150, 230 }, chance = 15, length = 6, effect = "poison area" },
		-- poison
		{ over_time = { condition = "poison", total = { 200, 300 }, every = 2 }, chance = 10, range = 7, effect = "poison area", missile = "poison" },
		{ "rot elemental paralyze", chance = 11 },
	},

	armor = 10, defense = 15,
	defenses = {
		{ heals = { 40, 60 }, chance = 7, effect = "blue magic" },
		{ hastens = { by = 0.47, lasts = 7 }, chance = 9, effect = "smoke" },
	},
})
