monster("Grandfather Tridian", {
	description = "Grandfather Tridian",
	health = 1800, experience = 1400, speed = 105,
	outfit = { look = 193 },
	corpse = 18110,
	reward_boss = true,

	boss = { number = 431, rank = "nemesis" },

	distance = 4, steady = 50,

	says = {
		"I will bring peace to your misguided soul!",
		"Your intrusion can't be tolerated!",
		"You should have joined us when there was time!",
		"Rejoice! You will die in the name of the triangle!",
	},

	loot = {
		{ "gold coin", count = 80 },
		{ "jewelled backpack" },
		{ "small sapphire", chance = 8 }, -- ASSUMED(15.40): the chance
		{ "strong mana potion", chance = 5 },
		{ "brown mushroom", chance = 5, count = 3 },
		{ "skull staff", chance = 4.8 }, -- ASSUMED(15.40): the chance
		{ 6087, chance = 3 }, -- music sheet (first verse)
		{ 6088, chance = 3 }, -- music sheet (second verse)
		{ 6089, chance = 3 }, -- music sheet (third verse)
		{ 6090, chance = 3 }, -- music sheet (fourth verse)
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "wand of voodoo", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "wand of inferno", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "amber staff", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "piggy bank", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ "pirate voodoo doll", chance = 0.79 }, -- ASSUMED(15.40): the chance
		{ 3002, chance = 0.1 }, -- voodoo doll. ASSUMED(15.40): the chance
	},

	resists = { physical = 35, energy = 5, earth = 20, fire = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, effect = "blood" },
		{ element = "life drain", damage = { 138, 362 }, chance = 25, range = 1, radius = 1, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "life drain", damage = { 0, 50 }, chance = 15, range = 1, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 60, 90 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "yellow rings" },
	},

	summons = {
		most = 2,
		{ "Crypt Shambler", chance = 10, most = 1 },
		{ "Ghost", chance = 10, most = 1 },
	},
})
