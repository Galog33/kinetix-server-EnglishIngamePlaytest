monster("Cunning Werepanther", {
	health = 4300, experience = 3620, speed = 125,
	outfit = { look = 1648, head = 18, body = 124, legs = 74, feet = 81, addons = 1 },
	corpse = 43959,

	bestiary = {
		number = 2403, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns, Oskayaat",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	says = { "Grrr" },

	loot = {
		{ "gold coin", count = 80 },
		{ "platinum coin", count = 11 },
		{ "werepanther claw", chance = 7.98 },
		{ "meat", chance = 5.5, count = 2 },
		{ "small topaz", chance = 5.23, count = 4 },
		{ "golden sickle", chance = 5.12 },
		{ 3037, chance = 3.08 }, -- yellow gem
		{ "moonlight crystals", chance = 2.55 },
		{ 816, chance = 1.13 }, -- lightning pendant
		{ "lightning headband", chance = 0.99 },
		{ "ripper lance", chance = 0.85 },
		{ "fur armor", chance = 0.809 },
		{ "gemmed figurine", chance = 0.596 },
		{ 43917, chance = 0.255 }, -- werepanther trophy
	},

	resists = { energy = 20, earth = -25, fire = -15, ice = 20, holy = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 75, 540 } },
		{ element = "energy", damage = { 175, 350 }, every = 3.3, chance = 20, range = 4, radius = 2, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 250, 425 }, every = 2.3, chance = 15, radius = 3, effect = "energy area" },
		{ element = "physical", damage = { 225, 350 }, every = 2.7, chance = 20, range = 4, radius = 2, effect = "yellow smoke", missile = "large rock", aim = "target" },
		{ element = "physical", damage = { 200, 375 }, every = 3.7, chance = 35, radius = 3, effect = "stone storm" },
	},

	armor = 72, defense = 30, mitigation = 3.26,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
