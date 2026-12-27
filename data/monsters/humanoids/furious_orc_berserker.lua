monster("Furious Orc Berserker", {
	health = 210, experience = 0, speed = 125,
	outfit = { look = 8 },
	corpse = 5980,
	pushes_creatures = false,

	retarget = { every = 5, chance = 20 },
	prefers = { nearest = 100 },

	shouts = { "KRAK ORRRRRRK!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "invisibility", "bleeding" },

	attacks = {
		{ "melee", damage = 0 },
	},

	armor = 1, defense = 2,
})
