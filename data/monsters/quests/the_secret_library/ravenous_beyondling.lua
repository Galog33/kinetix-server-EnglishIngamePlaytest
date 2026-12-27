monster("Ravenous Beyondling", {
	health = 10000, experience = 0, speed = 175,
	outfit = { look = 876, head = 77, body = 80, legs = 85, feet = 94 },
	race = "venom",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 33, defense = 33,
})
