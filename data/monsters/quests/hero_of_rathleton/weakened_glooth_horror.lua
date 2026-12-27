monster("Weakened Glooth Horror", {
	health = 10000, experience = 245, speed = 100,
	outfit = { look = 677 },
	race = "venom",

	retarget = false,
	flees_below = 200,
	events = { "GloothHorror" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 100 },
		{ element = "death", damage = { 300, 600 }, chance = 17, length = 8, effect = "death area" },
		{ element = "death", damage = { 200, 400 }, chance = 11, range = 1, missile = "poison" },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 500, 600 }, chance = 15, effect = "green magic" },
	},
})
