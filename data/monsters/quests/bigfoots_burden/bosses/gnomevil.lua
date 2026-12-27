monster("Gnomevil", {
	description = "Gnomevil",
	health = 250000, experience = 400000, speed = 235,
	outfit = { look = 504 },
	corpse = 16149,
	reward_boss = true,

	boss = { number = 893, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	flees_below = 10000, steady = 50,
	events = { "BossesWarzoneDeath" },

	says = {
		"I'm feeling grrrreat!",
		"I've seen the light! And it was all engulfing fire!",
		"No more Mr. Nicegnome!",
		"Taste the power of the dark side!",
	},

	loot = {
		{ 16161, chance = 7.03 }, -- crystalline axe
		{ 16163, chance = 9.12 }, -- crystal crossbow
		{ 16205, chance = 99.15 }, -- gnomevil's hat
		{ 16175, chance = 6.69 }, -- shiny blade
		{ 16164, chance = 8.4 }, -- mycological bow
		{ 16162, chance = 7.12 }, -- mycological mace
		{ 16160, chance = 14.1 }, -- crystalline sword
		{ 16155, chance = 3.71 }, -- decorative ribbon
	},

	resists = { physical = 10, energy = 100, earth = 100, fire = 50, ice = 50, holy = 50, death = 27 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 140, every = 1.3 },
		{ slows = { by = 0.4, lasts = 2.5 }, chance = 20, range = 7, missile = "whirling axe" },
		{ element = "fire", damage = { 820, 950 }, range = 7, effect = "energy area" },
		{ element = "mana drain", damage = { 230, 500 }, chance = 9, length = 8, spread = 3, effect = "blue magic" },
		{ element = "energy", damage = { 350, 800 }, every = 1, chance = 12, range = 3, effect = "purple energy" },
	},

	armor = 25, defense = 35,
	defenses = {
		{ heals = { 1000, 4000 }, every = 1, chance = 25, effect = "blue magic" },
	},
})
