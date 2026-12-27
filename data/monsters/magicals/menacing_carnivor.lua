monster("Menacing Carnivor", {
	health = 3500, experience = 2112, speed = 170,
	outfit = { look = 1138, head = 86, body = 51, legs = 83, feet = 91, addons = 3 },
	corpse = 30103,
	light = { level = 5, color = 184 },

	bestiary = {
		number = 1723, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Carnivora's Rocks.",
	},

	loot = {
		{ "platinum coin", chance = 65.41, count = 8 },
		{ "morning star", chance = 16.73 },
		{ "ultimate mana potion", chance = 9.82 },
		{ "violet glass plate", chance = 0.691 },
		{ "crystal sword", chance = 4.75 },
		{ "terra rod", chance = 4.48 },
		{ "small ruby", chance = 4 },
		{ "onyx chip", chance = 3.35 },
		{ "green crystal fragment", chance = 3.18 },
		{ "small enchanted ruby", chance = 2.05 },
		{ "terra legs", chance = 2 },
		{ "knight legs", chance = 1.78 },
		{ "machete", chance = 1.73 },
		{ "wand of voodoo", chance = 1.57 },
		{ "heavy machete", chance = 1.24 },
		{ "wand of starstorm", chance = 1.24 },
		{ "wand of dragonbreath", chance = 0.97 },
		{ "tiger eye", chance = 0.92 },
		{ "opal", chance = 0.81 },
		{ "iron helmet", chance = 0.76 },
		{ "serpent sword", chance = 0.7 },
		{ "wand of decay", chance = 0.49 },
	},

	resists = { physical = 50, ice = -20 },
	reflects = { physical = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 300, 450 } },
		{ element = "life drain", damage = { 100, 180 }, chance = 20, length = 4, effect = "smoke" },
		{ element = "life drain", damage = { 100, 200 }, chance = 14, length = 4, effect = "poison area" },
		{ element = "physical", damage = { 150, 330 }, chance = 15, radius = 4, effect = "groundshaker" },
	},

	armor = 68, mitigation = 1.88,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
