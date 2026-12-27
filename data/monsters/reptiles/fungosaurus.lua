monster("Fungosaurus", {
	health = 30000, experience = 0, speed = 182,
	outfit = { look = 1555, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39311,

	prefers = { nearest = 100 },

	says = { "Rraaaaa!" },
	shouts = { "CHEHEHE!!!" },

	resists = { energy = 10, fire = 10, holy = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 801 } },
		{ element = "physical", damage = { 800, 1500 }, every = 3, chance = 47, effect = "yellow smoke" },
		{ element = "life drain", damage = { 800, 1500 }, every = 4, chance = 31, radius = 4, effect = "blood" },
		{ "root", chance = 3 },
		{ frightens = 6, chance = 3 },
	},

	defense = 110,
})
