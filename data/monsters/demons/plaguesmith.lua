monster("Plaguesmith", {
	health = 8250, experience = 3800, speed = 160,
	outfit = { look = 247 },
	race = "venom",
	corpse = 6515,

	bestiary = {
		number = 314, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, Formorgar Mines, Edron Demon Forge (The Vats, The Foundry), Magician Quarter, Alchemist Quarter, Roshamuul Prison, Grounds of Plague and Halls of Ascension.",
	},

	flees_below = 500, steady = 70,
	avoids = { "energy" },

	says = { "You are looking a bit feverish!", "You don't look that good!", "Hachoo!", "Cough Cough" },

	loot = {
		{ 3122, chance = 60, count = 2 }, -- dirty cape
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 65 },
		{ "mouldy cheese", chance = 50, count = 2 },
		{ "gold coin", chance = 40, count = 100 },
		{ "morning star", chance = 29 },
		{ "piece of iron", chance = 20, count = 2 },
		{ "two handed sword", chance = 20 },
		{ "battle hammer", chance = 20 },
		{ "steel shield", chance = 20 },
		{ "soul orb", chance = 11.111 },
		{ "great health potion", chance = 10 },
		{ "demonic essence", chance = 9.033 },
		{ 8896, chance = 7.97 }, -- slightly rusted armor
		{ "onyx arrow", chance = 7.692, count = 4 },
		{ "platinum coin", chance = 7.142, count = 2 },
		{ "knight legs", chance = 6.25 },
		{ "small amethyst", chance = 5, count = 3 },
		{ 3093, chance = 4.761 }, -- club ring
		{ 3092, chance = 4.347 }, -- axe ring
		{ "war hammer", chance = 2.127 },
		{ "silver brooch", chance = 2 },
		{ "steel boots", chance = 1.123 },
		{ "piece of draconian steel", chance = 1.03 },
		{ "piece of hell steel", chance = 1.01 },
		{ "piece of royal steel", chance = 0.981 },
		{ "hammer of wrath", chance = 0.952 },
		{ "emerald bangle", chance = 0.341 },
		{ "war horn", chance = 0.102 },
	},

	resists = { energy = -10, earth = 100, fire = 30, ice = 20, holy = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 539 }, every = 1.5, over_time = { condition = "poison", total = 200, every = 4 } },
		{ element = "earth", damage = { 60, 114 }, chance = 15, radius = 4, effect = "poison area" },
		{ "plaguesmith wave", damage = { 100, 350 }, chance = 10 },
		{ slows = { by = 0.8, lasts = 30 }, chance = 15, radius = 4, effect = "poison area" },
	},

	armor = 30, defense = 40, mitigation = 2.09,
	defenses = {
		{ heals = { 200, 280 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.44, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
