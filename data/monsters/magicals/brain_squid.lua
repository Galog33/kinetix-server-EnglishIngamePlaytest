monster("Brain Squid", {
	health = 18000, experience = 17672, speed = 215,
	outfit = { look = 1059, head = 17, body = 41, legs = 77, feet = 57 },
	race = "undead",
	corpse = 28582,

	bestiary = {
		number = 1653, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (energy section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "tzzzz tzzzzz tzzzzz", "tzuuuumme tzuuummmmee" },

	loot = {
		{ "platinum coin", count = 12 },
		{ "violet crystal shard", chance = 33.8, count = 4 },
		{ "glowing rune", chance = 23, count = 4 },
		{ "energy ball", chance = 19.6 },
		{ "instable proto matter", chance = 18.3 },
		{ "energy drink", chance = 15.1 },
		{ "energy bar", chance = 14.8 },
		{ "frozen lightning", chance = 12.1 },
		{ "ultimate mana potion", chance = 12 },
		{ 28568, chance = 11.3 }, -- inkwell
		{ "odd organ", chance = 7.59 },
		{ "blue crystal splinter", chance = 6.99 },
		{ "small ruby", chance = 5.93, count = 6 },
		{ "lightning headband", chance = 5.09, count = 2 },
		{ "violet gem", chance = 4.76 },
		{ "cyan crystal fragment", chance = 4.07 },
		{ 23533, chance = 3.16 }, -- ring of red plasma
		{ 23531, chance = 2.32 }, -- ring of green plasma
		{ 23529, chance = 2.11 }, -- ring of blue plasma
		{ "might ring", chance = 1.97 },
		{ "lightning pendant", chance = 1.76 },
		{ 23544, chance = 1.71 }, -- collar of red plasma
		{ 23542, chance = 1.48 }, -- collar of blue plasma
		{ "piece of dead brain", chance = 1.2, count = 4 },
		{ "slime heart", chance = 1.2 },
		{ "wand of defiance", chance = 0.8 },
		{ 23543, chance = 0.56 }, -- collar of green plasma
		{ "spellweaver's robe", chance = 0.433 },
	},

	resists = { energy = 100, holy = 100, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "energy", damage = { 200, 470 }, chance = 15, range = 7, missile = "energy" },
		{ element = "energy", damage = { 200, 505 }, chance = 13, radius = 3, effect = "energy area" },
	},

	armor = 78, defense = 40, mitigation = 3.45,
})
