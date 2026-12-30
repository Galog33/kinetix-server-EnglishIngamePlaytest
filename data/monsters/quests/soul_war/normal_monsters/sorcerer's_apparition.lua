monster("Sorcerer's Apparition", {
	health = 25000, experience = 21130, speed = 235,
	outfit = { look = 138, head = 95, body = 114, legs = 52, feet = 76 },
	corpse = 6081,
	pushes_creatures = false,

	bestiary = {
		number = 1949, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,

	says = { "I'll take your place when you are gone." },

	loot = {
		{ "bag you desire", chance = 0.0086 }, -- ASSUMED(15.40): the chance
		{ 282, chance = 7.33 }, -- giant shimmering pearl
		{ "crystal coin", chance = 79.04 },
		{ "great mana potion", chance = 62.45, count = 3 },
		-- {name = "giant shimmering pearl", chance = 10040}, -- unknown item: giant shimmering pearl
		{ "blue gem", chance = 5.24 },
		{ 23533, chance = 4.37 }, -- ring of red plasma
		{ "wand of voodoo", chance = 4.37 },
		{ 23531, chance = 3.49 }, -- ring of green plasma
		{ 23529, chance = 0.916 }, -- ring of blue plasma
		{ "violet gem", chance = 2.62 },
		{ "glacier amulet", chance = 2.62 },
		{ "wand of everblazing", chance = 2.18 },
		{ "wand of defiance", chance = 1.75 },
		{ "wand of starstorm", chance = 1.31 },
		{ "stone skin amulet", chance = 1.31 },
		{ "alloy legs", chance = 0.44 },
	},

	resists = { physical = -20, fire = -20, ice = 30, holy = 40, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "ice", damage = { 1080, 1300 }, every = 4, chance = 26, range = 7, radius = 4, effect = "big clouds", missile = "ice", aim = "target" },
		{ element = "ice", damage = { 1100, 1300 }, every = 3, chance = 20, radius = 3, effect = "big clouds" },
		{ element = "ice", damage = { 1100, 1300 }, every = 5, chance = 34, range = 7, effect = "big clouds", missile = "ice" },
		{ "ice chain", damage = { 1100, 1300 }, every = 9.5, chance = 52, range = 7 },
		{ element = "holy", damage = { 1100, 1250 }, every = 3, chance = 14, range = 7, effect = "holy", missile = "holy" },
		{ element = "holy", damage = { 1250, 1400 }, every = 4, chance = 19, radius = 4, effect = "holy area" },
	},

	armor = 100, defense = 100, mitigation = 4.39,
})
