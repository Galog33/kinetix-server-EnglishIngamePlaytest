monster("An Observer Eye (imune)", {
	name = "An Observer Eye",
	description = "an observer eye",
	health = 30000, experience = 0, speed = 0,
	outfit = { look = 925 },
	corpse = 24928,

	retarget = false,
	steady = 98,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ element = "energy", damage = { 3000, 5000 }, every = 1, range = 30, missile = "energy" },
	},

	armor = 10, defense = 5,
})
