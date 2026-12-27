monster("Distorted Phantom", {
	health = 26000, experience = 18870, speed = 240,
	outfit = { look = 1298, head = 113, body = 94, legs = 132, feet = 76 },
	race = "undead",
	corpse = 34133,
	pushes_creatures = false,

	bestiary = {
		number = 1962, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,
	distance = 4,
	events = { "FourthTaintBossesPrepareDeath" },

	says = { "I'm not here. I am there.", "The night is coming for you.", "Too late... No turning back now." },

	loot = {
		{ "crystal coin", chance = 74.92 },
		{ "great spirit potion", chance = 27.01, count = 5 },
		{ "distorted heart", chance = 6.75 },
		{ 23529, chance = 4.82 }, -- ring of blue plasma
		{ "underworld rod", chance = 4.82 },
		{ "distorted robe", chance = 4.5 },
		{ "violet gem", chance = 4.18 },
		{ "springsprout rod", chance = 3.86 },
		{ 23533, chance = 3.54 }, -- ring of red plasma
		{ "gold ingot", chance = 2.89 },
		{ "spellbook of warding", chance = 2.89 },
		{ 23531, chance = 1.93 }, -- ring of green plasma
		{ "glacial rod", chance = 1.29 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { physical = -10, earth = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 750 } },
		{ element = "holy", damage = { 1000, 1250 }, every = 4, chance = 33, radius = 4, effect = "explosion hit" },
		{ element = "ice", damage = { 1050, 1300 }, every = 5, chance = 44, range = 7, radius = 4, effect = "ice tornado", missile = "ice", aim = "target" },
		{ "ice chain", damage = { 1100, 1300 }, every = 10, chance = 59, range = 7 },
		{ element = "holy", damage = { 1050, 1250 }, every = 3, chance = 18, range = 7, effect = "holy", missile = "small holy" },
		{ element = "holy", damage = { 900, 1100 }, every = 4, chance = 25, range = 7, radius = 4, effect = "holy", missile = "small holy", aim = "target" },
		{ "extended holy chain", damage = { 400, 700 }, every = 10, chance = 59, range = 7 },
	},

	armor = 100, defense = 100, mitigation = 2.45,
})
