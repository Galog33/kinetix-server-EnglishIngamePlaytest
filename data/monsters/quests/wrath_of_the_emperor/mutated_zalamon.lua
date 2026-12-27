monster("Mutated Zalamon", {
	description = "Mutated Zalamon",
	health = 155000, experience = 10980, speed = 119,
	outfit = { look = 357 },
	race = "venom",
	corpse = 11429,
	reward_boss = true,

	retarget = { every = 2, chance = 10 },
	events = { "ZalamonDeath" },

	resists = { physical = 5, energy = -10, earth = 100, fire = -10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "earth", damage = { 0, 815 }, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ element = "earth", damage = { 100, 300 }, chance = 10, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ slows = { by = 0.35, lasts = 12 }, every = 4, chance = 20, range = 7, missile = "poison" },
	},

	armor = 70, defense = 65,
	defenses = {
		{ heals = { 20, 560 }, chance = 9, effect = "blue magic" },
		{ becomes = { monster = "Lizard Snakecharmer", lasts = 10 }, chance = 10, effect = "energy hit" },
		{ becomes = { monster = "Lizard Abomination", lasts = 10 }, chance = 10, effect = "energy hit" },
		{ becomes = { monster = "Serpent Spawn", lasts = 10 }, chance = 10, effect = "energy hit" },
		{ becomes = { monster = "Draken Abomination", lasts = 10 }, chance = 10, effect = "energy hit" },
		{ becomes = { monster = "Mutated Zalamon", lasts = 10 }, chance = 10, effect = "energy hit" },
	},
})
