monster("Shiversleep", {
	description = "Shiversleep",
	health = 4600, experience = 1900, speed = 135,
	outfit = { look = 592 },
	corpse = 20163,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy" },

	resists = { earth = 100, fire = 35, ["life drain"] = 100, ice = 10, holy = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, effect = "stones" },
		{ element = "earth", damage = { 250, 590 }, chance = 9, radius = 6, effect = "big plants" },
	},

	armor = 55, defense = 55,
})
