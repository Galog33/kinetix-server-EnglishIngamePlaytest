monster("Minotaur Totem", {
	health = 6000, experience = 500, speed = 39,
	outfit = { item = 2299 },
	race = "undead",
	pushes_creatures = false, hides_health = true,

	retarget = { every = 5, chance = 16 },
	prefers = { nearest = 100 },

	resists = { death = -20 },
	immune = { "paralysis", "invisibility" },

	armor = 30, defense = 30, mitigation = 0.98,
	defenses = {
		{ heals = { 0, 1000 }, every = 4, chance = 15, effect = "blue magic" },
	},
})
