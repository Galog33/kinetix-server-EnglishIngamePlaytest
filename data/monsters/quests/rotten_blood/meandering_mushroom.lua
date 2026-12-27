monster("Meandering Mushroom", {
	health = 29100, experience = 21980, speed = 205,
	outfit = { look = 1621 },
	race = "undead",
	corpse = 43559,
	pushes_creatures = false,

	bestiary = {
		number = 2376, class = "slime", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Putrefactory.",
	},

	retarget = false,
	steady = 85,
	avoids = { "fire", "energy" },

	loot = {
		{ "crystal coin", chance = 10.932 },
		{ "lichen gobbler", chance = 8.483 },
		{ "white mushroom", chance = 12.088, count = 3 },
		{ "rotten roots", chance = 9.106 },
		{ "wand of decay", chance = 13.641 },
		{ 3039, chance = 9.678 }, -- red gem
		{ "worm sponge", chance = 9.948 },
		{ "dark mushroom", chance = 11.451, count = 3 },
		{ "yellow gem", chance = 12.574 },
		{ "brown mushroom", chance = 5.972, count = 3 },
		{ "terra amulet", chance = 12.203 },
	},

	resists = { energy = 25, earth = -20, fire = -10, ice = 40, holy = -15, death = 50 },

	attacks = {
		{ "melee", damage = { 0, 1150 } },
		{ element = "death", damage = { 1800, 1900 }, every = 2.5, chance = 15, radius = 5, effect = "death area", aim = "target" },
		{ element = "death", damage = 1700, every = 2.5, chance = 15, radius = 5, effect = "insects", aim = "target" },
		{ element = "ice", damage = { 1100, 1300 }, every = 2.5, chance = 20, length = 8, spread = 5, effect = "black smoke" },
		{ "largeblackring", damage = { 900, 1500 }, chance = 10 },
	},

	armor = 115, defense = 115, mitigation = 3.19,
})
