monster("Orc Cult Minion", {
	health = 1000, experience = 850, speed = 105,
	outfit = { look = 50 },
	corpse = 5996,
	pushes_creatures = false,

	bestiary = {
		number = 1507, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Edron Orc Cave.",
	},

	steady = 95,

	says = { "Orc powaaa!" },

	loot = {
		{ "gold coin", count = 166 },
		{ "strong health potion", chance = 15.93 },
		{ "small topaz", chance = 1.238, count = 3 },
		{ "orcish axe", chance = 9.19 },
		{ "cultish robe", chance = 19.36 },
		{ "red mushroom", chance = 6.25, count = 3 },
		{ "berserk potion", chance = 0.86, count = 2 },
		{ "meat", chance = 4.78 },
	},

	resists = { energy = 20, earth = -10, holy = 20, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 230 } },
		{ element = "physical", damage = { 120, 170 }, chance = 20, range = 7, missile = "spear" },
	},

	armor = 30, defense = 30, mitigation = 1.18,
})
