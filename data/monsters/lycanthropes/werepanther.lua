monster("Werepanther", {
	health = 4200, experience = 3550, speed = 125,
	outfit = { look = 1648, head = 94, body = 95, legs = 86, feet = 81, addons = 1 },
	corpse = 43758,

	bestiary = {
		number = 2390, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns, Oskayaat",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	says = { "Grrr" },

	loot = {
		{ "gold coin", count = 80 },
		{ "platinum coin", count = 11 },
		{ "werepanther claw", chance = 13.82 },
		{ "golden sickle", chance = 6.72 },
		{ "meat", chance = 5.5, count = 2 },
		{ "small ruby", chance = 3.96, count = 3 },
		{ "moonlight crystals", chance = 3.73 },
		{ "magma monocle", chance = 1.33 },
		{ 3039, chance = 1.24 }, -- red gem
		{ "ripper lance", chance = 0.85 },
		{ "fur armor", chance = 0.825 },
		{ "gemmed figurine", chance = 0.789 },
		{ 817, chance = 0.717 }, -- magma amulet
		{ 43917, chance = 0.179 }, -- werepanther trophy
	},

	resists = { energy = -10, earth = 10, fire = 20, ice = -15, holy = -25, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 75, 525 } },
		{ element = "fire", damage = { 265, 400 }, every = 3.7, chance = 40, radius = 3, effect = "fire attack" },
		{ element = "physical", damage = { 275, 375 }, every = 2.7, chance = 20, range = 4, radius = 3, effect = "groundshaker", aim = "target" },
		{ element = "physical", damage = { 200, 375 }, every = 2.3, chance = 15, radius = 2, effect = "yellow smoke" },
		{ element = "death", damage = { 175, 300 }, every = 3.3, chance = 15, range = 4, radius = 2, effect = "death area", aim = "target" },
	},

	armor = 72, defense = 30, mitigation = 3.26,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
