monster("Weretiger", {
	health = 5000, experience = 3920, speed = 125,
	outfit = { look = 1646, head = 97, body = 114, legs = 113, feet = 94, addons = 1 },
	corpse = 43669,

	bestiary = {
		number = 2386, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 13 },
		{ "weretiger tooth", chance = 10.8 },
		{ "furry club", chance = 6.23 },
		{ "meat", chance = 5.5, count = 4 },
		{ "violet crystal shard", chance = 3.37 },
		{ "moonlight crystals", chance = 2.55 },
		{ 3041, chance = 1.2 }, -- blue gem
		{ "knight armor", chance = 3 },
		{ "angelic axe", chance = 1.43 },
		{ "gemmed figurine", chance = 1.77 },
		{ 817, chance = 1.77 }, -- magma amulet
		{ "silver moon coin", chance = 0.51 },
		{ 43915, chance = 0.61 }, -- weretiger trophy
	},

	resists = { physical = -5, energy = 25, earth = -15, fire = -25, ice = 30, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 625 } },
		{ "energy chain", damage = { 175, 375 }, every = 3.3, chance = 20, range = 3 },
		{ element = "energy", damage = { 200, 375 }, every = 3.3, chance = 20, length = 5, spread = 2, effect = "blue spark" },
		{ element = "physical", damage = { 175, 325 }, every = 2.7, chance = 37, range = 1, radius = 1, effect = "big scratch", aim = "target" },
	},

	armor = 76, defense = 30, mitigation = 2.16,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
