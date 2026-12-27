monster("Lion Knight", {
	health = 8200, experience = 0, speed = 130,
	outfit = { look = 1317, body = 78, legs = 57, feet = 57, addons = 1 },
	corpse = 33957,

	prefers = { nearest = 100 },
	side = "lion", fights = { "lion usurper" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 }, effect = "blood" },
		{ element = "holy", damage = { 400, 500 }, every = 6, chance = 12, radius = 3, effect = "holy area" },
		{ element = "holy", damage = { 200, 500 }, every = 4, chance = 10, range = 5, radius = 3, effect = "holy area", missile = "small holy", aim = "target" },
	},

	defense = 86,
})
