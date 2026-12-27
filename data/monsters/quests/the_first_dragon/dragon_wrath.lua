monster("Dragon Wrath", {
	health = 7800, experience = 4600, speed = 160,
	outfit = { look = 351 },
	race = "undead",
	corpse = 10445,

	retarget = { every = 2, chance = 5 },
	prefers = {},
	flees_below = 366,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = -10, energy = -10, earth = 100, fire = 10, ["life drain"] = 100, ice = 50, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 100 },
		{ "ghastly dragon wave", damage = { 50, 250 }, chance = 10 },
		{ "ghastly dragon curse", chance = 10, range = 7 },
		-- poison
		{ over_time = { condition = "poison", total = { 920, 1260 }, every = 2 }, chance = 10, range = 7, effect = "small clouds", missile = "death" },
		{ "ghastly dragon paralyze", chance = 9, range = 7 },
		{ element = "life drain", damage = { 90, 250 }, chance = 20, range = 7, effect = "red magic" },
		{ element = "death", damage = { 70, 180 }, chance = 13, radius = 4, effect = "death area" },
	},

	armor = 45, defense = 35,
	defenses = {
		{ heals = { 70, 300 }, chance = 9, effect = "green magic" },
	},
})
