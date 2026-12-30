monster("Thanatursus", {
	health = 7200, experience = 6300, speed = 180,
	outfit = { look = 1134 },
	corpse = 30069,

	bestiary = {
		number = 1728, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Haunted Temple, Court of Winter, Dream Labyrinth.",
	},

	flees_below = 20,
	avoids = { "poison" },

	says = { "Uuuuuuuuuaaaaaarg!!!", "Nobody will ever escape from this place, muwahaha!!!" },

	loot = {
		{ "platinum coin", count = 17 },
		{ "meat", chance = 50.1, count = 3 },
		{ 3582, chance = 15.2 }, -- ham
		{ "essence of a bad dream", chance = 12.7, count = 6 },
		{ "halberd", chance = 12.2 },
		{ "terra boots", chance = 9.66 },
		{ "ultimate health potion", chance = 8.63 },
		{ "terra hood", chance = 6.4 },
		{ "great spirit potion", chance = 6.34, count = 3 },
		{ "knight axe", chance = 5.61 },
		{ "mino shield", chance = 5.11 },
		{ "wand of cosmic energy", chance = 4.2 },
		{ "beastslayer axe", chance = 4.09 },
		{ "dark shield", chance = 3.61 },
		{ "black shield", chance = 3.5 },
		{ "warrior's shield", chance = 2.97 },
		{ "sickle", chance = 2.77 },
		{ "obsidian lance", chance = 2.57 },
		{ "bloody pincers", chance = 1.84 },
		{ "warrior's axe", chance = 1.76 },
		{ "wand of defiance", chance = 1.63 },
		{ "titan axe", chance = 1.62 },
	},

	resists = { physical = 30, energy = 50, drown = 100, holy = 20, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 450 } },
		{ element = "holy", damage = { 250, 400 }, chance = 20, radius = 3, effect = "holy area", aim = "target" },
		{ element = "energy", damage = { 280, 450 }, chance = 20, length = 4, effect = "energy area" },
		{ element = "physical", damage = { 250, 400 }, chance = 15, radius = 6, effect = "blocked hit", aim = "target" },
	},

	armor = 78, defense = 25, mitigation = 3.22,
	defenses = {
		{ heals = { 150, 250 }, chance = 14, effect = "blue magic" },
	},
})
