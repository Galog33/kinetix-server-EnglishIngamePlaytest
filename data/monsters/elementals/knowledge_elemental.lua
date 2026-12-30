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
		{ "small amethyst", chance = 75.3, count = 6 },
		{ "book page", chance = 37.6, count = 6 },
		{ "glowing rune", chance = 33.6, count = 10 },
		{ "silken bookmark", chance = 26.3 },
		{ "quill", chance = 22.4 },
		{ "ultimate mana potion", chance = 15.2 },
		{ "flash arrow", chance = 15.1, count = 15 },
		{ "guardian shield", chance = 10 },
		{ "mana potion", chance = 10 },
		{ "ultimate health potion", chance = 10, count = 2 },
		{ 3051, chance = 7.49 }, -- energy ring
		{ "throwing star", chance = 6.96, count = 15 },
		{ "wand of cosmic energy", chance = 4.7 },
		{ "crystal sword", chance = 4.68 },
		{ "obsidian lance", chance = 2.91 },
		{ "silver amulet", chance = 2.4 },
		{ "might ring", chance = 1.87 },
		{ "lightning pendant", chance = 1.66 },
		{ 3007, chance = 1.25 }, -- crystal ring
		{ "wand of defiance", chance = 1.15 },
		{ "spellweaver's robe", chance = 0.379 },
	},

	resists = { energy = 100, holy = 50, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 400 } },
		{ element = "holy", damage = { 200, 680 }, chance = 10, radius = 3, effect = "holy", aim = "target" },
		{ element = "energy", damage = { 200, 680 }, chance = 14, range = 7, missile = "energy" },
	},

	armor = 76, defense = 33, mitigation = 3.31,
	defenses = {
		{ element = "physical", damage = { 100, 300 }, chance = 40, radius = 3, effect = "blocked hit" },
		{ element = "physical", damage = { 100, 300 }, every = 0.2, chance = 55, radius = 3, effect = "energy hit" },
	},
})
