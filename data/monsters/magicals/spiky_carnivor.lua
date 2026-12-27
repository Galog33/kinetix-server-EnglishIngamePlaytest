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

	loot = {
		{ "platinum coin", chance = 66.23, count = 6 },
		{ "dark armor", chance = 13.87 },
		{ "green glass plate", chance = 10.49, count = 2 },
		{ "blue crystal splinter", chance = 7.59 },
		{ "brown crystal splinter", chance = 7.33 },
		{ "guardian shield", chance = 5.01 },
		{ "warrior helmet", chance = 2.98 },
		{ "rainbow quartz", chance = 2.54, count = 2 },
		{ "talon", chance = 2 },
		{ "glacier amulet", chance = 1.92 },
		{ "terra amulet", chance = 1.92 },
		{ "blue robe", chance = 1.67 },
		{ "prismatic quartz", chance = 1.38 },
		{ "lightning pendant", chance = 1.27 },
		{ "doublet", chance = 0.36 },
		{ "terra mantle", chance = 0.33 },
		{ "buckle", chance = 0.18 },
		{ "shockwave amulet", chance = 0.15 },
	},

	resists = { physical = 40, fire = -30 },
	reflects = { physical = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 400 } },
		{ element = "physical", damage = { 230, 380 }, chance = 10, radius = 4, effect = "groundshaker" },
	},

	armor = 71, defense = 20, mitigation = 1.94,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
