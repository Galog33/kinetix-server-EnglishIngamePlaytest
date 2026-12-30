monster("Golgordan", {
	description = "Golgordan",
	health = 40000, experience = 10000, speed = 195,
	outfit = { look = 12, head = 52, body = 99, legs = 52, feet = 91 },
	race = "fire",
	corpse = 7893,

	boss = { number = 416, rank = "bane" },

	retarget = { every = 7, chance = 10 },
	steady = 85,

	says = { "Latrivan, you fool!", "We are the right hand and the left hand of the seven!" },

	loot = {
		{ 3031, count = 273 }, -- gold coin
		{ 239, chance = 39.5 }, -- great health potion
		{ 3275, chance = 30 }, -- double axe
		{ 3098, chance = 25 }, -- ring of healing
		{ 3027, chance = 20, count = 13 }, -- black pearl
		{ 3032, chance = 20, count = 10 }, -- small emerald
		{ 3049, chance = 16.3 }, -- stealth ring
		{ 3284, chance = 15 }, -- ice rapier
		{ 3046, chance = 15 }, -- magic light wand
		{ 3054, chance = 15 }, -- silver amulet
		{ 3029, chance = 15, count = 10 }, -- small sapphire
		{ 3026, chance = 15, count = 13 }, -- white pearl
		{ 3033, chance = 15, count = 12 }, -- small amethyst
		{ 3290, chance = 13.9 }, -- silver dagger
		{ "small diamond", chance = 10.4, count = 5 },
		{ 3420, chance = 10 }, -- demon shield
		{ 6499, chance = 10 }, -- demonic essence
		{ 3051, chance = 10 }, -- energy ring
		{ 3281, chance = 10 }, -- giant sword
		{ 9058, chance = 10 }, -- gold ingot
		{ 3063, chance = 10 }, -- gold ring
		{ "onyx arrow", chance = 7.12, count = 8 },
		{ 6299, chance = 5.64 }, -- death ring
		{ "skull staff", chance = 5.04 },
		{ 3041, chance = 5 }, -- blue gem
		{ 3356, chance = 5 }, -- devil helmet
		{ 3320, chance = 5 }, -- fire axe
		{ 3038, chance = 5 }, -- green gem
		{ 3048, chance = 5 }, -- might ring
		{ 3066, chance = 5 }, -- snakebite rod
		{ 3081, chance = 5 }, -- stone skin amulet
		{ "protection amulet", chance = 4.15 },
		{ "moonlight rod", chance = 3.26 },
		{ "boots of haste", chance = 2.97 },
		{ "mind stone", chance = 2.97 },
		{ 3076, chance = 2.37 }, -- crystal ball
		{ "necrotic rod", chance = 2.08 },
		{ "wand of decay", chance = 1.78 },
		{ "mastermind shield", chance = 0.593 },
		{ 3002, chance = 0.297 }, -- voodoo doll
		{ "golden sickle", chance = 0.297 },
		{ "assassin star", chance = 0.297, count = { 6, 6 } },
		{ 3364, chance = 0.297 }, -- golden legs
	},

	resists = { physical = 1, fire = -1, ice = -1, holy = 1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "fire", damage = { 60, 200 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire" },
		-- poison
		{ over_time = { condition = "poison", total = 30, every = 1 }, every = 1, chance = 11, length = 5, spread = 3, effect = "poison area" },
		{ element = "death", damage = { 50, 600 }, every = 3, chance = 15, length = 8, spread = 3, effect = "death area" },
		{ element = "death", damage = { 0, 600 }, chance = 10, range = 4, radius = 1, effect = "death area", missile = "death" },
		{ element = "fire", damage = { 0, 600 }, chance = 10, length = 8, spread = 3, effect = "fire area" },
		{ element = "physical", damage = { 50, 60 }, every = 1, chance = 8, radius = 6, effect = "groundshaker" },
	},

	armor = 48, defense = 54,
})
