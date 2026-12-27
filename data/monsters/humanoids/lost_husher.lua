monster("Lost Husher", {
	health = 1600, experience = 1100, speed = 125,
	outfit = { look = 537 },
	corpse = 17684,

	bestiary = {
		number = 924, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Caves of the Lost, Lower Spike and in the Lost Dwarf version of the Forsaken Mine.",
	},

	distance = 4,
	avoids = { "energy" },

	says = { "Arr far zwar!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "platinum coin", chance = 58.67, count = 2 },
		{ "fire axe", chance = 0.33 },
		{ "skull staff", chance = 0.28 },
		{ "guardian shield", chance = 0.83 },
		{ "tower shield", chance = 0.44 },
		{ "brown mushroom", chance = 14.92, count = 2 },
		{ "spiked squelcher", chance = 0.05 },
		{ "strong health potion", chance = 11.05, count = 3 },
		{ "great mana potion", chance = 10.77, count = 2 },
		{ "terra legs", chance = 0.05 },
		{ "terra boots", chance = 0.88 },
		{ "small topaz", chance = 9.78 },
		{ "clay lump", chance = 0.5 },
		{ 12600, chance = 10.93 }, -- coal
		{ "buckle", chance = 8.18 },
		{ "buckle", chance = 0.77 },
		{ "bonecarving knife", chance = 8.51 },
		{ "wimp tooth chain", chance = 8.95 },
		{ "skull shatterer", chance = 12.32 },
		{ "red hair dye", chance = 8.51 },
		{ "basalt figurine", chance = 8.56 },
	},

	resists = { physical = 5, energy = 10, earth = 100, fire = 25, holy = -10, death = 20 },
	immune = { "paralysis" },

	attacks = {
		{ element = "death", damage = { 150, 300 }, chance = 10, length = 6, effect = "black smoke" },
		{ element = "death", damage = { 150, 200 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "earth", damage = { 150, 250 }, chance = 10, range = 7, radius = 2, effect = "green magic", missile = "small earth", aim = "target" },
		{ drunk = 6, chance = 10, radius = 4, effect = "red sound" },
	},

	armor = 55, defense = 25, mitigation = 1.35,
	defenses = {
		{ heals = { 75, 92 }, chance = 15, effect = "yellow energy" },
		{ invisible = 10, chance = 15, effect = "teleport" },
	},
})
