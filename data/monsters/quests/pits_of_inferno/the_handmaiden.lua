monster("The Handmaiden", {
	description = "The Handmaiden",
	health = 19500, experience = 7500, speed = 225,
	outfit = { look = 230 },
	corpse = 6311,
	reward_boss = true,

	boss = { number = 301, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	flees_below = 3100, steady = 70,

	loot = {
		{ "platinum coin", chance = 82, count = 5 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75, count = 184 }, -- ASSUMED(15.40): the chance
		{ 6539, chance = 35 }, -- handmaiden's protector
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "piece of iron", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "big bone", chance = 5.3 }, -- ASSUMED(15.40): the chance
		{ 3051, chance = 4.5 }, -- energy ring. ASSUMED(15.40): the chance
		{ 3050, chance = 2.2 }, -- power ring. ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "dark shield", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ 3049, chance = 1.5 }, -- stealth ring. ASSUMED(15.40): the chance
		{ "blue robe", chance = 1.1 }, -- ASSUMED(15.40): the chance
		{ "steel boots", chance = 0.91 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 15, earth = 100, fire = 100, ice = 15, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "mana drain", damage = { 150, 800 }, chance = 25, range = 7, effect = "blue magic" },
		{ drunk = 10, every = 1, chance = 12, range = 1 },
	},

	armor = 25, defense = 35,
	defenses = {
		{ hastens = { by = 0.38, lasts = 8 }, every = 3, chance = 12, effect = "red magic" },
		{ invisible = 10, every = 4, chance = 50, effect = "red magic" },
		{ heals = { 100, 250 }, chance = 50, effect = "blue magic" },
		{ hastens = { by = 0.37, lasts = 30 }, every = 1, chance = 35, effect = "red magic" },
	},
})
