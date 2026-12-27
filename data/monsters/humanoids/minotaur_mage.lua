monster("Minotaur Mage", {
	health = 155, experience = 150, speed = 85,
	outfit = { look = 23 },
	corpse = 5981,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 23, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Cyclopolis, Mintwallin, Maze of Lost Souls, Dark Pyramid, Folda (hidden cave), Kazordoon (The Horned Fox's hideout), the Plains of Havoc, Point of No Return south of Outlaw Camp, Elvenbane, the depths of Fibula Dungeon (level 50+), cave east from Dwarf Bridge, Foreigner Quarter, Rookgaard Minotaur Hell (not reachable).",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Learrn tha secrret uf deathhh!", "Kaplar!" },

	loot = {
		{ 2920, chance = 4.95 }, -- torch
		{ "gold coin", chance = 85.78, count = 35 },
		{ "wand of cosmic energy", chance = 0.6 },
		{ "leather helmet", chance = 3 },
		{ "leather legs", chance = 5.19 },
		{ 3595, chance = 15.003, count = 8 }, -- carrot
		{ "minotaur leather", chance = 2.29 },
		{ "taurus mace", chance = 1 },
		{ "mana potion", chance = 0.49 },
		{ "minotaur horn", chance = 3.02, count = 2 },
		{ "purple robe", chance = 6.43, count = 2 },
	},

	resists = { energy = 20, earth = 20, ice = -10, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "energy", damage = { 20, 59 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "fire", damage = { 50, 105 }, chance = 15, range = 7, radius = 1, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "energy field", chance = 10, range = 7, radius = 1, missile = "energy ball", aim = "target" },
	},

	armor = 18, defense = 15, mitigation = 1.04,
})
