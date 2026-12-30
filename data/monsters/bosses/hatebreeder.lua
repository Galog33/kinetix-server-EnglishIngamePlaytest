-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Ghastly Dragon.
monster("Hatebreeder", {
	description = "Hatebreeder",
	health = 18000, experience = 10000, speed = 160,
	outfit = { look = 351 },
	race = "undead",
	corpse = 10445,
	prey = false,

	boss = { number = 678, rank = "nemesis" },

	avoids = { "energy" },

	says = {
		"YOU ARE NOT WELCOME HERE!",
		"YOU'RE DESECRATING OUR PALACE!",
		"SCRAM, YOU FOOLS!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 2 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 262 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26, count = 5 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 16 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = 5 }, -- ASSUMED(15.40): the chance
		{ "twin hooks", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10, count = 5 }, -- ASSUMED(15.40): the chance
		{ "zaoan halberd", chance = 5.6 }, -- ASSUMED(15.40): the chance
		{ "drakinata", chance = 3.4 }, -- ASSUMED(15.40): the chance
		{ "jade hat", chance = 2.7 }, -- ASSUMED(15.40): the chance
		{ "zaoan shoes", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "guardian boots", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "zaoan armor", chance = 0.98 }, -- ASSUMED(15.40): the chance
		{ "zaoan legs", chance = 0.94 }, -- ASSUMED(15.40): the chance
		{ "spellweaver's robe", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "cobra crown", chance = 0.4 }, -- ASSUMED(15.40): the chance
		{ "zaoan sword", chance = 0.34 }, -- ASSUMED(15.40): the chance
		{ "zaoan helmet", chance = 0.23 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 10, earth = 100, fire = 30, ice = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 850 } },
		{ "ghastly dragon curse", chance = 5, range = 5 },
		-- poison,
		{ over_time = { condition = "poison", total = { 920, 1280 }, every = 2 }, chance = 10, range = 5, effect = "small clouds" },
		{ element = "life drain", damage = { 111, 321 }, chance = 15, range = 7, effect = "red magic" },
		{ "ghastly dragon wave", damage = { 167, 349 }, chance = 10 },
		{ element = "death", damage = { 153, 251 }, chance = 15, radius = 4, effect = "death area" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 20, range = 7, effect = "small clouds" },
	},

	armor = 30, defense = 30, mitigation = 1.96,
	defenses = {
		{ heals = { 2450, 2535 }, chance = 25, effect = "blue magic" },
	},
})
