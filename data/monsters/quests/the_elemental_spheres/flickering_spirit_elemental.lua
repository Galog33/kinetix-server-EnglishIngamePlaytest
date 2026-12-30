monster("Flickering Spirit Elemental", {
	health = 600, experience = 450, speed = 100,
	outfit = { look = 1840 },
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
		{ "spirited soil", chance = 2.1 },
	},

	resists = { fire = -100 },
	immune = { "paralysis", "invisibility" },

	--{ name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -15 },
	--{ name = "combat", interval = 2000, chance = 10, type = COMBAT_PHYSICALDAMAGE, minDamage = 0, maxDamage = -25, range = 7, shootEffect = CONST_ANI_ARROW, target = false },

	armor = 6, defense = 10, mitigation = 0.48,
})
