monster("Werepanther", {
	health = 4200, experience = 3550, speed = 125,
	outfit = { look = 1648, head = 114, body = 114, legs = 67, feet = 122, addons = 1 },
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
		{ "werepanther claw", chance = 13.82, count = 2 },
		{ "golden sickle", chance = 6.72 },
		{ "meat", chance = 5.5, count = 2 },
		{ "small ruby", chance = 8.47, count = 3 },
		{ "moonlight crystals", chance = 2.55 },
		{ 3039, chance = 1.24 }, -- red gem
		{ "magma monocle", chance = 3.08 },
		{ "ripper lance", chance = 0.85 },
		{ "gemmed figurine", chance = 1.77 },
		{ 817, chance = 2.77 }, -- magma amulet
		{ "fur armor", chance = 2.62 },
		{ 43917, chance = 0.65 }, -- werepanther trophy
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

	armor = 72, defense = 30, mitigation = 2.05,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
