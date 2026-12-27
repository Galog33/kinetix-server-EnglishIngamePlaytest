monster("Ancient Lion Archer", {
	health = 9000, experience = 0, speed = 125,
	outfit = { look = 1316, body = 78, legs = 57, feet = 57, addons = 2 },
	corpse = 33961,

	prefers = { nearest = 100 },
	distance = 6,
	side = "lion", fights = { "lion usurper" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 0, 400 }, range = 7, missile = "burst arrow" },
		{ element = "holy", damage = { 200, 500 }, every = 6, chance = 22, range = 7, radius = 4, effect = "holy area", aim = "target" },
		{ element = "holy", damage = { 400, 500 }, every = 4, chance = 12, range = 7, effect = "holy" },
		{ element = "ice", damage = { 400, 500 }, every = 4, chance = 17, radius = 3, effect = "ice area" },
	},

	defense = 86,
})
