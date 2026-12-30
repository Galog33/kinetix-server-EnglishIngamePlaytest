-- ASSUMED(15.40): how it attacks, its speed, armor, like the Raubritter Chastener.
monster("Clavius", {
	description = "Clavius",
	health = 40000, experience = 75000, speed = 150,
	outfit = { look = 1902, head = 94, body = 19, legs = 36, feet = 56 },
	corpse = 52692,
	prey = false,

	boss = { number = 2755, rank = "bane" },

	says = {
		"Never will I let your aggression stand!",
		"Purificate? ERADICATE!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = { 10, 50 } }, -- ASSUMED(15.40): the chance
		{ 52635, chance = 12 }, -- salvaged iron parts. ASSUMED(15.40): the chance
		{ "silver poniard", chance = 12 }, -- ASSUMED(15.40): the chance
		{ 52816, chance = 12 }, -- personal letter of clavius i. ASSUMED(15.40): the chance
		{ 52637, chance = 12 }, -- repair kit for boats. ASSUMED(15.40): the chance
		{ "stag parchment", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "dark armor", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 7.1, count = { 3, 5 } }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "terra hood", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "violet gem", chance = 4.2 }, -- ASSUMED(15.40): the chance
		{ 3059, chance = 2.4 }, -- spellbook. ASSUMED(15.40): the chance
		{ "wand of starstorm", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "magma amulet", chance = 2 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "lightning robe", chance = 1.6 }, -- ASSUMED(15.40): the chance
		{ "magma monocle", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "clerical mace", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "strange helmet", chance = 0.74 }, -- ASSUMED(15.40): the chance
		{ "shockwave amulet", chance = 0.5 }, -- ASSUMED(15.40): the chance
		{ "wooden spellbook", chance = 0.42 }, -- ASSUMED(15.40): the chance
		{ 52818, chance = 0.3 }, -- personal letter of clavius iii. ASSUMED(15.40): the chance
	},

	resists = { physical = -20, energy = 15, earth = -12, fire = -6, ice = 25, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 783 } },
		{ element = "holy", damage = { 696, 1392 }, chance = 18, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "energy", damage = { 696, 1305 }, chance = 14, length = 5, spread = 3, effect = "energy area" },
		{ element = "holy", damage = { 870, 1741 }, chance = 10, radius = 3, effect = "holy area" },
	},

	armor = 80, defense = 80, mitigation = 5.36,
	defenses = {
		{ heals = { 250, 500 }, chance = 10, effect = "blue magic" },
	},
})
