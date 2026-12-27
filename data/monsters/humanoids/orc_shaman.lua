monster("Orc Shaman", {
	health = 115, experience = 110, speed = 70,
	outfit = { look = 6 },
	corpse = 5978,
	illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 6, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Edron Orc Cave, Temple of Xayepocax, below Point of No Return in Outlaw Camp, Venore Orc Cave, Maze of Lost Souls, Orc Fort, north west of Thais, Elvenbane, Plains Of Havoc, Foreigner Quarter, Zao Orc Land.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Huumans stinkk!", "Grak brrretz gulu." },

	loot = {
		{ 2824, chance = 0.52 }, -- book
		{ "gold coin", chance = 90, count = 5 },
		{ "wand of decay", chance = 1 },
		{ "spear", chance = 4.85 },
		{ "chain armor", chance = 8.75 },
		{ "corncob", chance = 10.6, count = 2 },
		{ "orc tooth", chance = 2.1 },
		{ "broken shamanic staff", chance = 10.3 },
		{ "shamanic hood", chance = 6.86 },
		{ "orc leather", chance = 4.3 },
		{ 23986, chance = 1 }, -- heavy old tome
	},

	resists = { energy = 50, earth = -10, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "energy", damage = { 20, 31 }, chance = 15, range = 7, missile = "energy ball" },
		{ element = "fire", damage = { 5, 43 }, chance = 5, range = 7, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 8, defense = 10, mitigation = 0.25,
	defenses = {
		{ heals = { 27, 43 }, chance = 60, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Snake", chance = 20, most = 3 },
	},
})
