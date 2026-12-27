monster("Bonny Bunny", {
	health = 200, experience = 0, speed = 85,
	outfit = { look = 1158, head = 95, body = 42, legs = 19, feet = 57 },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "fire", damage = { 90, 150 }, chance = 50, length = 4, effect = "hearts" },
	},

	armor = 40, defense = 40,
})
