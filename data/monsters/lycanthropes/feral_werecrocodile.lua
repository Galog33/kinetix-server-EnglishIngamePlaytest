monster("Feral Werecrocodile", {
	health = 6400, experience = 5430, speed = 110,
	outfit = { look = 1647, head = 116, body = 95, legs = 19, feet = 21, addons = 2 },
	corpse = 43767,

	bestiary = {
		number = 2389, class = "lycanthrope", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Murky Caverns",
	},

	retarget = { every = 5, chance = 20 },
	steady = 80,

	says = { "BRIZZLE!", "Snort!", "Harrumph!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 21 },
		{ "werecrocodile tongue", chance = 10.8 },
		{ "ham", chance = 5.5, count = 2 },
		{ "war hammer", chance = 5 },
		{ "moonlight crystals", chance = 3 },
		{ "terra mantle", chance = 2.19 },
		{ "golden sun coin", chance = 1.82 },
		{ 50150, chance = 1.39 }, -- ring of orange plasma
		{ "violet gem", chance = 1.37 },
		{ "ornate crossbow", chance = 0.68 },
		{ "sun brooch", chance = 0.68 },
		{ "swamplair armor", chance = 0.23 },
	},

	resists = { physical = 25, energy = -5, earth = 20, fire = 35, ice = -15, holy = -20, death = 60 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 485 } },
		{ element = "death", damage = { 300, 450 }, every = 3.4, chance = 33, length = 7, spread = 3, effect = "death area" },
		{ element = "death", damage = { 300, 450 }, every = 2.7, chance = 20, range = 4, radius = 3, effect = "death area", missile = "death", aim = "target" },
		{ element = "life drain", damage = { 175, 350 }, every = 3.3, chance = 30, range = 1, radius = 1, effect = "red magic", aim = "target" },
		{ "werecrocodile fire ring", damage = { 275, 350 }, every = 4.1, chance = 25 },
	},

	armor = 85, defense = 30, mitigation = 3.78,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
