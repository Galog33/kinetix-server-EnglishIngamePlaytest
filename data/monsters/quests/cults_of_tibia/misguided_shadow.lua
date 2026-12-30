monster("Misguided Shadow", {
	health = 3000, experience = 1500, speed = 120,
	outfit = { look = 985 },
	corpse = 26125,
	pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	steady = 95,

	says = { "Yooooouuuuu..." },

	loot = {
		{ 236, chance = 15 }, -- strong health potion
		{ 3039, chance = 6 }, -- red gem
		{ "strong mana potion", chance = 3.54 },
		{ "onyx chip", chance = 2.65 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 180, 220 }, chance = 15, range = 6, length = 6, spread = 7, effect = "energy area", missile = "energy" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 200, 450 }, every = 1, chance = 20, effect = "blue magic" },
	},
})
