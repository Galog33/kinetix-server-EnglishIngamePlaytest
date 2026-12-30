monster("Sir Valorcrest", {
	description = "Sir Valorcrest",
	health = 1600, experience = 1800, speed = 135,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	reward_boss = true,

	boss = { number = 476, rank = "nemesis" },

	retarget = { every = 5, chance = 10 },

	says = { "I challenge you!", "A battle makes the blood so hot and sweet." },

	loot = {
		{ 8192 }, -- vampire lord token
		{ 8192 }, -- vampire lord token
		{ 3031, count = 93 }, -- gold coin
		{ 3035, chance = 50, count = 5 }, -- platinum coin
		{ 3114, chance = 15 }, -- skull
		{ 3434, chance = 6.3 }, -- vampire shield
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ 236, chance = 1.5 }, -- strong health potion
		{ 3091, chance = 1.4 }, -- sword ring
		{ 7427, chance = 0.25 }, -- chaos mace
	},

	resists = { physical = 55, energy = -5, earth = 100, fire = -5, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 95 },
		{ element = "death", damage = { 0, 190 }, every = 1, chance = 12, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 38, defense = 35, mitigation = 1.66,
	defenses = {
		{ heals = { 100, 235 }, every = 1, chance = 12, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Vampire", chance = 30 },
	},
})
