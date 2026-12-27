monster("Animated Rotworm", {
	health = 65, experience = 40, speed = 75,
	outfit = { look = 26 },
	corpse = 5967,
	pushes_creatures = false,

	retarget = false,
	steady = 70,

	loot = {
		{ "gold coin", chance = 71.76, count = 17 },
		{ 3264, chance = 3 }, -- sword
		{ "mace", chance = 4.5 },
		{ "meat", chance = 20 },
		{ "ham", chance = 20.12 },
		{ "worm", chance = 3, count = 3 },
		{ "lump of dirt", chance = 10 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
	},

	armor = 10, defense = 10,
})
