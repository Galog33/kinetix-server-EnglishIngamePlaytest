monster("Old Giant Spider", {
	name = "Giant Spider",
	health = 1300, experience = 900, speed = 120,
	outfit = { look = 910 },
	race = "venom",
	corpse = 5977,

	prefers = { nearest = 100 },
	steady = 70,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 85 }, -- gold coin
		{ 3448, chance = 11.9, count = 11 }, -- poison arrow
		{ 3557, chance = 7.933 }, -- plate legs
		{ 3357, chance = 10.01 }, -- plate armor
		{ 3351, chance = 4.945 }, -- steel helmet
		{ 236, chance = 3.571 }, -- strong health potion
		{ 3371, chance = 0.85 }, -- knight legs
		{ 3055, chance = 0.28 }, -- platinum amulet
		{ 3370, chance = 0.5 }, -- knight armor
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 }, over_time = { condition = "poison", total = 160, every = 4 } },
		{ leaves = "poison field", chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ element = "earth", damage = { 40, 70 }, chance = 10, range = 7, radius = 1, missile = "poison", aim = "target" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ hastens = { by = 0.39, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
