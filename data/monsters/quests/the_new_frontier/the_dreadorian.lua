monster("The Dreadorian", {
	description = "The Dreadorian",
	health = 9000, experience = 4000, speed = 185,
	outfit = { look = 234 },
	corpse = 6327,

	retarget = { every = 5, chance = 8 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 64, attack = 100 },
	},

	armor = 25, defense = 35,
	defenses = {
		{ heals = { 100, 150 }, chance = 50, effect = "blue magic" },
	},
})
