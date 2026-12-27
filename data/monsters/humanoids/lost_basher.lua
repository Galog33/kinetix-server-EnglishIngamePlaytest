monster("Lost Basher", {
	health = 2600, experience = 2300, speed = 130,
	outfit = { look = 538 },
	corpse = 17683,

	bestiary = {
		number = 925, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Caves of the Lost, Lower Spike and in the Lost Dwarf version of the Forsaken Mine.",
	},

	steady = 80,
	avoids = { "energy" },

	says = { "Yhouuuu!" },

	loot = {
		{ "piggy bank", chance = 4.45 },
		{ "gold coin", chance = 60, count = 100 },
		{ "platinum coin", chance = 70, count = 2 },
		{ "fire axe", chance = 0.31 },
		{ "war axe", chance = 0.12 },
		{ "knight legs", chance = 0.31 },
		{ "black shield", chance = 3.71 },
		{ "brown mushroom", chance = 15.17, count = 2 },
		{ "iron ore", chance = 5.28 },
		{ "chaos mace", chance = 0.16 },
		{ "spiked squelcher", chance = 0.42 },
		{ "great mana potion", chance = 11.24 },
		{ "terra boots", chance = 0.78 },
		{ "ultimate health potion", chance = 10.25 },
		{ "small topaz", chance = 10.2 },
		{ 12600, chance = 21.13 }, -- coal
		{ "blue crystal shard", chance = 0.84 },
		{ "lost basher's spike", chance = 17.26 },
		{ "lost basher's spike", chance = 14.38 },
		{ "bloody dwarven beard", chance = 1.73 },
		{ "pair of iron fists", chance = 1.41 },
		{ "buckle", chance = 10.93 },
		{ "bonecarving knife", chance = 7.32 },
		{ "basalt fetish", chance = 8.8 },
		{ "basalt figurine", chance = 9.47 },
	},

	resists = { energy = 5, earth = 100, fire = 25, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 351 } },
		{ element = "physical", damage = { 0, 220 }, chance = 15, range = 7, radius = 3, effect = "explosion", missile = "whirling axe", aim = "target" },
		{ drunk = 6, chance = 15, radius = 4, effect = "red sound", missile = "whirling club", aim = "target" },
		{ slows = { by = 0.65, lasts = 15 }, chance = 15, radius = 2, effect = "energy hit" },
	},

	armor = 57, defense = 30, mitigation = 1.62,
	defenses = {
		{ heals = { 250, 500 }, chance = 10, effect = "blue magic" },
	},
})
