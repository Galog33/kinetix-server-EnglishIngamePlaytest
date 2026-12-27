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
		{ 6539, chance = 35 }, -- handmaiden's protector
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
