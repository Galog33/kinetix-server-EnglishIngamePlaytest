monster("Vibrant Phantom", {
	health = 27000, experience = 19700, speed = 230,
	outfit = { look = 1298, head = 85, body = 85, legs = 88, feet = 91 },
	race = "undead",
	corpse = 33813,
	pushes_creatures = false,

	bestiary = {
		number = 1929, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Furious Crater.",
	},

	retarget = false,
	distance = 4,

	says = { "All this beautiful lightning.", "Feel the vibration!" },

	loot = {
		{ "crystal coin", chance = 66.67 },
		{ "ultimate health potion", chance = 35.7, count = 5 },
		{ "terra rod", chance = 13.98 },
		{ "gold ingot", chance = 10.2 },
		{ "violet gem", chance = 8.6 },
		{ "hailstorm rod", chance = 6.79 },
		{ 282, chance = 6.57 }, -- giant shimmering pearl
		{ "vibrant heart", chance = 6.45 },
		{ 281, chance = 6.45 }, -- giant shimmering pearl
		{ "blue crystal shard", chance = 4.3 },
		{ "green gem", chance = 3.97 },
		{ "vibrant robe", chance = 3.23 },
		{ "springsprout rod", chance = 3.23 },
		{ "blue gem", chance = 3.23 },
		{ "violet crystal shard", chance = 2.47 },
		{ "underworld rod", chance = 2.15 },
		{ 23529, chance = 1.08 }, -- ring of blue plasma
		{ "stone skin amulet", chance = 0.359 },
		{ "bag you desire", chance = 0.0038 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, energy = 20, earth = -10, holy = 10, death = -10 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ "extended energy chain", damage = { 500, 600 }, chance = 15, range = 7 },
		{ element = "energy", damage = { 800, 1200 }, every = 3, chance = 20, range = 7, radius = 4, effect = "energy area" },
		{ element = "energy", damage = { 1000, 1200 }, every = 3, chance = 20, range = 7, radius = 4, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "holy", damage = { 1050, 1300 }, chance = 25, range = 7, effect = "holy", missile = "small holy" },
		{ "extended holy chain", damage = { 1030, 1250 }, chance = 15, range = 7 },
	},

	armor = 100, defense = 100, mitigation = 3.92,
})
