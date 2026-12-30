monster("The Plasmother", {
	description = "The Plasmother",
	health = 7500, experience = 12000, speed = 155,
	outfit = { look = 238 },
	race = "venom",
	corpse = 6532,
	light = { level = 3, color = 30 },
	reward_boss = true,

	boss = { number = 300, rank = "nemesis" },

	retarget = { every = 5.5, chance = 10 },
	flees_below = 250,

	says = { "Blubb", "Blubb Blubb", "Blubberdiblubb" },

	loot = {
		{ 6535 }, -- plasmother's remains
		{ 6499, chance = 45 }, -- demonic essence
		{ 5944, chance = 35 }, -- soul orb
		{ 3035, chance = 25, count = 13 }, -- platinum coin
		{ 3031, chance = 20, count = 177 }, -- gold coin
		{ "small amethyst", chance = 8.8, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 7, count = 3 }, -- ASSUMED(15.40): the chance
		{ 3027, chance = 5, count = 3 }, -- black pearl
		{ 3029, chance = 5, count = 3 }, -- small sapphire
	},

	resists = { physical = 10, energy = 10, earth = 100, holy = -15, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 50 },
		{ slows = { by = 0.8, lasts = 10 }, every = 1, chance = 8, radius = 6, effect = "poison area" },
		{ element = "earth", damage = { 200, 350 }, chance = 15, radius = 4, effect = "poison area" },
		{ element = "earth", damage = { 200, 530 }, every = 3, chance = 15, radius = 4, effect = "poison hit", missile = "poison", aim = "target" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 505, 605 }, every = 1, chance = 75, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Defiler", every = 4, chance = 20 },
	},
})
