monster("Minion of Gaz'haragoth", {
	description = "a minion of Gaz'haragoth",
	health = 5500, experience = 0, speed = 165,
	outfit = { look = 590 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },
	events = { "MinionGazDeath" },

	resists = { physical = 1, energy = 15, fire = -100, holy = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, spread = 3, effect = "stones" },
		{ element = "earth", damage = { 250, 590 }, chance = 9, radius = 6, effect = "big plants" },
	},

	armor = 55, defense = 55,
})
