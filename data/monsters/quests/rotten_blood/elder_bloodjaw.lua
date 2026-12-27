monster("Elder Bloodjaw", {
	health = 86000, experience = 0, speed = 210,
	outfit = { look = 1628 },
	race = "undead",
	corpse = 43669,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	says = { "SHWAARR!", "SHWAARP!" },

	resists = { physical = -15, energy = -10, earth = 5, fire = 40, holy = 25, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 490 } },
		{ element = "earth", damage = { 220, 405 }, chance = 20, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "life drain", damage = { 65, 135 }, chance = 15, radius = 4, effect = "green magic" },
		{ drunk = 5, chance = 10, radius = 3, effect = "poison hit" },
		{ "blightwalker curse", chance = 15 },
		{ slows = { by = 0.3, lasts = 30 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 100, defense = 100,
})
