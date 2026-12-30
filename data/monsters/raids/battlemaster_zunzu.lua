monster("Battlemaster Zunzu", {
	description = "Battlemaster Zunzu",
	health = 4000, experience = 2500, speed = 210,
	outfit = { look = 343 },
	corpse = 10364,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 635, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 150,

	says = { "Hissss!" },

	loot = {
		{ "red lantern" },
		{ "zaogun shoulderplates" },
		{ "gold coin", chance = 75, count = 136 }, -- ASSUMED(15.40): the chance
		{ "zaogun flag", chance = 11.25 },
		{ "small emerald", chance = 7, count = 10 }, -- ASSUMED(15.40): the chance
		{ "zaoan shoes", chance = 3.15 },
		{ "great health potion", chance = 2.775, count = 2 },
		{ "jade hat", chance = 2.7 }, -- ASSUMED(15.40): the chance
		{ "zaoan legs", chance = 2.625 },
		{ "zaoan armor", chance = 1.05 },
	},

	resists = { physical = 15, energy = 20, earth = 100, fire = 25, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 115, 350 }, chance = 25, range = 1, radius = 1, effect = "poison area", aim = "target" },
	},

	armor = 45, defense = 35, mitigation = 2.55,
	defenses = {
		{ heals = { 200, 400 }, every = 1, chance = 18, effect = "blue magic" },
	},
})
