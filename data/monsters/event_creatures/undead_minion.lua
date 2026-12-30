monster("Undead Minion", {
	description = "a Undead Minion",
	health = 850, experience = 550, speed = 115,
	outfit = { look = 37 },
	race = "undead",
	corpse = 5963,
	mana = 620, convinceable = true,

	retarget = { every = 5, chance = 1 },

	loot = {
		{ "gold coin", count = 40 },
		{ "blank rune", chance = 10 },
		{ "battle hammer", chance = 5 },
		{ "battle shield", chance = 1 },
		{ "guardian shield", chance = 5 },
		{ 6570, chance = 5.538 }, -- surprise bag
		{ 6571, chance = 1.538 }, -- surprise bag
	},

	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 248 }, every = 1 },
		{ element = "life drain", damage = { 100, 160 }, every = 1, chance = 13, radius = 4, effect = "death area" },
	},

	armor = 25, defense = 25, mitigation = 1.43,
})
