monster("Percht", {
	health = 620, experience = 600, speed = 135,
	outfit = { look = 1161, head = 95, body = 42, legs = 21, feet = 20, addons = 1 },
	corpse = 30296,
	prey = false,

	bestiary = {
		number = 1740, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Percht Island",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 20,

	says = { "Krikik krikik!", "Shzzzp shzzzp shzzp!" },

	loot = {
		{ "gold coin", count = 60 },
		{ "fireworks capsule", chance = 12.36 },
		{ "percht horns", chance = 9.79 },
		{ "grainy fireworks powder", chance = 5.86 },
		{ "broken bell", chance = 5.39 },
		{ "versicolour fireworks powder", chance = 4 },
		{ 30325, chance = 3.19 }, -- dark bell
		{ "blue fireworks powder", chance = 3.16 },
		{ "green fireworks powder", chance = 2.97 },
		{ "purple fireworks powder", chance = 2.1 },
		{ "turquoise fireworks powder", chance = 2 },
		{ "orange fireworks powder", chance = 1.98 },
		{ "red fireworks powder", chance = 1.92 },
		{ "yellow fireworks powder", chance = 1.85 },
		{ "magma amulet", chance = 1.32 },
		{ "magma coat", chance = 1.32 },
		{ "magma monocle", chance = 0.95 },
		{ "magma legs", chance = 0.51 },
	},

	resists = { fire = 10, ice = -20, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "ice", damage = { 100, 125 }, chance = 70, range = 7, missile = "snowball" },
		{ element = "ice", damage = { 90, 250 }, chance = 50, length = 3, effect = "giant ice" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, radius = 3, effect = "fire area", aim = "target" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, radius = 4, effect = "explosion hit" },
		{ element = "fire", damage = { 100, 250 }, chance = 50, length = 3, effect = "fire attack" },
	},

	armor = 40, defense = 40, mitigation = 1.31,
})
