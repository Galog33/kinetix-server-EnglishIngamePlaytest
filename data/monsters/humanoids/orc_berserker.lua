monster("Orc Berserker", {
	health = 210, experience = 195, speed = 125,
	outfit = { look = 8 },
	corpse = 5980,
	mana = 590, summonable = true, convinceable = true, illusionable = true,

	bestiary = {
		number = 8, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Orc Fort, Dwacatra, Orc Peninsula, Elvenbane, Edron Orc Cave, Plains of Havoc, below Point of No Return in Outlaw Camp, Maze of Lost Souls, Cyclopolis, Desert Dungeon, Ancient Temple, Foreigner Quarter, Zao Orc Land.",
	},

	prefers = { nearest = 60, weakest = 40 },
	avoids = { "fire", "energy", "poison" },

	shouts = { "KRAK ORRRRRRK!" },

	loot = {
		{ 2914, chance = 0.83 }, -- lamp
		{ "gold coin", chance = 54, count = 12 },
		{ "battle axe", chance = 6.11 },
		{ "halberd", chance = 7.28 },
		{ "chain armor", chance = 0.89 },
		{ "ham", chance = 10.4 },
		{ "hunting spear", chance = 5 },
		{ "orc tooth", chance = 3 },
		{ "orcish gear", chance = 9.4 },
		{ "orc leather", chance = 4 },
	},

	resists = { energy = 15, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 200 } },
	},

	armor = 12, defense = 15, mitigation = 0.3,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, chance = 15, effect = "red magic" },
	},
})
