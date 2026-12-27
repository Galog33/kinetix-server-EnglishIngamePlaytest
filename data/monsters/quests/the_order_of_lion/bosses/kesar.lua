monster("Kesar", {
	description = "Kesar",
	health = 35000, experience = 0, speed = 0,
	outfit = { look = 1317, head = 21, body = 21, legs = 21, feet = 21, addons = 2 },

	prefers = { nearest = 100 },
	steady = 70,
	side = "lion", fights = { "lion usurper" },
	events = { "KesarImmortal" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 750 }, effect = "blood" },
		{ element = "holy", damage = { 450, 750 }, every = 4, chance = 15, length = 8, effect = "holy area" },
		{ element = "death", damage = { 400, 800 }, every = 2.75, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ "singledeathchain", damage = { 250, 530 }, every = 4, chance = 15, range = 5 },
		{ "singleicechain", damage = { 150, 450 }, every = 4, chance = 18, range = 5 },
		{ element = "ice", damage = { 250, 350 }, every = 3.3, chance = 12, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 6, chance = 17, range = 4 },
	},

	armor = 82, defense = 60,
})
