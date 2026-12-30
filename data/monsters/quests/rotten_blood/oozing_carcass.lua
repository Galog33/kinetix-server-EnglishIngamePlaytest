monster("Oozing Carcass", {
	health = 27500, experience = 20980, speed = 215,
	outfit = { look = 1626 },
	race = "undead",
	corpse = 43579,
	light = { level = 4, color = 143 },
	pushes_creatures = false,

	bestiary = {
		number = 2377, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Putrefactory.",
	},

	retarget = false,

	says = { "AHCH...AAH!!" },

	loot = {
		{ "crystal coin", chance = 42.2 },
		{ "rotten roots", chance = 12.214 },
		{ "small emerald", chance = 11.959 },
		{ "lichen gobbler", chance = 11.503 },
		{ 3039, chance = 9.121 }, -- red gem
		{ "yellow gem", chance = 8.03 },
		{ "bone shield", chance = 6.279 },
		{ "skull staff", chance = 3.29 },
		{ "ultimate health potion", chance = 1.81, count = 2 },
		{ "decayed finger bone", chance = 1.73 },
		{ "spellbook of warding", chance = 1.2 },
		{ "bloody edge", chance = 0.165 },
		{ "stone skin amulet", chance = 0.066 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 25, earth = -20, fire = -10, ice = 35, holy = -25, death = 40 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "death", damage = { 1500, 1600 }, chance = 15, radius = 5, effect = "black smoke" },
		{ element = "ice", damage = { 1400, 1500 }, chance = 20, radius = 5, effect = "ice area" },
		{ element = "ice", damage = { 1400, 1550 }, chance = 25, length = 8, spread = 5, effect = "ice area" },
		{ "largedeathring", damage = { 850, 1400 }, chance = 20 },
		{ "energy chain", damage = { 1050, 1400 }, every = 3, chance = 20 },
	},

	armor = 102, defense = 102, mitigation = 4.97,
})
