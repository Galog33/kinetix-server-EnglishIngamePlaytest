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

	says = { "*Hmmmngh!*" },

	loot = {
		{ "crystal coin", chance = 60.5 },
		{ "organic acid", chance = 15.7 },
		{ "dragonbone staff", chance = 5.27 },
		{ "small amethyst", chance = 5.06, count = 3 },
		{ "rotten roots", chance = 4.15 },
		{ "worm sponge", chance = 2.71 },
		{ "blue gem", chance = 2.3 },
		{ "terra boots", chance = 1.65 },
		{ "violet gem", chance = 0.555 },
		{ "jade hammer", chance = 0.514 },
		{ "stone skin amulet", chance = 0.308 },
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

	armor = 107, defense = 100, mitigation = 5.21,
})
