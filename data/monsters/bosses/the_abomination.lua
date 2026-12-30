monster("The Abomination", {
	description = "The Abomination",
	health = 750000, experience = 1500000, speed = 170,
	outfit = { look = 1393 },
	race = "venom",
	corpse = 36612,
	reward_boss = true,

	boss = { number = 373, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },

	shouts = {
		"I AM THE ESSENCE OF DEATH!",
		"YOU CAN NOT ESCAPE ME!",
		"DESTRUCTION!",
		"DRUIDS! ... LIKE ... DRUID FLAVOUR!",
		"WILL EAT DRUIDS!",
		"KNIGHTS! ... DELICIOUS KNIGHTS!",
		"WILL EAT KNIGHTS!",
		"PALADINS!... TASTY!",
		"WILL EAT PALADINS!",
		"SORCERERS! ... MUST EAT SORCERERS!",
		"WILL EAT SORCERERS!",
		"HUNGER ... SO ... GREAT! YOU ALL .. WILL .... DIE!!!",
		"DIIIIEEEEE!",
	},

	loot = {
		{ "gold coin", chance = 74.23, count = 10 },
		{ "bullseye potion", chance = 74.23, count = 10 },
		{ "mastermind potion", chance = 74.23, count = 10 },
		{ "berserk potion", chance = 74.23, count = 17 },
		{ "ultimate mana potion", chance = 74.23, count = 20 },
		{ "ultimate spirit potion", chance = 74.23, count = 8 },
		{ "supreme health potion", chance = 74.23, count = 8 },
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 7 }, -- ASSUMED(15.40): the chance
		{ "goblet of gloom", chance = 7 },
		{ "violet gem", chance = 7 },
		{ "gruesome fan", chance = 7 },
		{ "crystal coin", chance = 7, count = 200 },
		{ "amber with a dragonfly", chance = 7 },
		{ "abomination's tongue", chance = 7 },
		{ "abomination's eye", chance = 7 },
		{ "abomination's tail", chance = 7 },
		{ "brooch of embracement", chance = 7 },
		{ "giant amethyst", chance = 7 },
		{ "giant topaz", chance = 7 },
		{ "raw watermelon tourmaline", chance = 7 },
		{ "fiery horseshoe", chance = 5.99 },
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "giant ruby", chance = 5.71 },
		{ "giant emerald", chance = 5.26 },
		{ "slightly rusted armor", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 4.29 },
		{ "diabolic skull", chance = 2.86 },
		{ "giant sapphire", chance = 2.63 },
		{ "amber with a bug", chance = 2.63 },
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
	},

	resists = { physical = 50, energy = 50, earth = 50, fire = 50, ["life drain"] = 100, ice = 50, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 120 },
		{ slows = { by = 0.8, lasts = 10 }, every = 1, chance = 12, radius = 6, effect = "poison area" },
		{ element = "earth", damage = { 200, 650 }, every = 1, chance = 9, radius = 4, effect = "poison area" },
		{ element = "life drain", damage = { 400, 900 }, every = 1, chance = 11, radius = 4, effect = "green sound", missile = "poison", aim = "target" },
		{ element = "physical", damage = { 350, 850 }, chance = 19, length = 7, effect = "poison hit", missile = "poison" },
	},

	armor = 25, defense = 25,
	defenses = {
		{ heals = { 505, 605 }, every = 1, chance = 75, effect = "blue magic" },
	},
})
