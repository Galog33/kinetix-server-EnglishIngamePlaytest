monster("Hardened Usurper Warlock", {
	health = 7500, experience = 0, speed = 165,
	outfit = { look = 1316, head = 57, body = 38, legs = 21, feet = 21 },

	prefers = { nearest = 100 },
	steady = 70,
	side = "lion usurper", fights = { "player", "lion" },

	resists = { fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, effect = "blood" },
		{ "singledeathchain", damage = { 250, 530 }, every = 6, chance = 7, range = 5 },
		{ "singleicechain", damage = { 150, 450 }, every = 6, chance = 8, range = 5 },
		{ element = "ice", damage = { 200, 450 }, every = 4, chance = 11, radius = 4, effect = "ice attack", missile = "ice", aim = "target" }, -- avalanche
	},

	defense = 50,
})
