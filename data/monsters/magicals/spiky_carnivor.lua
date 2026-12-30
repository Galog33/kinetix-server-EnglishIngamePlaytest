monster("Spiky Carnivor", {
	health = 2800, experience = 1650, speed = 160,
	outfit = { look = 1139, head = 79, body = 121, legs = 23, feet = 86, addons = 1 },
	corpse = 30099,
	light = { level = 4, color = 32 },

	bestiary = {
		number = 1722, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Carnivora's Rocks.",
	},

	avoids = { "fire" },

	says = { "The lumbering fortress!", "Beware of my spikes!", "Zuumsh!!!" },

	loot = {
		{ "platinum coin", chance = 100, count = 6 },
		{ "dark armor", chance = 20.6 },
		{ "green glass plate", chance = 16, count = 2 },
		{ "blue crystal splinter", chance = 11.4 },
		{ "brown crystal splinter", chance = 10.2 },
		{ "guardian shield", chance = 7.37 },
		{ "warrior helmet", chance = 4.97 },
		{ "rainbow quartz", chance = 3.66, count = 2 },
		{ "talon", chance = 2.95 },
		{ "prismatic quartz", chance = 2.24 },
		{ "glacier amulet", chance = 1.92 },
		{ "terra amulet", chance = 1.92 },
		{ "blue robe", chance = 1.67 },
		{ "lightning pendant", chance = 1.27 },
		{ "terra mantle", chance = 0.845 },
		{ "shockwave amulet", chance = 0.828 },
		{ "doublet", chance = 0.36 },
		{ "buckle", chance = 0.18 },
	},

	resists = { physical = 40, fire = -30 },
	reflects = { physical = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 400 } },
		{ element = "physical", damage = { 230, 380 }, chance = 10, radius = 4, effect = "groundshaker" },
	},

	armor = 71, defense = 20, mitigation = 3.08,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
