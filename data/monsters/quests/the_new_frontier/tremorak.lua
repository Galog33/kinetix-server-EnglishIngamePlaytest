monster("Tremorak", {
	description = "Tremorak",
	health = 10000, experience = 1300, speed = 145,
	outfit = { look = 285 },
	race = "undead",
	corpse = 8105,
	pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	flees_below = 1, steady = 80,

	shouts = { "*STOMP STOMP*" },

	resists = { physical = 50, energy = 85, earth = 100, fire = -15, ice = 20, holy = 50, death = 35 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 36, attack = 50 },
		{ element = "earth", damage = { 0, 255 }, chance = 16, radius = 7, effect = "groundshaker" },
		{ element = "earth", damage = { 0, 405 }, chance = 16, length = 8, spread = 3, effect = "groundshaker" },
		-- poison
		{ chance = 16, range = 7, missile = "poison" }, -- it only shows; the file of Canary has a condition without damage
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 75, 200 }, chance = 16, effect = "blue magic" },
	},
})
