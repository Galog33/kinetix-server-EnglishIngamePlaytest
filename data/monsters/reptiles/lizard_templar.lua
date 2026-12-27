monster("Lizard Templar", {
	health = 410, experience = 155, speed = 87,
	outfit = { look = 113 },
	corpse = 4239,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 113, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Chor, the lizard city south-east from Port Hope. They can also be found in Yalahar's Foreigner Quarter and in Zzaion.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Hissss!" },

	loot = {
		{ "gold coin", chance = 84, count = 60 },
		{ "small emerald", chance = 0.25 },
		{ 3264, chance = 4 }, -- sword
		{ "morning star", chance = 1.99 },
		{ "short sword", chance = 9.5 },
		{ "steel helmet", chance = 2 },
		{ "plate armor", chance = 1 },
		{ "templar scytheblade", chance = 0.5 },
		{ "salamander shield", chance = 0.11 },
		{ "zaoan monk robe", chance = 0.1 },
		{ "lizard leather", chance = 0.88 },
		{ "lizard scale", chance = 0.99 },
		{ "health potion", chance = 0.89 },
	},

	resists = { energy = 20, earth = 100, fire = -10, ice = 10 },

	attacks = {
		{ "melee", damage = { 0, 70 } },
	},

	armor = 26, defense = 20, mitigation = 0.51,
})
