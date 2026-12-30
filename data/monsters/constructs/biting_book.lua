monster("Biting Book", {
	health = 6500, experience = 9350, speed = 240,
	outfit = { look = 1066 },
	race = "ink",
	corpse = 28609,

	bestiary = {
		number = 1656, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library earth, energy, fire and ice sections. Also two incarcerated in the Issavi prison, reachable from the city Library.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Beware of the book!", "*ar rooff ar rooff ar rooff*" },

	loot = {
		{ "platinum coin", chance = 75.1, count = 55 },
		{ "book page", chance = 61.7, count = 6 },
		{ "glowing rune", chance = 40.6, count = 9 },
		{ "silken bookmark", chance = 28.3 },
		{ 3116, chance = 7.9, count = 2 }, -- big bone
		{ "meat", chance = 3.55, count = 5 },
		{ "ruby necklace", chance = 1.67 },
	},

	resists = { physical = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1055 } },
		{ element = "physical", damage = { 0, 1210 }, every = 1, chance = 12, radius = 5, effect = "smoke" },
		{ element = "physical", damage = { 0, 1210 }, every = 1, chance = 14, radius = 3, effect = "bats" },
	},

	armor = 76, defense = 40, mitigation = 2.99,
})
