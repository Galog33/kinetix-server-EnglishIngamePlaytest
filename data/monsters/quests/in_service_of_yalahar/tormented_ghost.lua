monster("Tormented Ghost", {
	health = 210, experience = 5, speed = 80,
	outfit = { look = 48 },
	race = "undead",
	corpse = 8826,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Haaahhh", "Grrglll" },

	resists = { physical = 100, earth = 100, ice = 1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "life drain", damage = { 55, 105 }, every = 3, chance = 15, range = 1 },
	},

	armor = 10, defense = 10, mitigation = 0.81,
})
