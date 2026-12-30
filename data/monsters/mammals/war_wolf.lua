monster("War Wolf", {
	health = 140, experience = 55, speed = 132,
	outfit = { look = 3 },
	corpse = 6009,
	mana = 420, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 3, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Orc Fort, the Orc Peninsula, Magician Tower and northwest tower or south underground of Thais, Zao steppe encaged, Vengoth.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Yoooohhuuuu!", "Grrrrrrr" },

	loot = {
		{ "ham", chance = 35, count = 2 },
		{ "warwolf fur", chance = 5.23 },
		{ "wolf paw", chance = 0.71 },
		{ 7394, chance = 0.0608 }, -- wolf trophy
	},

	resists = { earth = 20, ice = -10, holy = 10, death = -10 },
	immune = { "outfit" },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 8, defense = 15, mitigation = 0.64,
})
