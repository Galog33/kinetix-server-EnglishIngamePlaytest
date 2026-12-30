monster("Ghastly Dragon", {
	health = 7800, experience = 4600, speed = 160,
	outfit = { look = 351 },
	race = "undead",
	corpse = 10445,
	light = { level = 4, color = 119 },

	bestiary = {
		number = 643, class = "dragon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ghastly Dragon Lair, Corruption Hole, Razachai including the Inner Sanctum, Zao Palace, Deeper Banuta single spawn, Chyllfroest.",
	},

	retarget = { every = 4, chance = 5 },
	flees_below = 366, steady = 70,
	avoids = { "fire", "energy" },

	shouts = { "EMBRACE MY GIFTS!", "I WILL FEAST ON YOUR SOUL!" },

	loot = {
		{ "gold coin", chance = 99.5, count = 379 },
		{ "plate legs", chance = 53.27 },
		{ "small emerald", chance = 41.21, count = 7 },
		{ "platinum coin", chance = 33.17, count = 4 },
		{ "great spirit potion", chance = 32.659, count = 3 },
		{ "dark armor", chance = 30.65, count = 2 },
		{ "great mana potion", chance = 27.14, count = 3 },
		{ "ultimate health potion", chance = 24.12, count = 2 },
		{ "undead heart", chance = 21.61, count = 2 },
		{ "zaoan halberd", chance = 16.58 },
		{ "twin hooks", chance = 15.1 },
		{ "soul orb", chance = 12.3, count = 2 },
		{ "demonic essence", chance = 10.55 },
		{ "terra boots", chance = 10.05 },
		{ 8896, chance = 9.8 }, -- slightly rusted armor
		{ "ghastly dragon head", chance = 7.54 },
		{ "terra legs", chance = 3.28 },
		{ "drakinata", chance = 1.5, count = 2 },
		{ "jade hat", chance = 1.01 },
		{ "zaoan armor", chance = 1.01 },
		{ "zaoan shoes", chance = 0.98 },
		{ "zaoan legs", chance = 0.97 },
		{ "shiny stone", chance = 0.83 },
		{ "spellweaver's robe", chance = 0.5 },
		{ "zaoan helmet", chance = 0.23 },
		{ "guardian boots", chance = 0.214 },
		{ "zaoan sword", chance = 0.12 },
	},

	resists = { physical = -10, energy = -10, earth = 100, fire = 10, ice = 50, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 603 } },
		{ "ghastly dragon curse", chance = 5, range = 5 },
		-- poison
		{ over_time = { condition = "poison", total = { 920, 1280 }, every = 2 }, chance = 10, range = 5, effect = "small clouds" },
		{ element = "life drain", damage = { 80, 230 }, chance = 15, range = 7, effect = "red magic" },
		{ "ghastly dragon wave", damage = { 120, 250 }, chance = 10 },
		{ element = "death", damage = { 110, 180 }, chance = 15, radius = 4, effect = "death area" },
		{ slows = { by = 0.8, lasts = 30 }, chance = 20, range = 7, effect = "small clouds" },
	},

	armor = 30, defense = 35, mitigation = 1.96,
})
