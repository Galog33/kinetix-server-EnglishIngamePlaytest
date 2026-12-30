monster("Dharalion", {
	description = "Dharalion",
	health = 380, experience = 570, speed = 120,
	outfit = { look = 203 },
	corpse = 6011,
	reward_boss = true,

	boss = { number = 203, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 10, weakest = 10, most_harmful = 20, random = 60 },
	distance = 4,

	says = {
		"Feel my wrath!",
		"No one will stop my ascension!",
		"My powers are divine!",
		"You desecrated this temple!",
		"Muahahaha!",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "holy orchid" },
		{ "elvish talisman", chance = 88 },
		{ "elven astral observer", chance = 82 },
		{ "yellow gem", chance = 41.79 },
		{ "blank rune", chance = 25.37 },
		{ "melon", chance = 22.39 },
		{ "bread", chance = 16.42 },
		{ "elven amulet", chance = 14.93 },
		{ "great mana potion", chance = 13.43 },
		{ "life crystal", chance = 13.43 },
		{ "sling herb", chance = 8.96 },
		{ 3103, chance = 7.46 }, -- cornucopia
		{ "green tunic", chance = 4.48 },
		{ "candlestick", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ "royal spear", chance = 1.49, count = 2 },
	},

	resists = { holy = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 30, attack = 28 },
		{ element = "mana drain", damage = { 30, 60 }, every = 1, chance = 15, range = 7 },
		{ element = "energy", damage = { 70, 90 }, every = 1, chance = 13, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "physical", damage = { 80, 151 }, every = 1, chance = 10, range = 7, missile = "sudden death" },
		{ every = 1, chance = 13, range = 7, effect = "poison area", missile = "poison" },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 90, 120 }, every = 1, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 10 }, every = 1, chance = 7, effect = "red magic" },
	},

	summons = {
		most = 2,
		{ "demon skeleton", every = 1, chance = 6 },
	},
})
