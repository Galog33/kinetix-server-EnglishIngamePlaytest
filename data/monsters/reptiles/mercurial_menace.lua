monster("Mercurial Menace", {
	health = 18500, experience = 12095, speed = 190,
	outfit = { look = 1561, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39335,

	bestiary = {
		number = 2279, class = "reptile", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Crystal Enigma",
	},

	prefers = { nearest = 100 },
	distance = 3,

	says = { "Shwooo..." },

	loot = {
		{ "Crystal Coin", chance = 24.89, count = 2 },
		{ "Mercurial Wing", chance = 21.5 },
		{ "Terra Boots", chance = 4.25 },
		{ "Silver Brooch", chance = 2.7 },
		{ "Terra Rod", chance = 1.66 },
		{ "Wand of Defiance", chance = 1.23 },
		{ "Dream Blossom Staff", chance = 1.09 },
		{ "Coral Brooch", chance = 1.03 },
		{ "Lightning Boots", chance = 1 },
		{ "Wand of Cosmic Energy", chance = 0.86 },
		{ "Gemmed Figurine", chance = 0.83 },
		{ "Butterfly Ring", chance = 0.8 },
	},

	resists = { physical = 5, energy = -20, earth = -10, fire = 20, ice = 10, holy = 100, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "physical", damage = { 0, 750 }, chance = 75, range = 4, missile = "small stone" },
		{ element = "energy", damage = { 800, 1500 }, every = 3, chance = 40, range = 3, effect = "blue spark" },
		{ "mercurial menace ring", damage = { 500, 700 }, every = 4.5, chance = 37 },
	},

	armor = 91, defense = 110, mitigation = 2.54,
})
