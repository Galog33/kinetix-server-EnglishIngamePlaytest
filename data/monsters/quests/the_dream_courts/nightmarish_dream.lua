monster("Nightmarish Dream", {
	health = 1000, experience = 0, speed = 100,
	outfit = { look = 78 },
	race = "undead",

	flees_below = 500,
	events = { "dreamCourtsDeath" },

	resists = { energy = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 3, every = 4 } },
		{ element = "life drain", damage = { 100, 200 }, chance = 15, radius = 4, effect = "red sound" },
		{ element = "death", damage = { 55, 350 }, chance = 5, range = 1, radius = 1, effect = "small clouds", aim = "target" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 120, 190 }, chance = 15, effect = "blue magic" },
	},
})
