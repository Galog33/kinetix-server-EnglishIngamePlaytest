-- ASSUMED(15.40): how it attacks, its speed, armor, like the Duke Krule.
monster("Blight Mariner", {
	description = "Blight Mariner",
	health = 20500, experience = 25500, speed = 130,
	outfit = { look = 1221, head = 57, body = 9, legs = 90, feet = 57, addons = 3 },
	race = "venom",
	corpse = 31599,
	prey = false,

	boss = { number = 2682, rank = "archfoe" },

	says = {
		"LET ME HANDLE THIS!",
		"I SPIT ON MORTAL LANDSMEN! ALL HANDS!!!",
		"BRRRRLLBLGRRR!!",
		"DROWN AND SUFFER!",
		"My wrath is rooted in the deepest, darkest depths of darkness!",
		"SHIELD YOUR CAPTAIN, LADS!!!",
		"IM...PRESS...IVE, MOR...TALS!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 69 }, -- ASSUMED(15.40): the chance
		{ "moonstone", chance = 22, count = 2 }, -- ASSUMED(15.40): the chance
		{ "dark armor", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 8.8, count = 7 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4, count = 2 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "cyan crystal fragment", chance = 6, count = 2 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3091, chance = 4.2, count = 2 }, -- sword ring. ASSUMED(15.40): the chance
		{ "onyx chip", chance = 4, count = 4 }, -- ASSUMED(15.40): the chance
		{ "terra boots", chance = 3.2, count = 2 }, -- ASSUMED(15.40): the chance
		{ "two handed sword", chance = 3.1, count = 2 }, -- ASSUMED(15.40): the chance
		{ 3050, chance = 2.2, count = 2 }, -- power ring. ASSUMED(15.40): the chance
		{ 6299, chance = 1.8, count = 2 }, -- death ring. ASSUMED(15.40): the chance
		{ "mercenary sword", chance = 1.7 }, -- ASSUMED(15.40): the chance
		{ "terra legs", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ "crystalline armor", chance = 0.81 }, -- ASSUMED(15.40): the chance
		{ "strange helmet", chance = 0.74 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ "etcher", chance = 0.51 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -10, earth = -5, fire = 20, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "earth", damage = { 400, 750 }, chance = 18, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "death", damage = { 400, 700 }, chance = 14, length = 5, spread = 3, effect = "death area" },
	},

	armor = 70, defense = 70,
})
