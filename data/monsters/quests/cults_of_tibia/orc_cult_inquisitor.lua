monster("Orc Cult Inquisitor", {
	health = 1500, experience = 1150, speed = 125,
	outfit = { look = 8 },
	corpse = 5980,

	bestiary = {
		number = 1505, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Edron Orc Cave.",
	},

	steady = 95,

	says = { "You unorcish scum will die!" },

	loot = {
		{ "gold coin", count = 221 },
		{ "strong health potion", chance = 18.39 },
		{ "bug meat", chance = 17.16 },
		{ "orcish gear", chance = 15.46 },
		{ "halberd", chance = 9.89 },
		{ "cultish robe", chance = 9.89 },
		{ "ham", chance = 8.96 },
		{ "orcish axe", chance = 8.21 },
		{ "red mushroom", chance = 7.73, count = 3 },
		{ "orc leather", chance = 7.73 },
		{ "battle axe", chance = 6.34 },
		{ "black pearl", chance = 6.16, count = 2 },
		{ "orc tooth", chance = 5.41 },
		{ "small ruby", chance = 5.39, count = 5 },
		{ "berserk potion", chance = 2.94 },
	},

	resists = { energy = 15, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 40, defense = 40, mitigation = 2.31,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, chance = 30, effect = "red magic" },
	},
})
