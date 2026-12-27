monster("Glooth Powered Minotaur", {
	health = 3200, experience = 2600, speed = 100,
	outfit = { look = 607 },
	corpse = 20996,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "POOOWEEER!" },

	resists = { physical = 95, energy = 95, earth = 95, fire = 95, ice = 95, holy = 95, death = 95 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ element = "physical", damage = { 0, 200 }, chance = 15, radius = 3, effect = "hit area" },
		{ element = "life drain", damage = { 100, 225 }, chance = 15, range = 7, radius = 4, effect = "red magic", aim = "target" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 50, 145 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
