monster("Cursed Prospector", {
	health = 3900, experience = 5250, speed = 210,
	outfit = { look = 1268, body = 19, feet = 38 },
	race = "undead",
	corpse = 32610,

	bestiary = {
		number = 1880, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Barren Drift.",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 3,

	says = { "Seek and you shall find!", "Feel our wrath!", "VALUE YOUR FREEDOM, CONDEMN GREED!", "It's mine! Mine! It's all MINE!" },

	loot = {
		{ "platinum coin", count = 5 },
		{ "flash arrow", chance = 17.7, count = 20 },
		{ "great spirit potion", chance = 15.19, count = 2 },
		{ "spectral silver nugget", chance = 11.52 },
		{ "spectral gold nugget", chance = 5.68 },
		{ "stone skin amulet", chance = 2.83 },
		{ "emerald bangle", chance = 1.34 },
		{ "lightning boots", chance = 1.34 },
		{ "diamond", chance = 1 },
		{ "lightning robe", chance = 1 },
		{ "elven amulet", chance = 1 },
		{ "lightning legs", chance = 0.83 },
		{ "shockwave amulet", chance = 0.5 },
	},

	resists = { physical = 60, fire = -5, ice = -5, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "earth", damage = { 300, 550 }, every = 1.7, chance = 15, radius = 3, effect = "poison hit", missile = "envenomed arrow", aim = "target" },
		{ element = "energy", damage = { 150, 550 }, every = 1.7, chance = 25, length = 4, effect = "energy hit" },
		{ element = "death", damage = { 150, 550 }, every = 1.7, chance = 35, radius = 3, effect = "death area" },
		{ element = "holy", damage = { 250, 550 }, every = 1.7, chance = 35, radius = 3, effect = "holy area" },
		{ element = "energy", damage = { 400, 550 }, chance = 13, range = 4, radius = 4, effect = "energy area", aim = "target" },
	},

	armor = 85, defense = 40, mitigation = 3.82,
})
