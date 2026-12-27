monster("Rift Brood", {
	health = 2950, experience = 1600, speed = 150,
	outfit = { look = 290 },
	race = "venom",
	corpse = 2126,
	pushes_creatures = false,

	retarget = { every = 20, chance = 15 },
	flees_below = 1, steady = 85,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 1, fire = 100, ice = 100, holy = 15, death = -20 },

	attacks = {
		{ "melee", damage = { 0, 255 } },
		{ element = "mana drain", damage = { 0, 179 }, every = 1, chance = 90, range = 3, radius = 2, effect = "purple energy", aim = "target" },
	},

	armor = 30, defense = 30, mitigation = 0.51,
	defenses = {
		{ heals = { 70, 100 }, chance = 15, effect = "blue magic" },
	},
})
