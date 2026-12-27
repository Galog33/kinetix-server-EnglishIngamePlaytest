monster("Demon Summoner", {
	description = "bones",
	health = 100, experience = 0, speed = 0,
	outfit = { item = 470 },
	race = "undead",
	pushes_items = false, hides_health = true,

	prefers = { nearest = 100 },
	steady = 100,
	avoids = { "fire", "energy", "poison" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	defenses = {
		{ heals = 0, chance = 30, effect = "death area" },
	},

	summons = {
		most = 1,
		{ "Demon", every = 1 },
	},
})
