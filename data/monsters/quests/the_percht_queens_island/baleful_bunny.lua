monster("Baleful Bunny", {
	health = 500, experience = 450, speed = 170,
	outfit = { look = 1157 },
	corpse = 30308,
	prey = false,

	bestiary = {
		number = 1742, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Percht Island",
	},

	retarget = { every = 5, chance = 8 },
	flees_below = 15,
	prefers = { nearest = 100 },

	says = { "Borborygmus... borborygmus..." },

	loot = {
		{ "platinum coin" },
		{ "terra amulet", chance = 8.48 },
		{ "snakebite rod", chance = 7.42 },
		{ "leaf star", chance = 7.12, count = 2 },
		{ "lightning pendant", chance = 6.82 },
		{ "strange talisman", chance = 5.76 },
		{ "sacred tree amulet", chance = 2.73 },
		{ "yetislippers", chance = 0.45 },
	},

	resists = { energy = 5, earth = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "physical", damage = { 100, 150 }, chance = 1, radius = 4, effect = "poff", aim = "target" },
		{ element = "fire", damage = { 100, 150 }, chance = 1, radius = 1, effect = "energy area" },
		{ element = "life drain", damage = { 100, 150 }, radius = 4, effect = "blood", aim = "target" },
	},

	armor = 35, defense = 35, mitigation = 1.22,
})
