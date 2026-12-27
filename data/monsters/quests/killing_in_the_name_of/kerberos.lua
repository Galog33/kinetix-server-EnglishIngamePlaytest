monster("Kerberos", {
	description = "Kerberos",
	health = 11000, experience = 10000, speed = 140,
	outfit = { look = 240 },
	corpse = 6331,
	light = { level = 3, color = 206 },
	reward_boss = true,

	steady = 70,
	avoids = { "energy" },

	loot = {
		{ 3035, count = 18 }, -- platinum coin
		{ 3027, chance = 96.88, count = 5 }, -- black pearl
		{ 6558 }, -- flask of demonic blood
		{ 6499, chance = 62.5 }, -- demonic essence
		{ 9058, count = 5 }, -- gold ingot
		{ 3318, chance = 10.81 }, -- knight axe
		{ 6553, chance = 6.25 }, -- ruthless axe
		{ 9637 }, -- hellhound slobber
		{ 3038, chance = 50 }, -- green gem
		{ 3280, chance = 46.88 }, -- fire sword
		{ 4871, chance = 65.63 }, -- explorer brooch
		{ 817, chance = 96.88 }, -- magma amulet
		{ 238, chance = 96.88, count = 3 }, -- great mana potion
		{ 7453, chance = 3.13 }, -- executioner
		{ 3360, chance = 31.25 }, -- golden armor
	},

	resists = { energy = 10, earth = 20, fire = 100, ice = -5, holy = -25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 508 } },
		{ element = "earth", damage = { 0, 700 }, chance = 5, length = 8, spread = 3, effect = "biting plant" },
		{ element = "death", damage = { 0, 498 }, chance = 10, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "fire", damage = { 0, 662 }, chance = 10, length = 8, spread = 3, effect = "fire area" },
		{ element = "life drain", damage = { 0, 976 }, chance = 10, length = 8, spread = 3, effect = "red magic" },
		{ element = "earth", damage = { 0, 549 }, chance = 5, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 40, defense = 40, mitigation = 2.95,
})
