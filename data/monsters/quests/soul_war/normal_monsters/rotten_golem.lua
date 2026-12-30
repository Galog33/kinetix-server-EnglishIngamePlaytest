monster("Rotten Golem", {
	health = 28000, experience = 17324, speed = 200,
	outfit = { look = 1312 },
	race = "venom",
	corpse = 33897,
	pushes_creatures = false,

	bestiary = {
		number = 1939, class = "construct", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Rotten Wasteland.",
	},

	retarget = false,

	says = { "Groooooaargh" },

	loot = {
		{ "crystal coin", chance = 80.5 },
		{ "great spirit potion", chance = 41.2, count = 5 },
		{ "titan axe", chance = 4.03 },
		{ "sacred tree amulet", chance = 3.59 },
		{ "giant sword", chance = 3.22 },
		{ "terra amulet", chance = 3.17 },
		{ "underworld rod", chance = 3.03 },
		{ 281, chance = 2.69 }, -- giant shimmering pearl
		{ "mercenary sword", chance = 1.9 },
		{ "war axe", chance = 1.56 },
		{ "fur armor", chance = 0.99 },
		{ "wood cape", chance = 0.92 },
		{ "stone skin amulet", chance = 0.74 },
		{ "terra mantle", chance = 0.51 },
		{ "rubber cap", chance = 0.43 },
		{ "bag you desire", chance = 0.0025 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 20, energy = -15, earth = 40, fire = -25, holy = 50, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 } },
		{ element = "holy", damage = { 1200, 1450 }, chance = 15, range = 7, effect = "holy area", missile = "small holy" },
		{ element = "earth", damage = { 900, 1400 }, chance = 20, radius = 5, effect = "big plants" },
		{ element = "earth", damage = { 1100, 1300 }, chance = 20, radius = 7, effect = "big plants" },
		{ "poison chain", damage = { 1050, 1200 }, chance = 20 },
		{ "root", chance = 1 },
	},

	armor = 108, defense = 108, mitigation = 4.87,
})
