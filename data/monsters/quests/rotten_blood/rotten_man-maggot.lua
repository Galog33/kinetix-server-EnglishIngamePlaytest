monster("Rotten Man-Maggot", {
	health = 31100, experience = 22625, speed = 195,
	outfit = { look = 1655 },
	race = "undead",
	corpse = 43820,

	bestiary = {
		number = 2393, class = "vermin", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Putrefactory.",
	},

	retarget = { every = 5, chance = 10 },

	says = { "SQUAAASH!" },

	loot = {
		{ "crystal coin", chance = 44.7 },
		{ 6299, chance = 11.71 }, -- death ring
		{ "rotten roots", chance = 10.806 },
		{ "yellow gem", chance = 8.895 },
		{ "lichen gobbler", chance = 7.804 },
		{ "small amethyst", chance = 6.849, count = 2 },
		{ 3039, chance = 4.794 }, -- red gem
		{ "blooded worm", chance = 4.739 },
		{ "wood cape", chance = 3.63 },
	},

	resists = { energy = 55, earth = -15, fire = -10, ice = 40, holy = -15, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "death", damage = { 1100, 1400 }, chance = 15, radius = 5, effect = "death area", aim = "target" },
		{ element = "ice", damage = { 1300, 1800 }, chance = 15, radius = 5, effect = "ghostly bite", aim = "target" },
		{ element = "ice", damage = { 1200, 1700 }, chance = 10, length = 8, spread = 5, effect = "ice area" },
		{ "largeicering", damage = { 800, 1200 }, chance = 15 },
	},

	armor = 110, defense = 110, mitigation = 4.39,
})
