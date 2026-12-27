monster("Deaththrower", {
	health = 100, experience = 0, speed = 0,
	outfit = { item = 2190 },
	race = "undead",
	pushes_items = false, pushes_creatures = false, hides_health = true,

	retarget = { every = 5, chance = 16 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "dark torturer skill reducer", chance = 15, range = 6 },
	},

	armor = 1, defense = 1,
})
