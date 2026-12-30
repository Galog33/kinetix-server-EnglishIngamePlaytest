monster("Turbulent Elemental", {
	health = 28000, experience = 17230, speed = 180,
	outfit = { look = 1314 },
	corpse = 33905,
	pushes_creatures = false,

	bestiary = {
		number = 1940, class = "elemental", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Ebb and Flow.",
	},

	retarget = false,

	loot = {
		{ "crystal coin", chance = 35.7 },
		{ "gold ingot", chance = 15.1 },
		{ "ultimate health potion", chance = 14.1, count = 4 },
		{ "springsprout rod", chance = 4.868 },
		{ "northwind rod", chance = 3.785 },
		{ "violet gem", chance = 3.511 },
		{ "glacier amulet", chance = 3.238 },
		{ "blue gem", chance = 2.98 },
		{ "sacred tree amulet", chance = 2.65 },
		{ "glacier robe", chance = 2.166 },
		{ "wood cape", chance = 1.083 },
		{ "rubber cap", chance = 0.809 },
		{ "might ring", chance = 0.661 },
		{ "stone skin amulet", chance = 0.536 },
		{ "fur armor", chance = 0.525 },
		{ "crystalline armor", chance = 0.441 },
		{ "bag you desire", chance = 0.0047 }, -- ASSUMED(15.40): the chance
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

	armor = 105, defense = 105, mitigation = 4.34,
})
