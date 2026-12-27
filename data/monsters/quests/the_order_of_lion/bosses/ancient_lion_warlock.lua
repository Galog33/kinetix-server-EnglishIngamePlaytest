monster("Ancient Lion Warlock", {
	health = 8500, experience = 0, speed = 165,
	outfit = { look = 1316, body = 78, legs = 96, feet = 76 },
	corpse = 33965,

	prefers = { nearest = 100 },
	steady = 70,
	side = "lion", fights = { "lion usurper" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, effect = "blood" },
		{ element = "holy", damage = { 200, 500 }, every = 6, chance = 22, range = 7, radius = 4, effect = "holy area", aim = "target" },
		{ element = "holy", damage = { 400, 500 }, every = 6, chance = 12, range = 7, effect = "holy" },
		{ element = "ice", damage = { 200, 450 }, every = 4, chance = 12, radius = 4, effect = "ice attack", missile = "ice", aim = "target" }, -- avalanche
	},

	defense = 50,
})
