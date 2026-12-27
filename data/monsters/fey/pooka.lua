monster("Pooka", {
	health = 500, experience = 500, speed = 115,
	outfit = { look = 977 },
	corpse = 25823,
	pushes_creatures = false,

	bestiary = {
		number = 1435, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (daytime).",
	},

	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "This was the initial trick, but the second follows quick!", "Hoppel-di-hopp!", "Jinx!" },

	loot = {
		{ "carrot on a stick", chance = 0.02 },
		{ "dream blossom staff", chance = 0.02 },
		{ "small stone", chance = 0.2, count = 5 },
		{ "gold coin", chance = 30, count = 100 },
		{ 3049, chance = 0.492 }, -- stealth ring
		{ 3595, chance = 55, count = 3 }, -- carrot
		{ "strong health potion", chance = 0.719 },
		{ "orange mushroom", chance = 10 },
		{ "fern", chance = 30.1 },
		{ "opal", chance = 5.155 },
		{ "shimmering beetles", chance = 0.591 },
		{ "rainbow quartz", chance = 5.8 },
		{ "small enchanted ruby", chance = 3.4, count = 2 },
	},

	resists = { energy = -10, earth = 70, fire = 20, ice = 20, holy = 20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "earth", damage = { 0, 50 }, chance = 15, range = 4, effect = "stones", missile = "small stone" },
		{ drunk = 5, chance = 11, length = 4, spread = 2, effect = "stun" },
	},

	armor = 38, defense = 38, mitigation = 0.99,
	defenses = {
		{ heals = { 40, 60 }, chance = 25, effect = "green magic" },
	},
})
