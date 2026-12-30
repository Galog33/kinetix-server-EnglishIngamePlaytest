-- ASSUMED(15.40): how it attacks, its speed, armor, like the Werepanther.
monster("Rakesh Moonfang", {
	description = "Rakesh Moonfang",
	health = 25500, experience = 25500, speed = 125,
	outfit = { look = 1648, body = 10, legs = 52, feet = 85 },
	corpse = 43758,
	prey = false,

	boss = { number = 2855, rank = "bane" },

	avoids = { "poison" },

	says = {
		"It burns! But it makes me stronger!",
		"The moon broke and I followed!",
		"The silver... it calls me!",
	},

	resists = { energy = 20, earth = -25, fire = -15, ice = 20, holy = -25, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ element = "fire", damage = { 300, 600 }, chance = 16, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 300, 650 }, chance = 14, length = 4, spread = 3, effect = "slash" },
	},

	armor = 72, defense = 72, mitigation = 3.26,
	defenses = {
		{ heals = { 200, 400 }, chance = 15, effect = "blue magic" },
	},
})
