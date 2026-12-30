-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Raubritter Chastener.
monster("Overseer Osverger", {
	description = "Overseer Osverger",
	health = 75000, experience = 75000, speed = 150,
	outfit = { look = 1902, head = 114, body = 76, legs = 57, feet = 57 },
	corpse = 52692,
	prey = false,

	boss = { number = 2756, rank = "bane" },

	says = {
		"YOU HAD YOUR FUN, NOW IT IS MY TURN!",
		"THERE YOU ARE!",
		"I will find you... and I will kill you!",
		"Now... where are you...",
	},

	loot = {
		{ "platinum coin", chance = 86, count = { 21, 43 } }, -- ASSUMED(15.40): the chance
		{ "crystal coin", chance = 47, count = { 2, 5 } }, -- ASSUMED(15.40): the chance
		{ "silver poniard", chance = 11 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = { 4, 5 } }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4, count = { 4, 5 } }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 7.1, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3059, chance = 2.4 }, -- spellbook. ASSUMED(15.40): the chance
		{ "magma amulet", chance = 2 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "lightning robe", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ "strange helmet", chance = 0.74 }, -- ASSUMED(15.40): the chance
		{ "shockwave amulet", chance = 0.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -12, energy = 15, earth = -6, fire = -6, ice = 25, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 3600 } },
		{ element = "holy", damage = { 400, 800 }, chance = 18, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "energy", damage = { 400, 750 }, chance = 14, length = 5, spread = 3, effect = "energy area" },
	},

	armor = 80, defense = 80, mitigation = 5.36,
	defenses = {
		{ heals = { 250, 500 }, chance = 10, effect = "blue magic" },
	},
})
