monster("Hardened Usurper Knight", {
	health = 8200, experience = 0, speed = 130,
	outfit = { look = 1317, head = 57, body = 38, legs = 76, feet = 76, addons = 1 },

	prefers = { nearest = 100 },
	side = "lion usurper", fights = { "player", "lion" },

	resists = { fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, effect = "blood" },
		{ element = "death", damage = { 150, 300 }, every = 6, chance = 9, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 150, 400 }, every = 6, chance = 13, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 8, chance = 12, range = 4 },
	},

	defense = 86,
	defenses = {
		{ heals = { 200, 550 }, every = 4, chance = 40, effect = "blue magic" },
	},
})
