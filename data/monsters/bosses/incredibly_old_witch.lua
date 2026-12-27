monster("Incredibly Old Witch", {
	health = 620, experience = 0, speed = 90,
	outfit = { look = 54 },
	corpse = 6081,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 100,

	says = {
		"Stupid people!",
		"Everyone is so stupid!",
		"Feel the wrath of the witch!",
		"Oh how you will regret to have disturbed me!",
		"I will teach them all to leave me alone!",
	},

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ becomes = { monster = "rat", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "chicken", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "green frog", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "bug", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "pig", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "kongra", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "dog", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "skunk", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
		{ becomes = { monster = "donkey", lasts = 2 }, every = 4, chance = 12, range = 7, radius = 4, effect = "blue magic", aim = "target" },
	},

	armor = 10, defense = 5,
})
