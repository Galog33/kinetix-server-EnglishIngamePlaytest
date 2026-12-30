monster("The Ravager", {
	description = "The Ravager",
	health = 53500, experience = 14980, speed = 170,
	outfit = { look = 91 },
	race = "undead",
	corpse = 6031,
	reward_boss = true,

	boss = { number = 1035, rank = "bane" },

	retarget = { every = 5, chance = 8 },

	loot = {
		{ 3031, chance = 95, count = 243 }, -- gold coin
		{ 3035, chance = 37.5, count = 5 }, -- platinum coin
		{ "slightly rusted legs", chance = 27 }, -- ASSUMED(15.40): the chance
		{ 3042, chance = 15, count = 5 }, -- scarab coin
		{ 238, chance = 10, count = 5 }, -- great mana potion
		{ "scarab shield", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8, count = 5 }, -- ASSUMED(15.40): the chance
		{ 239, chance = 5, count = 5 }, -- great health potion
		{ 3328, chance = 5 }, -- daramian waraxe
		{ "slightly rusted armor", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "silver brooch", chance = 3.9 }, -- ASSUMED(15.40): the chance
		{ "heavily rusted armor", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ 3025, chance = 3.5 }, -- ancient amulet. ASSUMED(15.40): the chance
	},

	resists = { energy = 10, earth = 1, ice = 50, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 82, attack = 70, over_time = { condition = "poison", total = 320, every = 4 } },
		{ element = "death", damage = { 200, 750 }, chance = 12, range = 7, effect = "death area", missile = "death" },
		{ element = "death", damage = { 700, 880 }, chance = 9, length = 8, spread = 3, effect = "small clouds" },
		{ element = "life drain", damage = { 400, 500 }, chance = 18, length = 7, spread = 3, effect = "smoke" },
	},

	armor = 25, defense = 30,
	defenses = {
		{ heals = { 200, 400 }, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 16,
		{ "Elder Mummy", chance = 9, most = 4 },
		{ "Canopic Jar", chance = 9, most = 4 },
		{ "Greater Canopic Jar", chance = 9, most = 8 },
	},
})
