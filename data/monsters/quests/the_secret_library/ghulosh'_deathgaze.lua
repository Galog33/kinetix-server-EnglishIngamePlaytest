monster("Ghulosh' Deathgaze", {
	description = "Ghulosh' Deathgaze",
	health = 300000, experience = 0, speed = 15,
	outfit = { look = 1063, head = 57, body = 57, legs = 57, feet = 57 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "death", damage = { 1200, 1800 }, chance = 25, length = 7, effect = "death area" }, -- -_death_beam(1200-1800)
	},

	armor = 28, defense = 33,
})
