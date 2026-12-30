monster("Sopping Carcass", {
	health = 32700, experience = 23425, speed = 210,
	outfit = { look = 1658 },
	race = "undead",
	corpse = 43832,
	pushes_creatures = false,

	bestiary = {
		number = 2396, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Putrefactory.",
	},

	retarget = false,

	says = { "AHCH...AAH!!" },

	loot = {
		{ "crystal coin", chance = 47.049 },
		{ "soul orb", chance = 14.861, count = 3 },
		{ "decayed finger bone", chance = 7.979 },
		{ "lichen gobbler", chance = 7.7 },
		{ "yellow gem", chance = 4.957 },
		{ "rotten roots", chance = 4.929 },
		{ 3039, chance = 4.399 }, -- red gem
		{ "ultimate mana potion", chance = 3.813, count = 3 },
		{ "underworld rod", chance = 2.79 },
		{ "skull helmet", chance = 2.232 },
		{ "ripper lance", chance = 1.953 },
		{ "stone skin amulet", chance = 0.465 },
	},

	resists = { energy = 35, earth = -15, fire = -5, ice = 50, holy = -20, death = 60 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ element = "death", damage = { 1400, 1500 }, chance = 24, radius = 5, effect = "death area" },
		{ element = "ice", damage = { 1200, 1400 }, every = 2.5, chance = 15, radius = 5, effect = "ghostly bite" },
		{ element = "earth", damage = { 900, 1400 }, chance = 25, radius = 5, effect = "big plants" },
		{ element = "death", damage = { 1100, 1550 }, chance = 25, length = 8, spread = 5, effect = "black smoke" },
		{ "ice chain", damage = { 1200, 1500 }, every = 3, chance = 15 },
	},

	armor = 109, defense = 109, mitigation = 5.26,
})
