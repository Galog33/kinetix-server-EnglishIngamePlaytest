monster("The Book of Death", {
	description = "a The Book of Death",
	health = 7800, experience = 0, speed = 39,
	outfit = { look = 1061 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	events = { "ghuloshDeath" },

	resists = { physical = 50, energy = 50, earth = 50, ice = 50, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
