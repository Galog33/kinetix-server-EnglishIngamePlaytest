-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Zevelon Duskbringer.
monster("Marziel", {
	description = "Marziel",
	health = 1900, experience = 3000, speed = 155,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	prey = false,

	boss = { number = 481, rank = "bane" },

	says = {
		"My brides will show you how to suffer beautifully.",
		"I smell warm blood.",
		"Why are you disturbing me and my brides?",
		"You shouldn't have come.",
		"You! You had no right to read my diary!",
		"I... want... your... blood!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 7 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 100 }, -- ASSUMED(15.40): the chance
		{ "strong health potion", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ "vampire shield", chance = 4.5 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ "dreaded cleaver", chance = 0.96 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 43, energy = 20, earth = 100, fire = 10, ice = -5, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "life drain", damage = { 0, 600 }, chance = 18, range = 7, effect = "blood", missile = "sudden death" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 200 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Vampire", every = 2, chance = 20, most = 3 },
	},
})
