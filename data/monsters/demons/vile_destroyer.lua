-- ASSUMED(15.40): how often each attack comes, like the Destroyer.
monster("Vile Destroyer", {
	description = "a vile destroyer",
	health = 3700, experience = 2500, speed = 150,
	outfit = { look = 236 },
	race = "undead",
	corpse = 6319,
	prey = false,

	avoids = { "fire", "poison" },

	says = {
		"COME HERE AND DIE!",
		"Destructiooooon!",
		"It's a good day to destroy!",
	},

	resists = { physical = 20, energy = 100, earth = 20, fire = 30, ice = -15, holy = -3, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "physical", damage = { 0, 200 }, chance = 18, range = 7, effect = "explosion hit", missile = "large rock" },
		{ element = "physical", damage = { 0, 200 }, chance = 14, range = 7, radius = 2, effect = "explosion hit", missile = "burst arrow", aim = "target" },
	},

	armor = 35, defense = 35, mitigation = 2.76,
	defenses = {
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
