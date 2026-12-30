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
		{ "gold coin", chance = 46, count = 81 },
		{ "meat", chance = 24, count = 3 },
		{ 3012, chance = 10.21 }, -- wolf tooth chain
		{ "orc leather", chance = 9.76 },
		{ "warwolf fur", chance = 9.41 },
		{ "orcish axe", chance = 6.88, count = 2 },
		{ "orc tooth", chance = 2 },
		{ "obsidian lance", chance = 1.1 },
		{ "battle shield", chance = 1.03 },
		{ 2920, chance = 0.98 }, -- torch
		{ "scale armor", chance = 0.61 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 130 } },
	},

	armor = 9, defense = 15, mitigation = 0.8,
	defenses = {
		{ hastens = { by = 0.2, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
