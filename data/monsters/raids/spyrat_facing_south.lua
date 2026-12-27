monster("Spyrat South", {
	name = "Spyrat",
	description = "You see a spyrat",
	health = 3000, experience = 3750, speed = 0,
	outfit = { item = 30377 },
	pushes_creatures = false,

	retarget = false,
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Catch me if you can!!", "Never cross the rat line!", "Smoke on the water!" },

	resists = { earth = -30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 20, 500 } },
		{ element = "physical", damage = { 90, 150 }, chance = 20, range = 7, missile = "whirling sword" },
		{ element = "drown", damage = { 250, 500 }, chance = 15, range = 7, effect = "energy loss", missile = "spear" },
	},

	armor = 10, defense = 10,
})
