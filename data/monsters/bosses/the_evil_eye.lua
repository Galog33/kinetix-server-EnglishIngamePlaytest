monster("The Evil Eye", {
	description = "The Evil Eye",
	health = 1200, experience = 750, speed = 175,
	outfit = { look = 210 },
	corpse = 6037,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 210, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 3,

	says = { "Inferior creatures, bow before my power!", "653768764!" },

	loot = {
		{ 5898 }, -- bonelord eye
		{ "gold coin", count = 100 },
		{ "gold coin", count = 100 },
		{ "gold coin", count = 29 },
		{ "bonelord shield", chance = 13.64 },
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "morning star", chance = 8.5 }, -- ASSUMED(15.40): the chance
		{ "terra rod", chance = 7.8 }, -- ASSUMED(15.40): the chance
		{ "longsword", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "small flask of eyedrops", chance = 5.1 }, -- ASSUMED(15.40): the chance
		{ 3059, chance = 3.5 }, -- spellbook. ASSUMED(15.40): the chance
		{ "two handed sword", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "steel shield", chance = 1.9 }, -- ASSUMED(15.40): the chance
		{ "terra mantle", chance = 0.94 }, -- ASSUMED(15.40): the chance
		{ "bonelord helmet", chance = 0.5 },
	},

	resists = { earth = 100, holy = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 65, attack = 24 },
		{ element = "energy", damage = { 60, 130 }, every = 1, chance = 15, range = 7, missile = "energy" },
		{ element = "fire", damage = { 85, 115 }, every = 1, chance = 13, range = 7, missile = "fire" },
		{ element = "physical", damage = { 135, 175 }, every = 1, chance = 17, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "earth", damage = { 40, 120 }, every = 1, chance = 15, range = 7, missile = "poison" },
		{ element = "life drain", damage = { 110, 130 }, every = 1, chance = 12, range = 7, effect = "red magic" },
		{ slows = { by = 0.85, lasts = 20 }, every = 1, chance = 10, range = 7, effect = "red magic" },
		{ element = "earth", damage = { 35, 85 }, every = 1, chance = 8, length = 8, spread = 3, effect = "green rings" },
		{ element = "life drain", damage = { 75, 85 }, every = 1, chance = 6, length = 8, spread = 3, effect = "red magic" },
		{ element = "mana drain", damage = { 150, 250 }, every = 1, chance = 9, length = 8, spread = 3, effect = "energy loss" },
	},

	armor = 19, defense = 23,
	defenses = {
		{ heals = { 1, 219 }, every = 1, chance = 9, effect = "blue magic" },
	},

	summons = {
		most = 5,
		{ "demon skeleton", every = 1, chance = 13 },
		{ "ghost", every = 1, chance = 12, most = 3 },
	},
})
