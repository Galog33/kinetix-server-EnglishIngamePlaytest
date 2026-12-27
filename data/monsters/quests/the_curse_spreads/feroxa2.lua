monster("Feroxa2", {
	name = "Feroxa",
	description = "Feroxa",
	health = 50000, experience = 0, speed = 175,
	outfit = { look = 731 },

	retarget = { every = 2, chance = 2 },
	avoids = { "fire", "energy", "poison" },
	events = { "FeroxaTransform" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1400, 1800 } },
		{ element = "death", damage = { 700, 1050 }, chance = 20, radius = 6, effect = "death area" },
		{ element = "mana drain", damage = { 700, 1250 }, chance = 20, length = 9, effect = "blue magic" },
		{ element = "physical", damage = { 450, 700 }, chance = 20, radius = 7, effect = "blocked hit" },
	},

	armor = 50, defense = 55,
	defenses = {
		{ hastens = { by = 1.25, lasts = 10 }, chance = 12, effect = "red magic" },
		{ becomes = { monster = "werewolf", lasts = 5 }, chance = 20, effect = "blue magic" },
		{ "feroxa summon", chance = 20 },
	},
})
