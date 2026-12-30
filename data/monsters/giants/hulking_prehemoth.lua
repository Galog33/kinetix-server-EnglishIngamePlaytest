local beast = {
	health = 20700, experience = 13640, speed = 191,
	outfit = { look = 1553, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39303,

	bestiary = {
		number = 2271, class = "giant", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Sparkling Pools",
	},

	prefers = { nearest = 100 },

	shouts = { "SMAASH!" },

	loot = {
		{ "Crystal Coin", chance = 28.24 },
		{ "Prehemoth Horns", chance = 19.87 },
		{ "Prehemoth Claw", chance = 16.149, count = 2 },
		{ "Ultimate Health Potion", chance = 16.12 },
		{ "Furry Club", chance = 7.05 },
		{ "War Hammer", chance = 4.66 },
		{ "War Axe", chance = 3.04 },
		{ "Doublet", chance = 2.88 },
		{ "Silver Brooch", chance = 1.16 },
		{ "Emerald Bangle", chance = 0.78 },
	},

	resists = { physical = 5, energy = 30, earth = -20, fire = 40, ice = -15, holy = -15, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1250 } },
		{ element = "physical", damage = { 850, 1700 }, every = 3.5, chance = 38, range = 4, missile = "large rock" },
		{ element = "energy", damage = { 600, 1200 }, every = 4.1, chance = 30, radius = 5, effect = "explosion" },
	},

	armor = 84, defense = 84, mitigation = 4.01,
}

monster("Hulking Prehemoth", beast)
monster("Hulking Prehemoth (Primal)", include("primal").beast(beast))
