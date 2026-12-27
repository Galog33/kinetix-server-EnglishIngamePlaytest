monster("Orc Helmet", {
	name = "Orc Warlord",
	health = 950, experience = 670, speed = 117,
	outfit = { look = 2 },
	corpse = 6008,

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Ranat Ulderek!", "Orc buta bana!", "Ikem rambo zambo!", "Fetchi Maruk Buta" },

	loot = {
		{ 11453, chance = 25 }, -- broken helmet
		{ 11479, chance = 20 }, -- orc leather
		{ 3031, chance = 18, count = 45 }, -- gold coin
		{ 3287, chance = 14, count = 18 }, -- throwing star
		{ 3578, chance = 10.8, count = 2 }, -- fish
		{ 10196, chance = 9.5 }, -- orc tooth
		{ 3316, chance = 5.2 }, -- orcish axe
		{ 3347, chance = 5.2 }, -- hunting spear
		{ 3357, chance = 5.11 }, -- plate armor
		{ 11480, chance = 4.61 }, -- skull belt
		{ 3557, chance = 4.18 }, -- plate legs
		{ 3307, chance = 3.55 }, -- scimitar
		{ 3084, chance = 2.19 }, -- protection amulet
		{ 3265, chance = 1.8 }, -- two handed sword
		{ 3384, chance = 1.4 }, -- dark helmet
		{ 3359, chance = 0.67 }, -- brass armor
		{ 266, chance = 0.42 }, -- health potion
		{ 3391, chance = 0.34 }, -- crusader helmet
		{ 3322, chance = 0.29 }, -- dragon hammer
		{ 818, chance = 0.25 }, -- magma boots
		{ 7395, chance = 0.08 }, -- orc trophy
		{ 3049, chance = 0.08 }, -- stealth ring
		{ 3393, chance = 5 }, -- amazon helmet
	},

	resists = { energy = 20, earth = -10, fire = 80, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, range = 7, missile = "throwing star" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ invisible = 10, chance = 5, effect = "blue magic" },
	},
})
