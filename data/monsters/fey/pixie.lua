monster("Pixie", {
	health = 770, experience = 700, speed = 120,
	outfit = { look = 982 },
	corpse = 25811,
	mana = 450, pushes_creatures = false,

	bestiary = {
		number = 1438, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist.",
	},

	distance = 4, flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Glamour, glitter, glistering things! Do you have any of those?",
		"Sweet dreams!",
		"You might be a threat! I'm sorry but I can't allow you to linger here.",
		"Let's try a step or two!",
	},

	loot = {
		{ "gold coin", chance = 30, count = 90 },
		{ "butterfly ring", chance = 0.492 },
		{ "wooden spellbook", chance = 0.092 },
		{ "dream blossom staff", chance = 0.092 },
		{ 3046, chance = 0.492 }, -- magic light wand
		{ "green mushroom", chance = 0.492 },
		{ "small enchanted amethyst", chance = 0.492, count = 2 },
		{ "small topaz", chance = 0.592, count = 2 },
		{ "rainbow quartz", chance = 0.719, count = 3 },
		{ "colourful snail shell", chance = 0.719 },
		{ "star herb", chance = 0.719 },
		{ "leaf star", chance = 10, count = 5 },
		{ "red rose", chance = 30.1 },
		{ "strong mana potion", chance = 6.8 },
		{ "wild flowers", chance = 5.155 },
		{ "great mana potion", chance = 0.591 },
		{ "dandelion seeds", chance = 5.8 },
		{ "fresh fruit", chance = 3.4, count = 2 },
	},

	resists = { physical = -5, earth = 60, fire = -10, ice = -5, holy = 60, death = 30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "energy", damage = { 85, 135 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ slows = { by = 0.44, lasts = 7 }, chance = 11, length = 4, spread = 2, effect = "green magic" },
		{ element = "energy", damage = { 0, 100 }, chance = 30, range = 4, missile = "leafstar" },
		{ "pixie skill reducer", chance = 20 },
	},

	armor = 50, defense = 45,
	defenses = {
		{ heals = { 40, 75 }, chance = 25, effect = "green magic" },
	},
})
