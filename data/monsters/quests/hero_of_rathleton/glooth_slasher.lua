monster("Glooth Slasher", {
	health = 2700, experience = 2200, speed = 130,
	outfit = { look = 600 },
	race = "venom",
	corpse = 20972,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 50 },
		{ "melee", skill = 86, attack = 100, chance = 2 },
		{ element = "energy", damage = { 125, 245 }, chance = 25, range = 7, missile = "energy" },
		{ "war golem skill reducer", chance = 16 },
		{ "war golem electrify", chance = 9, range = 7 },
	},

	armor = 40, defense = 45,
	defenses = {
		{ hastens = { by = 0.404, lasts = 4 }, chance = 13, effect = "red magic" },
		{ heals = { 200, 250 }, chance = 20, effect = "blue magic" },
	},
})
