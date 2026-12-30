monster("Rahemos", {
	description = "Rahemos",
	health = 3700, experience = 3100, speed = 220,
	outfit = { look = 88 },
	race = "undead",
	corpse = 6031,

	boss = { number = 88, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"It's a kind of magic.",
		"Abrah Kadabrah!",
		"Nothing hidden in my wrappings.",
		"It's not a trick, it's Rahemos.",
		"Meet my friend from hell!",
		"I will make you believe in magic.",
	},

	loot = {
		{ "ancient rune" },
		{ "gold coin", chance = 50, count = 90 },
		{ "gold coin", chance = 50, count = 80 },
		{ "gold coin", chance = 50, count = 60 },
		{ "small amethyst", chance = 7, count = 3 },
		{ "great mana potion", chance = 7 },
		{ 3098, chance = 4.13 }, -- ring of healing
		{ "magician hat", chance = 1.77 },
		{ "violet gem", chance = 0.5 },
		{ "orb", chance = 0.5 },
		{ "crystal wand", chance = 0.5 },
		{ "twin axe", chance = 0.2 },
		{ "mini mummy", chance = 0.107 },
	},

	resists = { energy = 92, earth = 100, fire = 94, ice = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 750 }, over_time = { condition = "poison", total = 65, every = 4 } },
		{ element = "life drain", damage = { 75, 750 }, every = 3, chance = 7, range = 1 },
		{ element = "energy", damage = { 60, 600 }, chance = 20, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "physical", damage = { 60, 600 }, every = 3, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ slows = { by = 0.65, lasts = 60 }, every = 1, chance = 12, radius = 6, effect = "poison area" },
		{ drunk = 10, every = 1, chance = 8, range = 7, effect = "energy area", missile = "energy" },
		{ becomes = { monster = "pig", lasts = 12 }, every = 1, chance = 15, range = 7, effect = "blue magic" },
	},

	armor = 30, defense = 35,
	defenses = {
		{ heals = { 200, 500 }, every = 1, chance = 20, effect = "blue magic" },
		{ becomes = { monster = "demon", lasts = 4 }, every = 1, chance = 5, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Demon", every = 1, chance = 12 },
	},
})
