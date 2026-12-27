monster("Orc Leader", {
	health = 450, experience = 270, speed = 115,
	outfit = { look = 59 },
	corpse = 6001,
	mana = 640, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 59, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Orc Fort, Edron Orc Cave, South of the temple in PoH, Maze of Lost Souls, Cyclopolis, Zao Orc Land.",
	},

	prefers = { nearest = 70, weakest = 15, most_harmful = 15 },
	avoids = { "energy", "poison" },

	says = { "Ulderek futgyr human!" },

	loot = {
		{ "gold coin", chance = 28, count = 35 },
		{ 3091, chance = 3.92 }, -- sword ring
		{ "longsword", chance = 2.8 },
		{ "throwing knife", chance = 9.95, count = 4 },
		{ "broadsword", chance = 0.61 },
		{ 3307, chance = 1.86 }, -- scimitar
		{ "plate armor", chance = 1.65 },
		{ "warrior helmet", chance = 0.18 },
		{ "brass legs", chance = 3.1 },
		{ "plate shield", chance = 1.65 },
		{ "plate legs", chance = 0.44 },
		{ 3578, chance = 29.4 }, -- fish
		{ "brown mushroom", chance = 9.65 },
		{ "royal spear", chance = 2.4 },
		{ "health potion", chance = 0.55 },
		{ "orc tooth", chance = 1.03 },
		{ "orc leather", chance = 19.51 },
		{ "skull belt", chance = 2.008 },
	},

	resists = { energy = 20, earth = -10, fire = 100, holy = 20, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 185 } },
		{ element = "physical", damage = { 0, 70 }, chance = 20, range = 7, missile = "throwing knife" },
	},

	armor = 20, defense = 25, mitigation = 1.18,
})
