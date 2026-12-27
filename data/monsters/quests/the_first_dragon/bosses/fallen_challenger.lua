monster("Fallen Challenger", {
	health = 9000, experience = 0, speed = 150,
	outfit = { look = 231 },
	race = "undead",
	corpse = 775,

	retarget = { every = 5, chance = 8 },
	events = { "FallenDeath" },

	resists = { ice = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 120, attack = 130 },
		{ element = "life drain", damage = { 400, 600 }, every = 1, chance = 13, radius = 1, aim = "target" },
		{ element = "death", damage = { 180, 500 }, every = 3, chance = 34, range = 1, radius = 1, missile = "death", aim = "target" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ heals = { 60, 100 }, every = 5, chance = 25, effect = "blue magic" },
	},
})
