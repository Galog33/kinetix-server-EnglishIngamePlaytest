monster("Schiach", {
	health = 600, experience = 580, speed = 140,
	outfit = { look = 1162, body = 10, legs = 38, feet = 57, addons = 2 },
	corpse = 30301,
	prey = false,

	bestiary = {
		number = 1741, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Percht Island",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire" },

	says = { "Krik Krik!", "Psh psh psh!!" },

	loot = {
		{ "gold coin", count = 50 },
		{ "fireworks capsule", chance = 13.7 },
		{ "broken bell", chance = 11.07 },
		{ "grainy fireworks powder", chance = 8.16 },
		{ "versicolour fireworks powder", chance = 4.83 },
		{ "rainbow quartz", chance = 4.25, count = 2 },
		{ "percht horns", chance = 3.96 },
		{ "turquoise fireworks powder", chance = 3.53 },
		{ "blue fireworks powder", chance = 3.51 },
		{ "bright bell", chance = 2.92 },
		{ "green fireworks powder", chance = 2.54 },
		{ "purple fireworks powder", chance = 2.43 },
		{ "yellow fireworks powder", chance = 2.42 },
		{ "orange fireworks powder", chance = 2.27 },
		{ "red fireworks powder", chance = 2.02 },
		{ "glacier kilt", chance = 1.18 },
		{ "glacier robe", chance = 0.63 },
		{ "glacial rod", chance = 0.521 },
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

	armor = 43, defense = 43, mitigation = 1.22,
})
