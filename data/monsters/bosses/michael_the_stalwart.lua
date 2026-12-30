-- ASSUMED(15.40): how it attacks, its speed, armor, like the Raubritter Skirmisher.
monster("Michael the Stalwart", {
	description = "Michael the Stalwart",
	health = 60000, experience = 75000, speed = 160,
	outfit = { look = 1900, head = 94, body = 31, legs = 19, feet = 38, addons = 3 },
	corpse = 52684,
	prey = false,

	boss = { number = 2753, rank = "bane" },

	says = {
		"This will be the end of you.",
		"You think you have this under control?",
		"Fight me, outsider!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = { 13, 46 } }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "dark armor", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = 4 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4, count = 3 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 7.1, count = 3 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3091, chance = 4.2 }, -- sword ring. ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "crown shield", chance = 1.2 }, -- ASSUMED(15.40): the chance
		{ 52744, chance = 1 }, -- personal letter of michael the stalwart i. ASSUMED(15.40): the chance
		{ "crown armor", chance = 0.77 }, -- ASSUMED(15.40): the chance
		{ 52823, chance = 0.3 }, -- personal letter of michael the stalwart iii. ASSUMED(15.40): the chance
		{ 52822, chance = 0.3 }, -- personal letter of michael the stalwart ii. ASSUMED(15.40): the chance
	},

	resists = { physical = -12, energy = 9, earth = -6, fire = -15, ice = 20, holy = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1182 } },
		{ element = "physical", damage = { 886, 1576 }, chance = 16, length = 3, spread = 3, effect = "slash" },
		{ element = "physical", damage = { 985, 1971 }, chance = 12, radius = 3, effect = "groundshaker" },
		{ element = "death", damage = { 689, 1281 }, chance = 14, range = 5, effect = "death area", missile = "sudden death" },
	},

	armor = 100, defense = 100, mitigation = 6.1,
})
