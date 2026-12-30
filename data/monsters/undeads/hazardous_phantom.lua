monster("Hazardous Phantom", {
	health = 70000, experience = 66000, speed = 100,
	outfit = { look = 1298, head = 114, body = 80, legs = 94, feet = 78 },
	race = "undead",
	corpse = 34125,
	pushes_creatures = false,

	retarget = false,
	distance = 4,

	loot = {
		{ "crystal coin", count = 4 },
		{ "ultimate health potion", chance = 68.3, count = 5 },
		{ "crystal coin", chance = 28.275 },
		{ "gold ingot", chance = 26.927 },
		{ "hailstorm rod", chance = 11.674 },
		{ "green gem", chance = 8.083 },
		{ "violet gem", chance = 6.281 },
		{ "gemmed figurine", chance = 5.381 },
		{ "hazardous robe", chance = 5.381 },
		{ "hazardous heart", chance = 4.492 },
		{ "blue gem", chance = 3.591 },
		{ "northwind rod", chance = 2.69 },
		{ "glacier robe", chance = 2.69 },
		{ 23544, chance = 1.95 }, -- collar of red plasma
		{ 282, chance = 1.79 }, -- giant shimmering pearl
		{ "wand of everblazing", chance = 0.901 },
		{ 23542, chance = 0.901 }, -- collar of blue plasma
		{ "glacial rod", chance = 0.85 },
		{ "bag you desire", chance = 0.042 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 } },
		{ element = "earth", damage = { 1050, 1400 }, every = 3, chance = 20, range = 7, radius = 3, effect = "green rings", missile = "poison arrow", aim = "target" },
		{ element = "earth", damage = { 900, 1250 }, chance = 10, length = 6, spread = 4, effect = "green rings" },
		{ element = "ice", damage = { 1050, 1100 }, every = 3, chance = 20, radius = 3, effect = "ice tornado" },
		{ element = "ice", damage = { 1050, 1300 }, every = 3, chance = 20, range = 7, radius = 4, effect = "ice attack", aim = "target" },
		{ "ice chain", damage = { 1300, 1500 }, chance = 15, range = 7 },
		{ frightens = 6, chance = 2 },
	},

	armor = 100, defense = 100, mitigation = 4.15,
})
