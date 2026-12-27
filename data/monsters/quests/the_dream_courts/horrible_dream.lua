monster("Horrible Dream", {
	health = 320, experience = 0, speed = 90,
	outfit = { look = 315 },
	race = "venom",
	corpse = 11317,
	pushes_creatures = false,

	retarget = false,
	steady = 85,
	events = { "dreamCourtsDeath" },

	resists = { energy = 10, earth = 80, fire = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "physical", damage = { 35, 60 }, chance = 25, range = 3, radius = 4, effect = "poff" },
		{ "death blob curse", chance = 5, range = 5 },
	},

	armor = 15, defense = 15,
	defenses = {
		{ heals = { 20, 30 }, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Death Blob", chance = 10 },
	},
})
