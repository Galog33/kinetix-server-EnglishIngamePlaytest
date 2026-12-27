monster("Somewhat Beatable", {
	health = 3000, experience = 0, speed = 100,
	outfit = { look = 34 },

	retarget = { every = 2, chance = 5 },
	flees_below = 300,
	avoids = { "fire", "energy", "poison" },
	events = { "SomewhatBeatableDeath" },

	resists = { energy = 20, earth = 80, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 40 },
		{ element = "fire", damage = { 60, 140 }, chance = 14, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 100, 170 }, chance = 11, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 25, defense = 38,
	defenses = {
		{ heals = { 40, 70 }, chance = 13, effect = "blue magic" },
	},
})
