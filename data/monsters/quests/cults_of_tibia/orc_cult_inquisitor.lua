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
		{ "strong health potion", chance = 18.39 },
		{ "gold coin", count = 221 },
		{ "black pearl", chance = 0.51, count = 2 },
		{ "berserk potion", chance = 2.94 },
		{ "small ruby", chance = 4.02, count = 5 },
		{ "battle axe", chance = 6.34 },
		{ "bug meat", chance = 17.16 },
		{ "red mushroom", chance = 7.73, count = 3 },
		{ "halberd", chance = 9.89 },
		{ "orcish axe", chance = 0.85 },
		{ "cultish robe", chance = 9.89 },
		{ "ham", chance = 8.96 },
		{ "orc tooth", chance = 5.41 },
		{ "orcish gear", chance = 15.46 },
		{ "orc leather", chance = 7.73 },
	},

	resists = { energy = 15, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
	},

	armor = 40, defense = 40, mitigation = 1.46,
	defenses = {
		{ hastens = { by = 0.29, lasts = 6 }, chance = 30, effect = "red magic" },
	},
})
