monster("Unbound Blightwalker", {
	health = 8900, experience = 5850, speed = 175,
	outfit = { look = 246 },
	race = "undead",
	corpse = 6353,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 800,

	resists = { physical = -10, energy = 20, earth = 100, fire = 50, ice = 50, holy = -30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 490 } },
		{ element = "earth", damage = { 220, 405 }, chance = 20, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "life drain", damage = { 65, 135 }, chance = 15, radius = 4, effect = "green magic" },
		{ drunk = 5, chance = 10, radius = 3, effect = "poison hit" },
		{ "blightwalker curse", chance = 15 },
		{ slows = { by = 0.3, lasts = 30 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 63, defense = 50, mitigation = 1.18,
})
