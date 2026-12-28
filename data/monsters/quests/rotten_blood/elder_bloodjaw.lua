-- ASSUMED(15.40): how often it does each thing, its armor and its look.
monster("Elder Bloodjaw", {
	health = 86000, experience = 0, speed = 210,
	outfit = { look = 1628 },
	race = "undead",
	corpse = 43669,

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },

	resists = { physical = -5, energy = -10, earth = -10, fire = 15, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ "bloodjaw ring", damage = { 2500, 3300 }, chance = 10 },
		{ element = "life drain", damage = { 800, 1100 }, chance = 15, radius = 2, effect = "blood" },
		{ element = "life drain", damage = { 800, 1100 }, chance = 15, length = 7, effect = "blood" },
		{ "bloodjaw root", chance = 10, range = 7 },
		{ "bloodjaw fear", chance = 10, range = 7 },
	},

	armor = 100, defense = 100,
})
