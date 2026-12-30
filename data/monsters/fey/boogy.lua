monster("Boogy", {
	health = 1300, experience = 950, speed = 105,
	outfit = { look = 981 },
	corpse = 25819,
	pushes_creatures = false,

	bestiary = {
		number = 1439, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist (night time) and its underground (all day).",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Go to sleep!" },

	loot = {
		{ 3031, count = 200 }, -- gold coin
		{ 25693, chance = 15 }, -- shimmering beetles
		{ 236, chance = 15 }, -- strong health potion
		{ "fairy wings", chance = 15 },
		{ "leaf star", chance = 8.01, count = 7 },
		{ 3727, chance = 4.5 }, -- wood mushroom
		{ 16126, chance = 3.6, count = 2 }, -- red crystal fragment
		{ 3738, chance = 3.2 }, -- sling herb
		{ 814, chance = 3.2 }, -- terra amulet
		{ 24390, chance = 3, count = 3 }, -- ancient coin
		{ 24962, chance = 2.5, count = 2 }, -- prismatic quartz
		{ 677, chance = 2.07, count = 3 }, -- small enchanted emerald
		{ 7439, chance = 1.5 }, -- berserk potion
		{ 3306, chance = 0.9 }, -- golden sickle
		{ "wooden spellbook", chance = 0.582 },
		{ 9067, chance = 0.1 }, -- crystal of power
		{ 5014, chance = 0.1 }, -- mandrake
	},

	resists = { physical = 10, earth = 70, ice = 10, holy = 40, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		-- bleed
		{ over_time = { condition = "bleeding", total = { 100, 300 }, every = 3 }, every = 3, chance = 11, radius = 6, effect = "blood", missile = "whirling club", aim = "target" },
		{ element = "energy", damage = { 60, 115 }, chance = 15, range = 7, effect = "explosion", missile = "large rock" },
	},

	armor = 35, defense = 35, mitigation = 1.96,
	defenses = {
		{ hastens = { by = 0.45, lasts = 5 }, chance = 15, effect = "red magic" },
		{ heals = { 0, 110 }, chance = 10, effect = "blue magic" },
	},
})
