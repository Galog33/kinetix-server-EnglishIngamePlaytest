monster("Desperate White Deer", {
	health = 55, experience = 35, speed = 112,
	outfit = { look = 400 },
	corpse = 12524,
	illusionable = true, hostile = false, pushes_creatures = false,

	prefers = { nearest = 100 },
	flees_below = 55,
	avoids = { "fire", "energy", "poison" },

	says = { "*bell*", "*sniff*", "*wheeze*" },
	shouts = { "ROOOAAARR!!" },

	loot = {
		{ "ham", chance = 20, count = 3 },
		{ "white deer antlers", chance = 20 },
		{ "white deer skin", chance = 20 },
	},

	resists = { drown = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 1, defense = 15, mitigation = 0.08,
	defenses = {
		{ hastens = { by = 0.4, lasts = 4 }, chance = 15, effect = "red magic" },
	},
})
