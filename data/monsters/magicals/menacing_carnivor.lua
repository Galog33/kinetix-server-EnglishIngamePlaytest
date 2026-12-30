monster("Menacing Carnivor", {
	health = 3500, experience = 2112, speed = 170,
	outfit = { look = 1138, head = 86, body = 51, legs = 83, feet = 91, addons = 3 },
	corpse = 30103,
	light = { level = 5, color = 184 },

	bestiary = {
		number = 1723, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Carnivora's Rocks.",
	},

	says = { "Special treatment!", "Stamp on the ground!!!", "For the boars!" },

	loot = {
		{ "platinum coin", chance = 100, count = 8 },
		{ "morning star", chance = 26.8 },
		{ "ultimate mana potion", chance = 14.3 },
		{ "violet glass plate", chance = 9.76 },
		{ "crystal sword", chance = 7.52 },
		{ "terra rod", chance = 6.47 },
		{ "small ruby", chance = 5.49 },
		{ "green crystal fragment", chance = 4.61 },
		{ "onyx chip", chance = 4.56 },
		{ "small enchanted ruby", chance = 3.25 },
		{ "knight legs", chance = 3.06 },
		{ "wand of voodoo", chance = 2.74 },
		{ "wand of starstorm", chance = 2.7 },
		{ "tiger eye", chance = 2.01 },
		{ "terra legs", chance = 2 },
		{ "serpent sword", chance = 1.86 },
		{ "machete", chance = 1.73 },
		{ "heavy machete", chance = 1.24 },
		{ "wand of dragonbreath", chance = 0.97 },
		{ "opal", chance = 0.81 },
		{ "iron helmet", chance = 0.76 },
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

	armor = 68, mitigation = 2.99,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
	},
})
