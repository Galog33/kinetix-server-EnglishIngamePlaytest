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

	loot = {
		{ "gold coin", count = 166 },
		{ "strong health potion", chance = 19.83 },
		{ "small topaz", chance = 6.002, count = 3 },
		{ "orcish axe", chance = 9.005 },
		{ "cultish robe", chance = 4.96 },
		{ "ham", chance = 7.02, count = 3 },
		{ "orc tusk", chance = 8.26, count = 2 },
		{ "green piece of cloth", chance = 4.96 },
		{ "brown crystal splinter", chance = 4.96 },
	},

	resists = { energy = 30, earth = -10, holy = 10, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
	},

	armor = 30, defense = 30, mitigation = 1.26,
})
