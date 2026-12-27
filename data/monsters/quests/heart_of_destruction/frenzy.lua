monster("Frenzy", {
	description = "Frenzy",
	health = 8210, experience = 1313, speed = 190,
	outfit = { look = 290 },
	race = "venom",
	reward_boss = true, pushes_creatures = false,

	retarget = { every = 4, chance = 25 },
	events = { "HeartMinionDeath" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1047 } },
		{ "big energy purple wave2", damage = { 0, 730 } },
		{ element = "physical", damage = { 0, 464 }, chance = 20, radius = 4, effect = "energy area" },
		{ element = "physical", damage = 0, chance = 20, radius = 7, effect = "poff" },
	},

	armor = 100, defense = 100,
	defenses = {
		{ heals = { 0, 438 }, chance = 20, effect = "blue magic" },
	},
})
