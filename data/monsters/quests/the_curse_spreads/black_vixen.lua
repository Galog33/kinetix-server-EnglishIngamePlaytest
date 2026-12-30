monster("Black Vixen", {
	health = 3200, experience = 3200, speed = 100,
	outfit = { look = 1038 },
	corpse = 27714,
	reward_boss = true,

	boss = { number = 1559, rank = "archfoe" },

	distance = 3,
	avoids = { "fire", "energy", "poison" },

	says = { "You are not clever enough to defeat me!", "The slyness of foxes will deceive the unwary!" },

	-- TibiaWiki, from two bodies only.
	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", chance = 100, count = 3 },
		{ "assassin star", chance = 100, count = 8 },
		{ "black pearl", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 100, count = 2 },
		{ "great spirit potion", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small enchanted emerald", chance = 100 },
		{ "ultimate mana potion", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "ultimate spirit potion", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "fox paw", chance = 100 },
		{ "moonlight rod", chance = 15 }, -- ASSUMED(15.40): the chance
		{ 3049, chance = 15 }, -- stealth ring. ASSUMED(15.40): the chance
		{ "werefox tail", chance = 100 },
		{ "moonlight crystals", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "platinum amulet", chance = 0.85 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 0.4 },
		{ "troll green", chance = 0.4 },
		{ "werewolf amulet", chance = 0.4 },
		{ "composite hornbow", chance = 0.25 },
		{ "traditional sai", chance = 0.25 },
		{ "silver token", chance = 0.25 },
		{ 27706, chance = 0.25 }, -- werefox trophy
		{ "foxtail", chance = 0.1 },
		{ "wolf backpack", chance = 0.1 },
		{ "silver token", chance = 0.1 },
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ice = -40, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ element = "physical", damage = { 100, 720 }, every = 1, chance = 20, range = 7, missile = "throwing star" },
		{ slows = { by = 0.6, lasts = 20 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "death", damage = { 100, 700 }, every = 1, chance = 14, length = 5, effect = "death area" },
		{ becomes = { monster = "werewolf", lasts = 2 }, every = 1, chance = 1, radius = 1, aim = "target" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 150, 345 }, every = 4, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "werefox", chance = 20 },
	},
})
