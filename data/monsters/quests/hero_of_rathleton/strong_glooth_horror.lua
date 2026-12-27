monster("Strong Glooth Horror", {
	health = 20000, experience = 1500, speed = 100,
	outfit = { look = 677 },
	race = "venom",

	retarget = false,
	flees_below = 200,
	events = { "GloothHorror" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 100 },
		{ element = "death", damage = { 300, 500 }, chance = 10, range = 1, missile = "poison" },
		-- poison
		{ over_time = { condition = "poison", total = { 500, 800 }, every = 2 }, chance = 12, radius = 8, effect = "poison hit" },
		{ drunk = 15, chance = 8, radius = 8, effect = "poison hit" },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 500, 700 }, chance = 15, effect = "green magic" },
	},
})
