monster("The Dark Dancer", {
	description = "The Dark Dancer",
	health = 805, experience = 435, speed = 85,
	outfit = { look = 58 },
	corpse = 7349,
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "I hope you like my voice!", "Let us dance the dance of death." },

	resists = { fire = 40, death = 1 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 }, over_time = { condition = "poison", total = 220, every = 4 } },
		{ element = "physical", damage = { 60, 95 }, every = 3, chance = 70, range = 5, radius = 1, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "physical", damage = { 60, 95 }, every = 6, chance = 90, range = 5, radius = 1, effect = "death area", missile = "sudden death", aim = "target" },
		{ slows = { by = 0.4, lasts = 10 }, every = 3.5, chance = 35, range = 5, radius = 1, effect = "red magic", aim = "target" },
		{ element = "mana drain", damage = { 2, 110 }, every = 4, chance = 30, range = 5, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 11, defense = 12,
	defenses = {
		{ heals = { 75, 135 }, chance = 45, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 50, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Ghoul", chance = 20 },
	},
})
