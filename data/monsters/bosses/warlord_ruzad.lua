monster("Warlord Ruzad", {
	description = "Warlord Ruzad",
	health = 1500, experience = 1700, speed = 135,
	outfit = { look = 2 },
	corpse = 6008,
	reward_boss = true,

	boss = { number = 419, rank = "nemesis" },

	avoids = { "poison" },

	says = { "Gadarat Ulderek!", "Ruzad buta bana!", "Rahi Gosh!", "Ikem rambo zambo!" },

	loot = {
		{ "meat", chance = 25 }, -- ASSUMED(15.40): the chance
		{ 11479, chance = 25 }, -- orc leather
		{ 3031, chance = 18.5, count = 45 }, -- gold coin
		{ 3287, chance = 14.5, count = 18 }, -- throwing star
		{ 3578, chance = 11.3, count = 2 }, -- fish
		{ 3316, chance = 5.7 }, -- orcish axe
		{ 3347, chance = 5.7 }, -- hunting spear
		{ 3357, chance = 5.61 }, -- plate armor
		{ 3557, chance = 4.68 }, -- plate legs
		{ 3307, chance = 4.05 }, -- scimitar
		{ "brass legs", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ 3084, chance = 2.69 }, -- protection amulet
		{ 3265, chance = 2.2 }, -- two handed sword
		{ 3384, chance = 1.9 }, -- dark helmet
		{ "butcher's axe", chance = 0.9 }, -- ASSUMED(15.40): the chance
		{ 818, chance = 0.75 }, -- magma boots
	},

	resists = { energy = 1, earth = -10, fire = 80, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 32, defense = 35,

	summons = {
		most = 2,
		{ "Orc Berserker", chance = 30 },
	},
})
