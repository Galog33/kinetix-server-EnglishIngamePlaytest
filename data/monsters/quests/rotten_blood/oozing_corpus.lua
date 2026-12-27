monster("Oozing Corpus", {
	health = 28700, experience = 20600, speed = 220,
	outfit = { look = 1625 },
	race = "undead",
	corpse = 43575,
	light = { level = 4, color = 143 },
	pushes_creatures = false,

	bestiary = {
		number = 2381, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Jaded Roots.",
	},

	retarget = false,

	loot = {
		{ "crystal coin", chance = 6.811 },
		{ "organic acid", chance = 5.811 },
		{ "terra boots", chance = 9.361 },
		{ "small amethyst", chance = 9.732 },
		{ "rotten roots", chance = 9.939 },
		{ "blue gem", chance = 7.423 },
		{ "dragonbone staff", chance = 5.27 },
		{ "worm sponge", chance = 5.502 },
		{ "violet gem", chance = 3.848 },
		{ "jade hammer", chance = 2.326 },
	},

	resists = { physical = 30, energy = -15, earth = 40, fire = 25, ice = -10, holy = -10 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ element = "physical", damage = { 1300, 1700 }, every = 2.5, chance = 20, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "physical", damage = { 1400, 1550 }, chance = 20, length = 8, spread = 3, effect = "groundshaker" },
		{ element = "earth", damage = { 1100, 1550 }, chance = 15, length = 8, spread = 3, effect = "green rings" },
		{ "death chain", damage = { 900, 1300 }, every = 3, chance = 15 },
	},

	armor = 107, defense = 100, mitigation = 3.25,
})
