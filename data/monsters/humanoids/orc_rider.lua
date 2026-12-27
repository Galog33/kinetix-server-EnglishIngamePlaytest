monster("Orc Rider", {
	health = 180, experience = 110, speed = 130,
	outfit = { look = 4 },
	corpse = 6010,
	mana = 490, convinceable = true,

	bestiary = {
		number = 4, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Orc Fort, Orc Peninsula, near Dark Cathedral, Zao Orc Land.",
	},

	prefers = { nearest = 70, weakest = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Orc arga Huummmak!", "Grrrrrrr" },

	loot = {
		{ 2920, chance = 0.98 }, -- torch
		{ 3012, chance = 10.21 }, -- wolf tooth chain
		{ "gold coin", chance = 46, count = 81 },
		{ "obsidian lance", chance = 1.1 },
		{ "orcish axe", chance = 6.88 },
		{ "scale armor", chance = 0.61 },
		{ "battle shield", chance = 9.9 },
		{ "meat", chance = 24, count = 3 },
		{ "orc tooth", chance = 2 },
		{ "warwolf fur", chance = 9.41 },
		{ "orc leather", chance = 9.76 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 130 } },
	},

	armor = 9, defense = 15, mitigation = 0.51,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
