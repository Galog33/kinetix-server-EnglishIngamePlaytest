monster("Orc Cult Fanatic", {
	health = 1300, experience = 1100, speed = 115,
	outfit = { look = 59 },
	corpse = 6001,

	bestiary = {
		number = 1506, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Edron Orc Cave.",
	},

	steady = 95,

	says = { "YAAARRRG!" },

	loot = {
		{ "gold coin", count = 135 },
		{ 3091, chance = 7.77 }, -- sword ring
		{ "plate shield", chance = 16.35 },
		{ "plate armor", chance = 5.9 },
		{ "brass legs", chance = 2.95 },
		{ "plate legs", chance = 4.83 },
		{ 3578, chance = 29.76 }, -- fish
		{ "great health potion", chance = 10.19 },
		{ "orc tooth", chance = 1.34 },
		{ "warrior helmet", chance = 10.19 },
		{ "orc leather", chance = 22.25 },
		{ "skull belt", chance = 13.94 },
		{ "small ruby", chance = 10.99, count = 3 },
		{ "brown mushroom", chance = 15.82, count = 4 },
		{ "cultish robe", chance = 10.46 },
	},

	resists = { physical = -10, energy = 20, earth = -10, fire = 100, holy = 20, death = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "physical", damage = { 250, 330 }, chance = 20, range = 7, missile = "throwing knife" },
	},

	armor = 22, defense = 35, mitigation = 1.56,
})
