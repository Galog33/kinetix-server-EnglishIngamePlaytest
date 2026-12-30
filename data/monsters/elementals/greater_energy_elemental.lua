-- ASSUMED(15.40): how often each attack comes, like the Energy Elemental.
monster("Greater Energy Elemental", {
	description = "a greater energy elemental",
	health = 1100, experience = 950, speed = 215,
	outfit = { look = 293 },
	race = "venom",
	corpse = 8138,
	prey = false,

	avoids = { "poison" },

	resists = { physical = 50, energy = 100, earth = -5, fire = 100, ice = 100, holy = 20, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 220 } },
		{ element = "energy", damage = { 270, 615 }, chance = 12, range = 7, radius = 2, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 175, 205 }, chance = 20, range = 7, effect = "energy area", missile = "energy" },
		{ over_time = { condition = "energy", total = 250, every = 10 }, chance = 12, radius = 3, effect = "energy area" },
	},

	armor = 35, defense = 35, mitigation = 1.14,
	defenses = {
		{ heals = { 90, 150 }, chance = 15, effect = "blue magic" },
	},
})
