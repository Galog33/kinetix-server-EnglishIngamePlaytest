monster("Animated Sword", {
	health = 2000, experience = 0, speed = 180,
	outfit = { item = 24227 },
	race = "fire",
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 50 },
		{ element = "mana drain", damage = { 40, 160 }, chance = 20, radius = 6, effect = "blue magic" },
		{ "berserk", damage = { 40, 160 }, chance = 15 },
		{ element = "energy", damage = { 40, 100 }, chance = 15, length = 4, effect = "energy hit" },
	},

	armor = 30, defense = 30,
})
