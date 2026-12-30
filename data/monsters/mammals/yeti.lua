monster("Yeti", {
	health = 950, experience = 460, speed = 125,
	outfit = { look = 110 },
	corpse = 6038,
	prey = false,

	bestiary = {
		number = 110, class = "mammal", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Folda, Chyllfroest, Isle of Merriment.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy", "poison" },

	says = { "Yooodelaaahooohooo", "Yooodelaaaheehee" },

	loot = {
		{ "gold coin", count = 60 },
		{ "gold coin", count = 40 },
		{ "meat", chance = 33.333, count = 4 },
		{ 2992, chance = 10, count = 22 }, -- snowball
		{ "ham", chance = 10, count = 5 },
		{ "bunnyslippers", chance = 1.333 },
		{ 3012, chance = 0.855 }, -- wolf tooth chain
	},

	resists = { energy = -8, fire = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, effect = "poff" },
	},

	armor = 28, defense = 33, mitigation = 1.78,
})
