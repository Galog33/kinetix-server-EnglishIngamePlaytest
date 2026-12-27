monster("Brain Squid", {
	health = 18000, experience = 17672, speed = 215,
	outfit = { look = 1059, head = 17, body = 41, legs = 77, feet = 57 },
	race = "undead",
	corpse = 28582,

	bestiary = {
		number = 1653, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (energy section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "tzzzz tzzzzz tzzzzz", "tzuuuumme tzuuummmmee" },

	loot = {
		{ "violet crystal shard", chance = 0.9, count = 4 },
		{ "platinum coin", count = 12 },
		{ "glowing rune", chance = 0.9, count = 4 },
		{ "instable proto matter", chance = 1.2, count = 4 },
		{ "energy ball", chance = 1.2, count = 4 },
		{ "energy bar", chance = 1.2, count = 4 },
		{ "energy drink", chance = 1.2, count = 4 },
		{ "odd organ", chance = 1.2, count = 4 },
		{ "frozen lightning", chance = 1.2, count = 4 },
		{ 28568, chance = 1.2, count = 3 }, -- inkwell
		{ "small ruby", chance = 1.2, count = 4 },
		{ "violet gem", chance = 1.2, count = 4 },
		{ "blue crystal splinter", chance = 1.2, count = 4 },
		{ "cyan crystal fragment", chance = 1.2, count = 4 },
		{ "ultimate mana potion", chance = 1.2, count = 4 },
		{ "piece of dead brain", chance = 1.2, count = 4 },
		{ "wand of defiance", chance = 0.8 },
		{ "lightning headband", chance = 0.95 },
		{ "lightning pendant", chance = 0.85 },
		{ "might ring", chance = 1.3 },
		{ "slime heart", chance = 1.2, count = 4 },
		{ 23544, chance = 0.56 }, -- collar of red plasma
		{ 23542, chance = 0.56 }, -- collar of blue plasma
		{ 23543, chance = 0.56 }, -- collar of green plasma
		{ 23533, chance = 0.56 }, -- ring of red plasma
		{ 23529, chance = 0.56 }, -- ring of blue plasma
		{ 23531, chance = 0.56 }, -- ring of green plasma
	},

	resists = { energy = 100, holy = 100, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "energy", damage = { 200, 470 }, chance = 15, range = 7, missile = "energy" },
		{ element = "energy", damage = { 200, 505 }, chance = 13, radius = 3, effect = "energy area" },
	},

	armor = 78, defense = 40, mitigation = 2.16,
})
