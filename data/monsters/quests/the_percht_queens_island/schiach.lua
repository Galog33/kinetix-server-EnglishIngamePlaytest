monster("Schiach", {
	health = 600, experience = 580, speed = 140,
	outfit = { look = 1162, body = 10, legs = 38, feet = 57, addons = 2 },
	corpse = 30298,
	prey = false,

	bestiary = {
		number = 1741, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Percht Island",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 50,
	avoids = { "fire" },

	says = { "Krik Krik!", "Psh psh psh!!" },

	loot = {
		{ "gold coin", count = 50 },
		{ "broken bell", chance = 11.07 },
		{ "percht horns", chance = 3.96 },
		{ "bright bell", chance = 2.92 },
		{ "glacier kilt", chance = 1.18 },
		{ "glacier robe", chance = 0.63 },
	},

	resists = { fire = -20, ice = 10, holy = -20, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 125 }, chance = 70, range = 7, missile = "snowball" },
		{ element = "ice", damage = { 90, 250 }, chance = 50, length = 3, effect = "giant ice" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, radius = 3, effect = "fire area", aim = "target" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, radius = 4, effect = "explosion hit" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, length = 3, effect = "fire attack" },
	},

	armor = 43, defense = 43, mitigation = 0.78,
})
