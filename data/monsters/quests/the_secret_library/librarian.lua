monster("Librarian", {
	health = 11000, experience = 0, speed = 125,
	outfit = { look = 1067 },
	race = "ink",
	corpse = 28613,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 5,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 33, defense = 33,
})
