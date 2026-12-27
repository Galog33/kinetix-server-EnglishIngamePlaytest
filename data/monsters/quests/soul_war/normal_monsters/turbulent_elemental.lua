monster("Turbulent Elemental", {
	health = 28000, experience = 19360, speed = 180,
	outfit = { look = 1314 },
	corpse = 33905,
	pushes_creatures = false,

	bestiary = {
		number = 1940, class = "elemental", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Ebb and Flow.",
	},

	retarget = false,
	events = { "FourthTaintBossesPrepareDeath" },

	loot = {
		{ "crystal coin", chance = 85.363 },
		{ "gold ingot", chance = 25.388 },
		{ "ultimate health potion", chance = 19.722, count = 4 },
		{ "sacred tree amulet", chance = 7.022 },
		{ "blue gem", chance = 5.677 },
		{ "springsprout rod", chance = 4.868 },
		{ "northwind rod", chance = 3.785 },
		{ "violet gem", chance = 3.511 },
		{ "glacier amulet", chance = 3.238 },
		{ "glacier robe", chance = 2.166 },
		{ "fur armor", chance = 1.619 },
		{ "wood cape", chance = 1.083 },
		{ "crystalline armor", chance = 0.809 },
		{ "rubber cap", chance = 0.809 },
		{ "stone skin amulet", chance = 0.536 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { physical = 10, energy = -10, earth = 40, fire = -20, ice = 30 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "ice", damage = { 900, 1350 }, chance = 15, range = 7, effect = "ice attack", missile = "snowball" },
		{ element = "physical", damage = { 700, 1000 }, every = 3, chance = 15, range = 7, effect = "blood", missile = "hunting spear" },
		{ element = "ice", damage = { 950, 1260 }, every = 4, chance = 24, radius = 4, effect = "ice tornado" },
		{ element = "ice", damage = { 950, 1260 }, chance = 17, radius = 4, effect = "ice attack" },
		{ element = "earth", damage = { 950, 1100 }, chance = 10, length = 5, effect = "green rings" },
		{ frightens = 6, chance = 1 },
	},

	armor = 105, defense = 105, mitigation = 2.72,
})
