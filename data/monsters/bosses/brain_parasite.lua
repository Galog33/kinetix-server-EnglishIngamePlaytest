monster("Brain Parasite", {
	health = 7500, experience = 0, speed = 200,
	outfit = { look = 82 },
	race = "venom",
	corpse = 6023,
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },

	resists = { energy = 10, fire = -10, ice = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 78, defense = 78, mitigation = 5.21,
	defenses = {
		{ heals = { 450, 550 }, chance = 15, effect = "blue magic" },
	},
})
