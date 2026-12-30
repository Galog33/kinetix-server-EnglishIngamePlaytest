-- ASSUMED(15.40): how often each attack comes, like the Massive Fire Elemental.
monster("Greater Fire Elemental", {
	description = "a greater fire elemental",
	health = 1800, experience = 1400, speed = 119,
	outfit = { look = 242 },
	race = "fire",
	corpse = 6323,
	prey = false,

	avoids = { "energy", "poison" },

	resists = { physical = 50, energy = 30, fire = 100, ice = -15, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "fire", damage = { 60, 250 }, chance = 18, radius = 2, effect = "fire area" },
		{ element = "fire", damage = { 200, 700 }, chance = 12, length = 7, effect = "fire area" },
		{ leaves = "fire field", chance = 12, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ over_time = { condition = "fire", total = 200, every = 9 }, chance = 10, radius = 4, effect = "fire area" },
	},

	armor = 57, defense = 57, mitigation = 2.09,
})
