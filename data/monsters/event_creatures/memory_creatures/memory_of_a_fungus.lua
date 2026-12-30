monster("Memory of a Fungus", {
	health = 3580, experience = 1660, speed = 130,
	outfit = { look = 488 },
	corpse = 15872,

	retarget = { every = 4, chance = 15 },
	steady = 80,

	loot = {
		{ "gold coin", count = 200 },
		{ "mushroom pie", chance = 17.13, count = 3 },
		{ 37531, chance = 5.155 }, -- candy floss
		{ "strong health potion", chance = 5.04, count = 2 },
		{ "great mana potion", chance = 4.96, count = 2 },
		{ "great health potion", chance = 4.95, count = 2 },
		{ "strong mana potion", chance = 4.55 },
		{ "yellow gem", chance = 4 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "earth", damage = { 50, 150 }, chance = 15, range = 7, effect = "small plants", missile = "small earth" },
		{ leaves = "poison field", chance = 20, radius = 4 },
		-- poison
		{ over_time = { condition = "poison", total = { 30, 150 }, every = 2 }, chance = 10, length = 8, effect = "green rings" },
		{ element = "life drain", damage = { 80, 130 }, chance = 10, length = 5, effect = "red magic" },
		-- poison
		{ over_time = { condition = "poison", total = { 50, 180 }, every = 2 }, chance = 10, range = 7, radius = 3, effect = "poison hit" },
	},

	armor = 70, mitigation = 2.23,
	defenses = {
		{ heals = { 225, 380 }, chance = 10, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},
})
