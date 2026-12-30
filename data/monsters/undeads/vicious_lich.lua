-- ASSUMED(15.40): how often each attack comes, its armor, like the Lich.
monster("Vicious Lich", {
	description = "a vicious lich",
	health = 880, experience = 900, speed = 105,
	outfit = { look = 99 },
	race = "undead",
	corpse = 6028,
	prey = false,

	avoids = { "fire" },

	resists = { energy = 80, earth = 100, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 75 } },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
		{ element = "life drain", damage = { 100, 250 }, chance = 15, length = 7, effect = "blood" },
	},

	armor = 50, defense = 50, mitigation = 2.54,
	defenses = {
		{ heals = { 80, 100 }, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Bonebeast", every = 2, chance = 20, most = 4 },
	},
})
