-- ASSUMED(15.40): what it resists, how often it does each thing and its look, the
-- one of the Elder Bloodjaw.
monster("Bloodjaw", {
	health = 40000, experience = 24000, speed = 210,
	outfit = { look = 1628 },
	race = "undead",
	corpse = 43669,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	says = { "*Arrrgle!*", "*GAAAHAH!*" },

	resists = { physical = -15, energy = -10, earth = 5, fire = 40, holy = 25, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ "bloodjaw ring", damage = { 1000, 1400 }, chance = 10 },
		{ element = "life drain", damage = { 800, 1100 }, chance = 15, radius = 2, effect = "blood" },
		{ element = "life drain", damage = { 800, 1100 }, chance = 15, length = 7, effect = "blood" },
	},

	armor = 124, defense = 100, mitigation = 5.61,
})
