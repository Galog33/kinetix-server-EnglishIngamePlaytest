monster("Irgix The Flimsy", {
	description = "Irgix The Flimsy",
	health = 24000, experience = 18000, speed = 142,
	outfit = { look = 1268, feet = 94 },
	race = "undead",
	corpse = 32610,
	illusionable = true, reward_boss = true,

	boss = { number = 1890, rank = "archfoe" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "skull coin", chance = 66.67 },
		{ "white gem", chance = 33.333 },
		{ "terra rod", chance = 16.67 },
		{ "yellow gem", chance = 16.67 },
		{ 3039, chance = 16.67 }, -- red gem
		{ "platinum coin", chance = 10, count = 8 },
		{ "hailstorm rod", chance = 3.5 },
		{ "silver hand mirror", chance = 1, count = 2 },
		{ "necklace of the deep", chance = 1 },
		{ "wand of starstorm", chance = 1 },
		{ "wand of cosmic energy", chance = 1 },
		{ "death toll", chance = 1 },
		{ "springsprout rod", chance = 0.901 },
		{ "glacial rod", chance = 0.901 },
		{ "diamond", chance = 0.4 },
		{ "pair of nightmare boots", chance = 0.23 },
	},

	resists = { physical = 50, energy = 100, earth = 80, fire = 50, ice = 50, holy = 50, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 300, 500 }, every = 1.5, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 300, 650 }, every = 1.5, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 300, 650 }, every = 1.5, chance = 35, radius = 4, effect = "death area" },
		{ element = "energy", damage = { 300, 650 }, every = 1.5, chance = 20, radius = 4, effect = "energy area" },
	},

	armor = 82, defense = 40,
})
