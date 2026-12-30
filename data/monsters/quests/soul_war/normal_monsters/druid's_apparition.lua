monster("Druid's Apparition", {
	health = 25000, experience = 21130, speed = 235,
	outfit = { look = 148, head = 114, body = 48, legs = 114, feet = 95 },
	corpse = 6081,
	pushes_creatures = false,

	bestiary = {
		number = 1946, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,

	says = { "Healing is what I do best.", "I'll take your place when you are gone." },

	loot = {
		{ "crystal coin", chance = 80.7 },
		{ "terra rod", chance = 17.54 },
		{ "great mana potion", chance = 17.11, count = 3 },
		{ "green gem", chance = 9.53 },
		{ "blue gem", chance = 9.25 },
		{ "stone skin amulet", chance = 4.82 },
		{ "glacier amulet", chance = 3.51 },
		{ "sacred tree amulet", chance = 3.07 },
		{ "springsprout rod", chance = 2.19 },
		{ "underworld rod", chance = 2.19 },
		{ 23544, chance = 1.82 }, -- collar of red plasma
		{ "platinum amulet", chance = 1.75 },
		{ "glacier robe", chance = 0.88 },
		{ "bag you desire", chance = 0.0069 }, -- ASSUMED(15.40): the chance
		{ "magma amulet", chance = 0.0069 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -20, fire = -20, ice = 30, holy = 40, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 850 } },
		{ element = "ice", damage = { 1080, 1300 }, every = 3, chance = 31, range = 7, radius = 4, effect = "big clouds", missile = "ice", aim = "target" },
		{ "ice chain", damage = { 1100, 1300 }, every = 9.5, chance = 37, range = 7 },
		{ element = "holy", damage = { 1100, 1250 }, every = 4, chance = 55, range = 7, effect = "holy", missile = "holy" },
		{ element = "holy", damage = { 1250, 1400 }, every = 3, chance = 23, radius = 4, effect = "holy area" },
	},

	armor = 100, defense = 100, mitigation = 4.39,
	defenses = {
		{ heals = { 1000, 1100 }, chance = 25, effect = "blue magic" },
	},
})
