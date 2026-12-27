monster("Nightmare of Gaz'haragoth", {
	description = "a nightmare of Gaz'haragoth",
	health = 5500, experience = 0, speed = 135,
	outfit = { look = 587 },
	corpse = 20163,

	retarget = { every = 5, chance = 8 },
	avoids = { "fire", "energy", "poison" },

	resists = { energy = 100, earth = 100, fire = -10, ["life drain"] = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 300, 685 }, every = 1.8, chance = 10, length = 7, spread = 3, effect = "stones" },
		{ element = "earth", damage = { 250, 590 }, chance = 9, radius = 6, effect = "big plants" },
	},

	armor = 55, defense = 55,
})
