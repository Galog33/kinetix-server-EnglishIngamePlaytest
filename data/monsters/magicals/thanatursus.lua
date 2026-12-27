monster("Thanatursus", {
	health = 7200, experience = 6300, speed = 200,
	outfit = { look = 1134 },
	corpse = 30069,

	bestiary = {
		number = 1728, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Haunted Temple, Court of Winter, Dream Labyrinth.",
	},

	avoids = { "poison" },

	says = { "Uuuuuuuuuaaaaaarg!!!", "Nobody will ever escape from this place, muwahaha!!!" },

	loot = {
		{ "platinum coin", count = 17 },
		{ "meat", chance = 90, count = 3 },
		{ "great spirit potion", chance = 50, count = 3 },
		{ "ultimate health potion", chance = 50 },
		{ "essence of a bad dream", chance = 17 },
		{ "knight axe", chance = 14 },
		{ "mino shield", chance = 12 },
		{ "terra boots", chance = 7 },
		{ "terra hood", chance = 6.4 },
		{ "beastslayer axe", chance = 0.5 },
		{ "black shield", chance = 3.5 },
		{ "bloody pincers", chance = 4.2 },
		{ "dark shield", chance = 1.5 },
		{ "obsidian lance", chance = 1.5 },
		{ "sickle", chance = 1.1 },
		{ "titan axe", chance = 1.1 },
		{ "wand of cosmic energy", chance = 0.4 },
		{ "wand of defiance", chance = 0.4 },
		{ "warrior's axe", chance = 0.4 },
		{ "warrior's shield", chance = 0.4 },
	},

	resists = { physical = 30, energy = 50, drown = 100, holy = 20, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 450 } },
		{ element = "holy", damage = { 250, 400 }, chance = 20, radius = 3, effect = "holy area", aim = "target" },
		{ element = "energy", damage = { 280, 450 }, chance = 20, length = 4, effect = "energy area" },
		{ element = "physical", damage = { 250, 400 }, chance = 15, radius = 6, effect = "blocked hit", aim = "target" },
	},

	armor = 78, defense = 25,
	defenses = {
		{ heals = { 150, 250 }, chance = 14, effect = "blue magic" },
	},
})
