-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Weretiger.
monster("Tamru the Black", {
	description = "Tamru the Black",
	health = 15500, experience = 11200, speed = 125,
	outfit = { look = 1646, head = 76, legs = 114, feet = 113, addons = 3 },
	corpse = 43669,
	prey = false,

	boss = { number = 2405, rank = "archfoe" },

	says = {
		"WOOOSH!",
	},

	loot = {
		{ "platinum coin", count = 32 },
		{ "small diamond", chance = 69.2, count = 3 },
		{ "lightning pendant", chance = 52.2 },
		{ "moonlight crystals", chance = 34.1, count = 8 },
		{ "silver moon coin", chance = 29.1 },
		{ "weretiger tooth", chance = 24.2 },
		{ "yellow gem", chance = 19.8 },
		{ 43739, chance = 19.8 }, -- moon compass
		{ "moon pin", chance = 17 },
		{ "noble axe", chance = 7.69 },
		{ "blue gem", chance = 4.95 },
		{ "white gem", chance = 4.95 },
		{ "blue robe", chance = 3.3 },
		{ "crystal mace", chance = 2.75 },
		{ "giant sapphire", chance = 1.1 },
	},

	resists = { physical = -5, energy = 100, earth = 20, ice = 50, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "energy", damage = { 150, 400 }, chance = 18, range = 7, radius = 2, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "physical", damage = { 300, 600 }, chance = 14, length = 4, spread = 3, effect = "slash" },
	},

	armor = 76, defense = 76, mitigation = 3.45,
})
