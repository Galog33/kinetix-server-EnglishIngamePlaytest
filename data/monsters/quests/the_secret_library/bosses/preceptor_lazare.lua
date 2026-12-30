monster("Preceptor Lazare", {
	description = "Preceptor Lazare",
	health = 16000, experience = 10000, speed = 105,
	outfit = { look = 1078 },
	corpse = 28643,
	reward_boss = true,

	boss = { number = 1583, rank = "bane" },

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 100 },

	says = {
		"There is nothing here for you and you will die alone.",
		"You will obey and you will kneel and you will BOW TO US.",
	},

	loot = {
		{ "gold coin", count = 90 },
		{ "gold coin", count = 45 },
		{ "platinum coin", count = 3 },
		{ "great mana potion", count = 3 },
		{ "demonic essence", count = 5 },
		{ "assassin star", count = 5 },
		{ "flask of demonic blood", count = 3 },
		{ "ham", count = 2 },
		{ "small emerald", count = 5 },
		{ "small diamond", count = 4 },
		{ "small amethyst", count = 3 },
		{ "small enchanted amethyst", chance = 98 },
		{ "knight armor", chance = 3.1 },
		{ "golden armor", chance = 2.2 },
		{ "patch of fine cloth", chance = 1.8, count = 3 },
		{ "violet gem", chance = 1.8 },
		{ "titan axe", chance = 1.6 },
		{ "war axe", chance = 1.4 },
		{ "demonbone amulet", chance = 0.8 },
		{ 3039, chance = 0.7, count = 3 }, -- red gem
		{ "heavy mace", chance = 0.6 },
		{ "mastermind shield", chance = 0.5 },
		{ "falcon rod", chance = 0.2 },
		{ "falcon greaves", chance = 0.11 },
		{ 3481, chance = 0.045 }, -- closed trap. ASSUMED(15.40): the chance
		{ "onyx arrow", chance = 0.045 }, -- ASSUMED(15.40): the chance
		{ 281, chance = 0.045 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ "soul orb", chance = 0.045 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 0.045 }, -- ASSUMED(15.40): the chance
		{ "spiked squelcher", chance = 0.045 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 0.045, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small topaz", chance = 0.045, count = 2 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 0.045 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 0.045, count = 3 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 20, energy = 50, earth = 50, fire = 50, ice = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "physical", damage = { 300, 1100 }, every = 3, chance = 20, range = 7, missile = "power bolt" },
		{ element = "energy", damage = { 400, 500 }, every = 2.4, chance = 20, range = 7, missile = "energy ball" },
		{ element = "holy", damage = { 500, 600 }, every = 2.7, chance = 20, range = 7, radius = 4, effect = "holy" },
	},

	armor = 86, defense = 60,
	defenses = {
		{ heals = { 200, 800 }, every = 1.5, chance = 20, effect = "blue magic" },
	},
})
