monster("Latrivan", {
	description = "Latrivan",
	health = 25000, experience = 10000, speed = 195,
	outfit = { look = 12, head = 118, body = 33, legs = 118, feet = 91 },
	race = "fire",
	corpse = 7893,

	boss = { number = 417, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	steady = 85,
	avoids = { "fire", "energy", "poison" },

	says = { "Colateral damage is so fun!", "Golgordan you fool!", "We are the brothers of fear!" },
	shouts = { "I might reward you for killing my brother ~ with a swift death!" },

	loot = {
		{ 3031, count = 273 }, -- gold coin
		{ "platinum coin", chance = 82, count = 6 }, -- ASSUMED(15.40): the chance
		{ 239, chance = 55 }, -- great health potion
		{ 3275, chance = 30 }, -- double axe
		{ 6299, chance = 25 }, -- death ring
		{ 3098, chance = 25 }, -- ring of healing
		{ 3027, chance = 20, count = 13 }, -- black pearl
		{ 3032, chance = 20, count = 10 }, -- small emerald
		{ "mastermind potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3284, chance = 15 }, -- ice rapier
		{ 3046, chance = 15 }, -- magic light wand
		{ 3054, chance = 15 }, -- silver amulet
		{ 3029, chance = 15, count = 10 }, -- small sapphire
		{ 3026, chance = 15, count = 13 }, -- white pearl
		{ 3033, chance = 15, count = 12 }, -- small amethyst
		{ "onyx arrow", chance = 11, count = 7 }, -- ASSUMED(15.40): the chance
		{ 3420, chance = 10 }, -- demon shield
		{ 6499, chance = 10 }, -- demonic essence
		{ 3051, chance = 10 }, -- energy ring
		{ 3281, chance = 10 }, -- giant sword
		{ 9058, chance = 10 }, -- gold ingot
		{ 3063, chance = 10 }, -- gold ring
		{ 3364, chance = 10 }, -- golden legs
		{ "assassin star", chance = 9.1 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 6.9, count = 4 }, -- ASSUMED(15.40): the chance
		{ "mind stone", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "talon", chance = 5.8, count = 13 }, -- ASSUMED(15.40): the chance
		{ 3041, chance = 5 }, -- blue gem
		{ 3356, chance = 5 }, -- devil helmet
		{ 3320, chance = 5 }, -- fire axe
		{ 3038, chance = 5 }, -- green gem
		{ 3048, chance = 5 }, -- might ring
		{ 3290, chance = 5 }, -- silver dagger
		{ 3066, chance = 5 }, -- snakebite rod
		{ 3049, chance = 5 }, -- stealth ring
		{ 3081, chance = 5 }, -- stone skin amulet
		{ "skull staff", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ "golden sickle", chance = 4.5 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ 3076, chance = 2.5 }, -- crystal ball. ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "wand of decay", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "mastermind shield", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 1, fire = 100, ice = -1, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1 } },
		{ element = "fire", damage = { 0, 850 }, chance = 10, length = 8, spread = 3, effect = "fire area" },
		{ element = "fire", damage = { 50, 250 }, every = 1, chance = 10, length = 7, spread = 3, effect = "explosion hit" },
		{ element = "death", damage = { 0, 600 }, chance = 10, range = 4, radius = 1, effect = "death area", missile = "death" },
		{ element = "fire", damage = { 60, 200 }, chance = 15, range = 7, radius = 4, effect = "fire area", missile = "fire" },
	},

	armor = 35, defense = 45,
})
