monster("Orc Cultist", {
	health = 1350, experience = 950, speed = 95,
	outfit = { look = 7 },
	corpse = 5979,
	pushes_creatures = false,

	bestiary = {
		number = 1503, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Edron Orc Cave.",
	},

	retarget = false,
	steady = 95,

	says = { "All power to the orcs!" },

	loot = {
		{ "gold coin", count = 166 },
		{ "strong health potion", chance = 19.83 },
		{ "orcish axe", chance = 9.005 },
		{ "ham", chance = 7.02, count = 2 },
		{ "green piece of cloth", chance = 4.96 },
		{ "small topaz", chance = 4.1, count = 2 },
		{ "cultish robe", chance = 3.33 },
		{ "brown crystal splinter", chance = 2.16, count = 2 },
		{ "berserk potion", chance = 0.848 },
		{ "orc tusk", chance = 0.404, count = 2 },
	},

	resists = { energy = 30, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 30, defense = 30, mitigation = 2,
})
