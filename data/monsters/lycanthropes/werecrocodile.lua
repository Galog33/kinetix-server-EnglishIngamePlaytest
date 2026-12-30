monster("Werecrocodile", {
	health = 5280, experience = 4140, speed = 115,
	outfit = { look = 1647, head = 95, body = 117, legs = 23, feet = 116, addons = 2 },
	corpse = 43754,

	bestiary = {
		number = 2388, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	says = { "HISS!", "Harrumph!", "Snort!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 13 },
		{ "werecrocodile tongue", chance = 10.8 },
		{ "serpent sword", chance = 5.91 },
		{ "meat", chance = 5.5, count = 4 },
		{ 3039, chance = 5.12 }, -- red gem
		{ "moonlight crystals", chance = 4.97 },
		{ "crocodile boots", chance = 4.88 },
		{ "green crystal shard", chance = 2.8 },
		{ "glorious axe", chance = 2.19 },
		{ "golden sun coin", chance = 0.788 },
		{ "bonebreaker", chance = 0.5 },
		{ 43916, chance = 0.2 }, -- werecrocodile trophy
	},

	resists = { physical = 10, energy = -5, earth = 5, fire = 25, ice = -25, holy = -15, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 575 } },
		{ element = "physical", damage = { 175, 325 }, every = 2.7, chance = 37, range = 1, radius = 1, effect = "big scratch", aim = "target" },
		{ element = "death", damage = { 200, 375 }, every = 3.3, chance = 20, length = 6, spread = 3, effect = "black smoke" },
		{ element = "death", damage = { 250, 400 }, every = 3.7, chance = 25, range = 4, radius = 2, effect = "death area", aim = "target" },
	},

	armor = 82, defense = 30, mitigation = 3.64,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
