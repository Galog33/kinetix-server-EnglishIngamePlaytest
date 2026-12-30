monster("Mad Scientist", {
	health = 325, experience = 205, speed = 90,
	outfit = { look = 133, head = 39, legs = 19, feet = 20, addons = 1 },
	corpse = 18158,

	bestiary = {
		number = 528, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Magician Quarter, Trade Quarter, Factory Quarter,Isle of Evil, Tiquanda Laboratory.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Die in the name of Science!",
		"You will regret interrupting my studies!",
		"Let me test this!",
		"I will study your corpse!",
	},

	loot = {
		{ "gold coin", chance = 30, count = 65 },
		{ "gold coin", chance = 30, count = 50 },
		{ "health potion", chance = 19 },
		{ "mana potion", chance = 19 },
		{ "white mushroom", chance = 8, count = 3 },
		{ "powder herb", chance = 6.03 },
		{ 3046, chance = 2 }, -- magic light wand
		{ "life crystal", chance = 2 },
		{ "cookie", chance = 1.2, count = 5 },
		{ "cream cake", chance = 0.81 },
		{ "small enchanted amethyst", chance = 0.47 },
		{ "mastermind potion", chance = 0.13 },
	},

	resists = { energy = 20, earth = 20, fire = 10, drown = 100, ice = 10, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "drown", damage = { 20, 56 }, chance = 15, range = 7, radius = 3, effect = "poff", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 20, 36 }, chance = 15, effect = "energy hit", missile = "poison" },
		{ slows = { by = 0.3, lasts = 2 }, chance = 10, range = 7, effect = "small plants", missile = "poison" },
	},

	armor = 15, defense = 15, mitigation = 1.01,
	defenses = {
		{ heals = { 10, 30 }, chance = 15, effect = "blue magic" },
	},
})
