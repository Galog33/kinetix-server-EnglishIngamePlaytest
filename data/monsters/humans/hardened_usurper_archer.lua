monster("Hardened Usurper Archer", {
	health = 7300, experience = 0, speed = 125,
	outfit = { look = 1316, head = 57, body = 38, legs = 21, feet = 21, addons = 2 },

	prefers = { nearest = 100 },
	distance = 4,
	side = "lion usurper", fights = { "player", "lion" },

	resists = { fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 0, 430 }, range = 7, missile = "burst arrow" },
		{ element = "death", damage = { 160, 485 }, every = 6, chance = 8, range = 7, missile = "small holy" },
		{ element = "death", damage = { 160, 545 }, every = 4, chance = 6, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "ice", damage = { 150, 425 }, every = 4, chance = 6, radius = 3, effect = "ice area", aim = "target" },
	},

	defense = 50,
})
