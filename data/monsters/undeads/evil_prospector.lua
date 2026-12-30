monster("Evil Prospector", {
	health = 8500, experience = 9800, speed = 220,
	outfit = { look = 1268, body = 14, feet = 34 },
	race = "undead",
	corpse = 32610,
	prey = false,

	bestiary = {
		number = 1885, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Barren Drift",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 3,

	says = { "WHAT HAVE WE HERE?!", "IS IT JUST ME OR DO I SEE SOMEONE NOT WORKING IN HERE?!", "DO I HAVE TO DO EVERYTHING MYSELF!!", "WHAT HAVE WE HERE?!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "spectral silver nugget", chance = 10.3 },
		{ "wand of starstorm", chance = 8.9 },
		{ "emerald bangle", chance = 3.95 },
		{ "lightning pendant", chance = 3.49 },
		{ "lightning headband", chance = 3.06 },
		{ "strange talisman", chance = 2.63 },
		{ "wand of defiance", chance = 2.63 },
		{ "stone skin amulet", chance = 0.811 },
	},

	resists = { physical = 65, energy = 30, fire = -5, ice = -5, holy = 35, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 500 } },
		{ element = "earth", damage = { 250, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 250, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 250, 550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
		{ element = "holy", damage = { 250, 400 }, every = 1.7, chance = 35, radius = 3, effect = "holy area" },
		{ element = "energy", damage = { 400, 450 }, every = 1.7, chance = 13, range = 4, radius = 4, effect = "energy area", aim = "target" },
	},

	armor = 100, defense = 40, mitigation = 4.49,
})
