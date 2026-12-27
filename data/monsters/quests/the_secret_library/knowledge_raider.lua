monster("Knowledge Raider", {
	health = 10000, experience = 0, speed = 110,
	outfit = { look = 878 },
	race = "undead",

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	resists = { energy = 5, fire = -15, ice = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ "melee", damage = { 300, 490 }, chance = 20 },
		{ "melee", damage = { 300, 490 }, chance = 10 },
	},

	armor = 28, defense = 33,
})
