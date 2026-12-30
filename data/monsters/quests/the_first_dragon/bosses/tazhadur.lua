monster("Tazhadur", {
	description = "Tazhadur",
	health = 10000, experience = 9000, speed = 175,
	outfit = { look = 947, head = 24, body = 119, legs = 19, feet = 95, addons = 3 },
	corpse = 25065,
	reward_boss = true,

	boss = { number = 1390, rank = "archfoe" },

	retarget = false,

	loot = {
		{ 24938 }, -- dragon tongue
		{ 24940 }, -- tooth of tazhadur
		{ 3031, chance = 97, count = 51 }, -- gold coin
		{ 24937, chance = 80, count = 2 }, -- dragon blood
		{ 5920, chance = 50 }, -- green dragon scale
		{ 3386, chance = 25 }, -- dragon scale mail
		{ 3322, chance = 25 }, -- dragon hammer
		{ 3416, chance = 25 }, -- dragon shield
		{ 3085, chance = 25 }, -- dragon necklace
		{ 3583, chance = 25 }, -- dragon ham
		{ 5877, chance = 25 }, -- green dragon leather
		{ 3275, chance = 25 }, -- double axe
		{ "small diamond", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "strong health potion", chance = 6.8 }, -- ASSUMED(15.40): the chance
		{ "dragonbone staff", chance = 3.6 }, -- ASSUMED(15.40): the chance
		{ "wand of inferno", chance = 2.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = 50, fire = 100, ice = -10, holy = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 112, attack = 85 },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, radius = 5, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 310, 495 }, chance = 15, length = 9, spread = 4, effect = "fire area" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 3, effect = "fire area" },
	},

	armor = 52, defense = 64,
	defenses = {
		{ heals = { 150, 450 }, chance = 15, effect = "blue magic" },
	},
})
