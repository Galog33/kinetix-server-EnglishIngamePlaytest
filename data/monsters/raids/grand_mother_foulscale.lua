monster("Grand Mother Foulscale", {
	description = "Grand Mother Foulscale",
	health = 1850, experience = 1400, speed = 90,
	outfit = { look = 34 },
	corpse = 5973,
	reward_boss = true,

	boss = { number = 642, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 400,

	shouts = { "GROOAAARRR!" },

	loot = {
		{ 3031, chance = 37.5, count = 70 }, -- gold coin
		{ 3031, chance = 37.5, count = 50 }, -- gold coin
		{ 3449, chance = 4, count = 12 }, -- burst arrow
		{ 3583, chance = 15.5, count = 3 }, -- dragon ham
		{ 3294, chance = 25 }, -- short sword
		{ 3286, chance = 21.5 }, -- mace
		{ 3409, chance = 14 }, -- steel shield
		{ 3349, chance = 10 }, -- crossbow
		{ 3285, chance = 5 }, -- longsword
		{ 3351, chance = 3 }, -- steel helmet
		{ 3557, chance = 2 }, -- plate legs
		{ 3301, chance = 2 }, -- broadsword
		{ 3275, chance = 1.333 }, -- double axe
		{ 3071, chance = 1.8 }, -- wand of inferno
		{ 5920 }, -- green dragon scale
		{ 3322, chance = 0.6 }, -- dragon hammer
		{ 5877 }, -- green dragon leather
		{ 3416, chance = 0.5 }, -- dragon shield
		{ 7430, chance = 0.65 }, -- dragonbone staff
	},

	resists = { energy = 25, earth = 80, fire = 100, ice = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 20, 170 } },
		{ element = "fire", damage = { 45, 85 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 90, 150 }, chance = 8, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 27, defense = 20,
	defenses = {
		{ heals = { 34, 66 }, every = 1, chance = 17, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "dragon hatchlings", every = 4, chance = 40 },
	},
})
