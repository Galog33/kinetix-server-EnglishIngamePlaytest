monster("Pooka", {
	health = 500, experience = 500, speed = 115,
	outfit = { look = 977 },
	corpse = 25823,
	pushes_creatures = false,

	bestiary = {
		number = 1435, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (daytime).",
	},

	flees_below = 30,
	avoids = { "fire", "energy", "poison" },

	says = { "This was the initial trick, but the second follows quick!", "Hoppel-di-hopp!", "Jinx!" },

	loot = {
		{ "gold coin", chance = 100, count = 135 },
		{ 3595, chance = 19.8, count = 3 }, -- carrot
		{ "strong health potion", chance = 12.5 },
		{ "shimmering beetles", chance = 10.5 },
		{ "rainbow quartz", chance = 5.8, count = 2 },
		{ "small stone", chance = 4.91, count = 5 },
		{ "cookie", chance = 3.82, count = 5 },
		{ "small enchanted ruby", chance = 3.4, count = 2 },
		{ "opal", chance = 3.01, count = 2 },
		{ "fern", chance = 2.8 },
		{ "orange mushroom", chance = 2.7 },
		{ 3049, chance = 0.492 }, -- stealth ring
		{ "dream blossom staff", chance = 0.434 },
		{ "carrot on a stick", chance = 0.02 },
	},

	resists = { energy = -10, earth = 70, fire = 20, ice = 20, holy = 20, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ element = "earth", damage = { 0, 50 }, chance = 15, range = 4, effect = "stones", missile = "small stone" },
		{ drunk = 5, chance = 11, length = 4, spread = 2, effect = "stun" },
	},

	armor = 38, defense = 38, mitigation = 1.56,
	defenses = {
		{ heals = { 40, 60 }, chance = 25, effect = "green magic" },
	},
})
