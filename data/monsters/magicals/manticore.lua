monster("Manticore", {
	health = 6700, experience = 4750, speed = 150,
	outfit = { look = 1189, head = 116, body = 97, legs = 113, feet = 20, addons = 1 },
	corpse = 31390,

	bestiary = {
		number = 1816, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh.",
	},

	prefers = { nearest = 100 },
	distance = 4,

	says = { "I'm spotting my next meal" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "manticore tail", chance = 10.25 },
		{ "manticore ear", chance = 7.39 },
		{ "small emerald", chance = 5.88 },
		{ "green crystal fragment", chance = 5.71 },
		{ "flaming arrow", chance = 4.87, count = 9 },
		{ "rainbow quartz", chance = 3.7, count = 3 },
		{ "magma coat", chance = 3.19 },
		{ "violet gem", chance = 3.03 },
		{ "magma boots", chance = 2.86 },
		{ "prismatic quartz", chance = 2.78, count = 3 },
		{ "magma monocle", chance = 2.02 },
		{ "wand of dragonbreath", chance = 1.68 },
		{ "wand of draconia", chance = 1.18 },
		{ "royal star", chance = 1.01, count = 3 },
		{ "wand of everblazing", chance = 1.01 },
		{ "magma legs", chance = 0.934 },
	},

	resists = { fire = 20, ice = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "fire", damage = { 300, 450 }, chance = 13, length = 8, spread = 3, effect = "burning" },
		{ element = "earth", damage = { 300, 400 }, every = 4, chance = 15, radius = 3, effect = "green rings", missile = "envenomed arrow", aim = "target" },
		{ element = "fire", damage = { 450, 550 }, chance = 22, range = 4, missile = "burst arrow" },
	},

	armor = 78, defense = 78, mitigation = 3.45,
})
