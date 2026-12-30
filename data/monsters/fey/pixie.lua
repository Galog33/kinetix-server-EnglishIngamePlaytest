monster("Pixie", {
	health = 770, experience = 700, speed = 120,
	outfit = { look = 982 },
	corpse = 25811,
	mana = 450, pushes_creatures = false,

	bestiary = {
		number = 1438, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist.",
	},

	distance = 4, flees_below = 30,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Glamour, glitter, glistering things! Do you have any of those?",
		"Sweet dreams!",
		"You might be a threat! I'm sorry but I can't allow you to linger here.",
		"Let's try a step or two!",
	},

	loot = {
		{ "gold coin", chance = 60.1, count = 177 },
		{ "wild flowers", chance = 18 },
		{ "dandelion seeds", chance = 14.7 },
		{ "fresh fruit", chance = 10.1, count = 2 },
		{ "leaf star", chance = 10, count = 5 },
		{ "colourful snail shell", chance = 9.78 },
		{ "star herb", chance = 4.92 },
		{ 3046, chance = 4.42 }, -- magic light wand
		{ "great mana potion", chance = 3.27 },
		{ "red rose", chance = 3.13 },
		{ "rainbow quartz", chance = 3.01, count = 3 },
		{ "small enchanted amethyst", chance = 2.09, count = 2 },
		{ "green mushroom", chance = 1.69 },
		{ "strong mana potion", chance = 0.906 },
		{ "small topaz", chance = 0.592, count = 2 },
		{ "dream blossom staff", chance = 0.563 },
		{ "butterfly ring", chance = 0.492 },
		{ "wooden spellbook", chance = 0.338 },
	},

	resists = { physical = -5, earth = 60, fire = -10, ice = -5, holy = 60, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "energy", damage = { 85, 135 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ slows = { by = 0.44, lasts = 7 }, chance = 11, length = 4, spread = 2, effect = "green magic" },
		{ element = "energy", damage = { 0, 100 }, chance = 30, range = 4, missile = "leafstar" },
		{ "pixie skill reducer", chance = 20 },
	},

	armor = 52, defense = 45, mitigation = 1.65,
	defenses = {
		{ heals = { 40, 75 }, chance = 25, effect = "green magic" },
	},
})
