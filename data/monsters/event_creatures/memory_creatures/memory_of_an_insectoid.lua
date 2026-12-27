monster("Memory of an Insectoid", {
	health = 3630, experience = 1610, speed = 120,
	outfit = { look = 403 },
	race = "venom",
	corpse = 12525,
	pushes_creatures = false,

	prefers = { nearest = 100 },

	loot = {
		{ "gold coin", count = 86 },
		{ "great mana potion", chance = 5 },
		{ "small emerald", chance = 2.88 },
		{ "epee", chance = 0.56 },
		{ "health potion", chance = 5.09 },
		{ "bottle of champagne", chance = 15.38 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 163 }, over_time = { condition = "poison", total = 160, every = 4 } },
	},

	armor = 15, defense = 15, mitigation = 1.3,
})
