monster("Knight's Apparition", {
	health = 25000, experience = 21130, speed = 235,
	outfit = { look = 131, head = 19, body = 76, legs = 74, feet = 114 },
	corpse = 111,
	pushes_creatures = false,

	bestiary = {
		number = 1947, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Mirrored Nightmare.",
	},

	retarget = false,

	says = { "I am you. Just better!", "I'll take your place when you are gone." },

	loot = {
		{ "crystal coin", chance = 76.61 },
		{ "ultimate health potion", chance = 9.01 },
		{ "epee", chance = 6.87 },
		{ "green gem", chance = 4.94 },
		{ "violet gem", chance = 3.86 },
		{ "glacier amulet", chance = 3.86 },
		{ "crystal mace", chance = 2.36 },
		{ "giant sword", chance = 1.72 },
		{ "stone skin amulet", chance = 1.5 },
		{ "jade hammer", chance = 1.06 },
		{ "crown shield", chance = 0.64 },
		{ "bag you desire", chance = 0.0067 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, fire = -20, ice = 10, death = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "ice", damage = { 840, 1000 }, every = 3, chance = 26, range = 7, radius = 4, effect = "big clouds", missile = "ice", aim = "target" },
		{ "ice chain", damage = { 1050, 1300 }, every = 9.5, chance = 34, range = 7 },
		{ element = "holy", damage = { 1050, 1300 }, every = 5, chance = 52, range = 7, effect = "holy", missile = "holy" },
		{ element = "holy", damage = { 1100, 1400 }, every = 4, chance = 14, radius = 4, effect = "holy area" },
		{ element = "physical", damage = { 850, 1000 }, every = 3, chance = 19, radius = 4, effect = "groundshaker" },
	},

	armor = 100, defense = 100, mitigation = 4.87,
})
