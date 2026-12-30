monster("The Old Widow", {
	description = "The Old Widow",
	health = 3200, experience = 4200, speed = 219,
	outfit = { look = 208 },
	corpse = 5977,
	reward_boss = true,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, weakest = 20, random = 10 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 99 }, -- gold coin
		{ 3035, count = 10 }, -- platinum coin
		{ 5879 }, -- spider silk
		{ 3351 }, -- steel helmet
		{ 239, count = 4 }, -- great health potion
		{ 3370, chance = 50 }, -- knight armor
		{ 3049, chance = 33.333 }, -- stealth ring
		{ 3051, chance = 33.333 }, -- energy ring
		{ 3053, chance = 33.333 }, -- time ring
		{ 12320, chance = 33.333 }, -- sweet smelling bait
		{ 3371, chance = 25 }, -- knight legs
		{ 3055, chance = 25 }, -- platinum amulet
		{ 5886, chance = 25 }, -- spool of yarn
		{ 7416, chance = 3.225 }, -- bloody edge
		{ 7419, chance = 1.639 }, -- dreaded cleaver
	},

	resists = { physical = 20, energy = 10, earth = 100, fire = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 250, 300 }, every = 1, chance = 15, range = 7, effect = "poison area", missile = "poison" },
		{ slows = { by = 0.85, lasts = 25 }, every = 1, chance = 20, range = 7, effect = "poison area", missile = "poison" },
		{ leaves = "poison field", every = 1, chance = 10, range = 7, radius = 4, missile = "poison", aim = "target" },
	},

	armor = 45, defense = 21,
	defenses = {
		--	mitigation = 2.45,
		{ heals = { 225, 275 }, every = 1, chance = 17, effect = "blue magic" },
		{ hastens = { by = 0.345, lasts = 6 }, every = 1, chance = 8, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "giant spider", every = 1, chance = 13 },
	},
})
