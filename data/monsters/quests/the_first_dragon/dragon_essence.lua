monster("Dragon Essence", {
	health = 30000, experience = 0, speed = 125,
	outfit = { look = 248 },
	race = "undead",

	retarget = { every = 2, chance = 5 },
	flees_below = 250,
	avoids = { "energy", "poison" },
	events = { "DragonEssenceDeath" },

	resists = { ice = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 110 },
		{ element = "fire", damage = { 850, 1250 }, chance = 18, length = 8, spread = 3, effect = "ice area" },
		{ element = "fire", damage = { 450, 720 }, chance = 15, range = 7, radius = 3, effect = "burning" },
		{ element = "fire", damage = { 750, 880 }, chance = 12, length = 8, spread = 3, effect = "burning" },
	},

	armor = 22, defense = 35,
	defenses = {
		{ heals = { 150, 200 }, chance = 16, effect = "blue magic" },
		{ hastens = { by = 0.262, lasts = 7 }, chance = 8, effect = "red magic" },
	},
})
