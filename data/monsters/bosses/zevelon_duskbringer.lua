monster("Zevelon Duskbringer", {
	description = "Zevelon Duskbringer",
	health = 1400, experience = 1800, speed = 155,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	reward_boss = true,

	boss = { number = 475, rank = "nemesis" },

	retarget = { every = 5, chance = 10 },

	says = {
		"I want Your Blood",
		"Come Here!",
		"I will be still around when my 'noble' race is gone.",
		"Human blood is not suitable for drinking!",
		"Human blood is a hardly suitable drink.",
		"Your short live is coming to an end.",
		"Ashari Mortals. Come and stay forever!",
	},

	loot = {
		{ 8192 }, -- vampire lord token
		{ 3031, count = 75 }, -- gold coin
		{ 3035, chance = 50, count = 5 }, -- platinum coin
		{ 3027, chance = 8 }, -- black pearl
		{ 3434, chance = 4.5 }, -- vampire shield
		{ 236, chance = 4 }, -- strong health potion
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "dreaded cleaver", chance = 0.96 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, earth = 100, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 65, attack = 75 },
		{ element = "death", damage = { 0, 200 }, every = 1, chance = 12, effect = "death area", missile = "sudden death" },
		{ hastens = { by = 0, lasts = 10 }, chance = 15, aim = "target" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 235 }, every = 1, chance = 12, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Vampire", every = 3, chance = 40 },
	},
})
