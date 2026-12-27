monster("Coldheart", {
	description = "Coldheart",
	health = 7000, experience = 3500, speed = 97,
	outfit = { look = 261 },
	race = "undead",
	corpse = 7282,
	pushes_creatures = false,

	retarget = { every = 2, chance = 9 },
	steady = 50,

	resists = { fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 100, attack = 40 },
		{ element = "ice", damage = { 0, 710 }, chance = 25, length = 8, spread = 3, effect = "ice area" },
	},

	armor = 25, defense = 26,
})
