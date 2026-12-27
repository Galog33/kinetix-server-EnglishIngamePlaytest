monster("Desperate Soul", {
	health = 15, experience = 0, speed = 335,
	outfit = { look = 262, head = 69, body = 66, legs = 69, feet = 66 },
	corpse = 7338,
	hostile = false, pushes_creatures = false,

	retarget = { every = 2, chance = 5 },
	flees_below = 15,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	armor = 6, defense = 7,
	defenses = {
		{ hastens = { by = 1.2, lasts = 4 }, chance = 25, effect = "red magic" },
	},
})
