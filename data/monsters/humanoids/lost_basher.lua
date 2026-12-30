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
		{ "gold coin", chance = 100, count = 100 },
		{ "platinum coin", chance = 70 },
		{ 12600, chance = 21.13 }, -- coal
		{ "bloody dwarven beard", chance = 17.4 },
		{ "lost basher's spike", chance = 17.26 },
		{ "brown mushroom", chance = 15.17, count = 2 },
		{ "lost basher's spike", chance = 14.38 },
		{ "wimp tooth chain", chance = 12.1 },
		{ "red hair dye", chance = 11.8 },
		{ "great mana potion", chance = 11.24 },
		{ "ultimate health potion", chance = 10.25 },
		{ "small topaz", chance = 10.2 },
		{ "bonecarving knife", chance = 10.1 },
		{ "basalt figurine", chance = 9.47 },
		{ "basalt fetish", chance = 8.8 },
		{ "bone fetish", chance = 7.55 },
		{ "iron ore", chance = 5.28 },
		{ "piggy bank", chance = 4.45 },
		{ "black shield", chance = 3.71 },
		{ 3097, chance = 2.42 }, -- dwarven ring
		{ "pair of iron fists", chance = 1.41 },
		{ "blue crystal shard", chance = 1.33 },
		{ "buckle", chance = 1.11 },
		{ "knight axe", chance = 0.913 },
		{ "terra boots", chance = 0.78 },
		{ "knight legs", chance = 0.577 },
		{ "spiked squelcher", chance = 0.42 },
		{ "fire axe", chance = 0.31 },
		{ "chaos mace", chance = 0.16 },
		{ "war axe", chance = 0.12 },
	},

	resists = { energy = 5, earth = 100, fire = 25, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 351 } },
		{ element = "physical", damage = { 0, 220 }, chance = 15, range = 7, radius = 3, effect = "explosion", missile = "whirling axe", aim = "target" },
		{ drunk = 6, chance = 15, radius = 4, effect = "red sound", missile = "whirling club", aim = "target" },
		{ slows = { by = 0.65, lasts = 15 }, chance = 15, radius = 2, effect = "energy hit" },
	},

	armor = 57, defense = 30, mitigation = 2.58,
	defenses = {
		{ heals = { 250, 500 }, chance = 10, effect = "blue magic" },
	},
})
