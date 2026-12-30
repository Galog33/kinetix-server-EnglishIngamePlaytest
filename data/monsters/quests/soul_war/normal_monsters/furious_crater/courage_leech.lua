monster("Courage Leech", {
	health = 27000, experience = 18900, speed = 226,
	outfit = { look = 1315 },
	race = "undead",
	corpse = 33909,

	bestiary = {
		number = 1941, class = "extra dimensional", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Furious Crater",
	},

	says = { "Hiss.", "Zap! Zap!" },

	loot = {
		{ "crystal coin", chance = 70.91 },
		{ "ultimate health potion", chance = 15, count = 7 },
		{ "lightning legs", chance = 6.23 },
		{ "lightning pendant", chance = 3.64 },
		{ "lightning headband", chance = 2.73 },
		{ "gold ring", chance = 1.74 },
		{ "nightmare blade", chance = 1.19 },
		{ "hammer of wrath", chance = 1.04 },
		{ "jade hammer", chance = 0.91 },
		{ "dreaded cleaver", chance = 0.91 },
		{ "onyx flail", chance = 0.91 },
		{ "butcher's axe", chance = 0.91 },
		{ "stone skin amulet", chance = 0.91 },
		{ "twiceslicer", chance = 0.862 },
		{ "demonrage sword", chance = 0.6 },
		{ "bag you desire", chance = 0.0026 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 50, earth = -20, holy = 30, death = -25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "energy", damage = { 1100, 1400 }, chance = 17, radius = 4, effect = "energy area", missile = "ethereal spear", aim = "target" },
		{ element = "energy", damage = { 1100, 1400 }, every = 3, chance = 15, radius = 4, effect = "energy hit" },
		{ element = "energy", damage = { 900, 1100 }, every = 3, chance = 15, length = 7, effect = "energy hit" },
		{ element = "holy", damage = { 1100, 1300 }, chance = 20, range = 7, effect = "holy", missile = "small holy" },
		{ "energy chain", damage = { 900, 1000 }, chance = 20, range = 3 },
	},

	armor = 100, defense = 100, mitigation = 4.87,
})
