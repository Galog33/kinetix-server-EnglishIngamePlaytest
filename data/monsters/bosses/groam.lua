monster("Groam", {
	description = "Groam",
	health = 400, experience = 180, speed = 280,
	outfit = { look = 413 },
	corpse = 12684,
	reward_boss = true,

	boss = { number = 736, rank = "nemesis" },

	retarget = { every = 2, chance = 50 },
	flees_below = 60, steady = 95,

	says = {
		"I sjaw the eyes of the djeep!",
		"I mjake sjure yjou wjill njot sjufer the sjame fjate Ij djid!",
		"Yjou, intrjuder!!",
	},

	loot = {
		{ "gold coin", count = 50 },
		{ "hunting spear", chance = 31.25, count = 4 },
		{ 3052, chance = 25 }, -- life ring
		{ "small emerald", chance = 7 }, -- ASSUMED(15.40): the chance
		{ "rusted armor", chance = 6.25 },
		{ "fish fin", chance = 1.5 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ice = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 34, attack = 45 },
		{ element = "drown", damage = { 15, 100 }, every = 1, chance = 11, range = 5, effect = "energy loss", missile = "spear" },
	},

	armor = 12, defense = 20,
})
