monster("Hellspawn", {
	health = 3500, experience = 2550, speed = 172,
	outfit = { look = 322 },
	race = "fire",
	corpse = 9009,

	bestiary = {
		number = 519, class = "demon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Magician Quarter, Vengoth, Deeper Banuta, Formorgar Minese, Chyllfroest, Oramond Dungeon, Asura Palace, Asura Vaults.",
	},

	retarget = { every = 4, chance = 15 },
	avoids = { "energy" },

	says = {
		"Your fragile bones are like toothpicks to me.",
		"You little weasel will not live to see another day.",
		"I'm just a messenger of what's yet to come.",
		"I'm taking you down with me!",
	},
	shouts = { "HRAAAAAAAAAAAAAAAARRRR!" },

	loot = {
		{ "gold coin", chance = 93, count = 236 },
		{ "great health potion", chance = 40.333 },
		{ "hellspawn tail", chance = 20 },
		{ "battle shield", chance = 10.1 },
		{ "morning star", chance = 10 },
		{ "demonic essence", chance = 9.09 },
		{ "assassin star", chance = 9.09, count = 2 },
		{ "ultimate health potion", chance = 9.09 },
		{ "red mushroom", chance = 7.692, count = 2 },
		{ "small topaz", chance = 5.882, count = 3 },
		{ "knight legs", chance = 3.03 },
		{ "warrior helmet", chance = 1.886 },
		{ "spiked squelcher", chance = 0.97 },
		{ "berserk potion", chance = 0.934 },
		{ 8895, chance = 0.408 }, -- rusted armor
		{ 9056, chance = 0.151 }, -- black skull
		{ 9035, chance = 0.14 }, -- dracoyle statue
		{ "onyx flail", chance = 0.103 },
		{ 8896, chance = 0.033 }, -- slightly rusted armor
	},

	resists = { physical = 10, energy = 10, earth = 80, fire = 40, ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 352 } },
		{ element = "fire", damage = { 150, 175 }, chance = 20, effect = "fire attack", missile = "fire" },
		{ "hellspawn soulfire", chance = 10, range = 5 },
	},

	armor = 44, defense = 40, mitigation = 2.09,
	defenses = {
		{ heals = { 120, 230 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.27, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
