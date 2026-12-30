monster("Orc Marauder", {
	health = 235, experience = 205, speed = 195,
	outfit = { look = 342 },
	corpse = 10334,
	mana = 490, convinceable = true,

	bestiary = {
		number = 614, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Zao Orc Land.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrrrr" },

	loot = {
		{ "gold coin", chance = 55, count = 90 },
		{ "obsidian lance", chance = 1.11 },
		{ "orcish axe", chance = 1.32 },
		{ "crossbow", chance = 0.44 },
		{ "bow", chance = 5.21 },
		{ "meat", chance = 24.6 },
		{ "silkweaver bow", chance = 0.07 },
		{ "orc tooth", chance = 3.89 },
		{ "shaggy tail", chance = 10.09 },
		{ "broken crossbow", chance = 4.83 },
		{ "orc leather", chance = 3.8 },
	},

	resists = { energy = 20, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "physical", damage = { 0, 100 }, chance = 50, range = 7, missile = "onyx arrow" },
	},

	armor = 16, defense = 25, mitigation = 1.31,
	defenses = {
		{ hastens = { by = 0.35, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
