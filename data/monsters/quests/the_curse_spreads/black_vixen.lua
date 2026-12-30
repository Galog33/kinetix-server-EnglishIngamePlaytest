monster("Black Vixen", {
	health = 3200, experience = 3200, speed = 100,
	outfit = { look = 1038 },
	corpse = 27714,
	reward_boss = true,

	boss = { number = 1559, rank = "archfoe" },

	distance = 3,
	avoids = { "fire", "energy", "poison" },

	says = { "You are not clever enough to defeat me!", "The slyness of foxes will deceive the unwary!" },

	loot = {
		{ "gold coin", chance = 10000, count = 100 },
		{ "gold coin", chance = 10000, count = 100 },
		{ "platinum coin", chance = 10000, count = 10 },
		{ "assassin star", chance = 10000, count = 9 },
		{ "black pearl", chance = 10000, count = 2 },
		{ "great mana potion", chance = 10000, count = 2 },
		{ "great spirit potion", chance = 10000, count = 2 },
		{ "small enchanted emerald", chance = 10000, count = 2 },
		{ "ultimate mana potion", chance = 10000, count = 2 },
		{ "ultimate spirit potion", chance = 10000, count = 2 },
		{ "fox paw", chance = 10000, count = 2 },
		{ "moonlight rod", chance = 10000 },
		{ 3049, chance = 10000 }, -- stealth ring
		{ "werefox tail", chance = 10000 },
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
