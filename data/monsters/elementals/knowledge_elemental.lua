monster("Knowledge Elemental", {
	health = 10500, experience = 10603, speed = 230,
	outfit = { look = 1065 },
	race = "undead",
	corpse = 28605,
	light = { level = 4, color = 71 },

	bestiary = {
		number = 1670, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4, occurrence = "uncommon",
		places = "Secret Library energy section.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = {
		"Did you know... there are over 200 bones in your body to break?",
		"Did you know... a lot of so-called trivia facts aren't even remotely true?",
		"Did you know... fear can be smelled?",
		"Did you know... you could die in 1.299.223 ways within the next ten seconds?",
	},

	loot = {
		{ "platinum coin", count = 9 },
		{ "book page", chance = 10, count = 6 },
		{ "small amethyst", chance = 10, count = 8 },
		{ "glowing rune", chance = 10, count = 3 },
		{ "quill", chance = 10, count = 3 },
		{ "silken bookmark", chance = 10, count = 3 },
		{ "flash arrow", chance = 10, count = 6 },
		{ "throwing star", chance = 10, count = 10 },
		{ "crystal sword", chance = 10 },
		{ 3051, chance = 10 }, -- energy ring
		{ "guardian shield", chance = 10 },
		{ "mana potion", chance = 10, count = 10 },
		{ "ultimate mana potion", chance = 10, count = 8 },
		{ "ultimate health potion", chance = 10, count = 8 },
		{ "wand of cosmic energy", chance = 0.3 },
	},

	resists = { energy = 100, holy = 50, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 400 } },
		{ element = "holy", damage = { 200, 680 }, chance = 10, radius = 3, effect = "holy", aim = "target" },
		{ element = "energy", damage = { 200, 680 }, chance = 14, range = 7, missile = "energy" },
	},

	armor = 76, defense = 33, mitigation = 2.08,
	defenses = {
		{ element = "physical", damage = { 100, 300 }, chance = 40, radius = 3, effect = "blocked hit" },
		{ element = "physical", damage = { 100, 300 }, every = 0.2, chance = 55, radius = 3, effect = "energy hit" },
	},
})
