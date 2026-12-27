monster("Minotaur Idol", {
	health = 5200, experience = 0, speed = 100,
	outfit = { look = 1011 },
	race = "undead",
	corpse = 25846,
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },
	steady = 95,

	resists = { fire = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 0, 300 }, chance = 20, range = 4, radius = 4, effect = "explosion", missile = "whirling club", aim = "target" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 50, 100 }, chance = 20, effect = "blue magic" },
	},
})
