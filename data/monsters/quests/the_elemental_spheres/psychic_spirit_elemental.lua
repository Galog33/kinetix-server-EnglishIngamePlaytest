monster("Psychic Spirit Elemental", {
	health = 1400, experience = 1300, speed = 125,
	outfit = { look = 1840, addons = 1 },
	race = "undead",
	corpse = 6003,
	pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	--{ text = "Death to the Defilers!", yell = false },
	--{ text = "You are not welcome here.", yell = false },
	--{ text = "Flee as long as you can.", yell = false },
	--{ text = "Bahaha aka!", yell = false },
	--{ text = "Ulathil beia Thratha!", yell = false },

	loot = {
		{ "gold coin", chance = 44, count = 120 },
		{ "holy ash", chance = 10.8 },
		{ "small topaz", chance = 4.5, count = 2 },
		{ "spirited soil", chance = 2.1 },
		{ "moonlight rod", chance = 1.935 },
	},

	resists = { fire = -100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "physical", damage = { 0, 25 }, chance = 10, range = 7, missile = "arrow" },
	},

	armor = 6, defense = 10, mitigation = 0.48,
})
