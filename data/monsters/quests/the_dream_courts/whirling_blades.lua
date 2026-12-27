monster("Whirling Blades", {
	health = 1, experience = 0, speed = 39,
	outfit = { look = 102 },
	race = "undead",
	corpse = 3138,

	retarget = { every = 5, chance = 8 },
	flees_below = 20,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100 },
	immune = { "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "energy", damage = { 200, 400 }, chance = 25, radius = 2, effect = "blocked hit" },
	},

	armor = 199, defense = 199,
})
