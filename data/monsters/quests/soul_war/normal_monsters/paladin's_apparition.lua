monster("Paladin's Apparition", {
	health = 25000, experience = 21130, speed = 235,
	outfit = { look = 129, head = 57, body = 42, legs = 114, feet = 114 },
	corpse = 111,
	pushes_creatures = false,

	bestiary = {
		number = 1948, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,

	says = { "I could be your evil twin!", "I'll take your place when you are gone." },

	loot = {
		{ "crystal coin", chance = 81.31 },
		{ "warrior helmet", chance = 6.85 },
		{ "blue gem", chance = 6.23 },
		{ "great spirit potion", chance = 4.98 },
		{ "violet gem", chance = 4.67 },
		{ "glacier mask", chance = 4.67 },
		{ "green gem", chance = 4.67 },
		{ "wood cape", chance = 3.12 },
		{ "glacier amulet", chance = 2.72 },
		{ "skull helmet", chance = 1.87 },
		{ "stone skin amulet", chance = 1.56 },
		{ 23542, chance = 1.25 }, -- collar of blue plasma
		{ 23529, chance = 1.25 }, -- ring of blue plasma
		{ "composite hornbow", chance = 0.167 },
		{ "bag you desire", chance = 0.0064 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 20, fire = -11, ice = 30, holy = 40, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 850 } },
		{ element = "ice", damage = { 840, 1000 }, every = 4, chance = 26, range = 7, radius = 4, effect = "big clouds", missile = "ice", aim = "target" },
		{ "ice chain", damage = { 1050, 1300 }, every = 5, chance = 20, range = 7 },
		{ element = "holy", damage = { 1050, 1300 }, every = 9.5, chance = 52, range = 7, effect = "holy", missile = "holy" },
		{ element = "holy", damage = { 1200, 1400 }, every = 3, chance = 22, radius = 4, effect = "holy area" },
		{ element = "physical", damage = { 900, 1350 }, every = 4, chance = 23, range = 7, radius = 4, effect = "explosion hit", missile = "explosion", aim = "target" },
	},

	armor = 100, defense = 100, mitigation = 4.87,
})
