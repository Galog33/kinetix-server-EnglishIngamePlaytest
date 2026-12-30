monster("Yielothax", {
	health = 1500, experience = 1250, speed = 150,
	outfit = { look = 408 },
	race = "venom",
	corpse = 12595,

	bestiary = {
		number = 717, class = "extra dimensional", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "In another dimension, through a portal in the Raging Mage tower, southern Zao.",
	},

	steady = 75,
	avoids = { "energy" },

	shouts = { "IIEEH!! Iiih iih ih iiih!!!", "Bsssssssm Bssssssm Bsssssssssssm!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 27 },
		{ "strong health potion", chance = 20 },
		{ "strong mana potion", chance = 20 },
		{ "brown mushroom", chance = 9.09, count = 3 },
		{ "small diamond", chance = 4.761, count = 5 },
		{ "might ring", chance = 1.5 },
		{ "talon", chance = 0.917 },
		{ "lightning pendant", chance = 0.862 },
		{ "shockwave amulet", chance = 0.571 },
		{ "epee", chance = 0.564 },
		{ "wand of cosmic energy", chance = 0.523 },
		{ "mastermind potion", chance = 0.49 },
		{ "lightning legs", chance = 0.48 },
		{ "yielocks", chance = 0.32 },
		{ "yielowax", chance = 0.3 },
		{ "broken ring of ending", chance = 0.261 },
	},

	resists = { physical = -10, energy = -5, earth = 100, fire = 25, ice = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 203 }, every = 1 },
		{ element = "life drain", damage = { 100, 130 }, chance = 10, length = 4, effect = "energy area" },
		{ element = "earth", damage = { 150, 250 }, chance = 15, radius = 3, effect = "poison hit" },
		{ element = "earth", damage = { 70, 120 }, chance = 15, radius = 3, effect = "poison hit", aim = "target" },
		{ element = "mana drain", damage = { 50, 150 }, chance = 10, length = 4, effect = "red magic" },
	},

	armor = 32, defense = 30, mitigation = 1.56,
	defenses = {
		{ heals = { 100, 150 }, chance = 15, effect = "poison hit" },
	},
})
