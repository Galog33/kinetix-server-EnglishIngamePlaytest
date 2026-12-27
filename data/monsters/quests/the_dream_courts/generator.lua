monster("Generator", {
	health = 8000, experience = 3000, speed = 0,
	outfit = { item = 20710 },
	corpse = 21940,
	pushes_items = false, pushes_creatures = false,

	distance = 4,
	avoids = { "fire", "energy", "poison" },

	resists = { energy = 100, earth = 1, fire = 25, ice = 25, holy = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "earth", damage = { 206, 252 }, chance = 10, radius = 6, effect = "green rings" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 133, 454 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
